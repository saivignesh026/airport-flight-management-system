"""Repair imported avnadmin definitions using the configured database account.

Run without arguments to inspect, or with --apply to back up and repair.
"""
import argparse
from datetime import datetime
import json
from pathlib import Path
import re
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from db import get_db_connection


def quote(name):
    return '`' + name.replace('`', '``') + '`'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apply', action='store_true')
    args = parser.parse_args()
    conn = get_db_connection()
    cur = conn.cursor(dictionary=True, buffered=True)
    try:
        cur.execute('SELECT DATABASE() AS db, CURRENT_USER() AS account')
        identity = cur.fetchone()
        schema = identity['db']
        cur.execute('SELECT 1 FROM mysql.user WHERE User=%s AND Host=%s', ('avnadmin', '%'))
        if cur.fetchone():
            raise RuntimeError('avnadmin@% exists; refusing to change its definitions.')

        objects = []
        inventories = [
            ('VIEW', 'SELECT TABLE_NAME AS name FROM information_schema.VIEWS WHERE TABLE_SCHEMA=%s AND DEFINER=%s ORDER BY TABLE_NAME'),
            ('PROCEDURE', "SELECT ROUTINE_NAME AS name FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=%s AND DEFINER=%s AND ROUTINE_TYPE='PROCEDURE' ORDER BY ROUTINE_NAME"),
            ('FUNCTION', "SELECT ROUTINE_NAME AS name FROM information_schema.ROUTINES WHERE ROUTINE_SCHEMA=%s AND DEFINER=%s AND ROUTINE_TYPE='FUNCTION' ORDER BY ROUTINE_NAME"),
            ('TRIGGER', 'SELECT TRIGGER_NAME AS name FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA=%s AND DEFINER=%s ORDER BY EVENT_OBJECT_TABLE, ACTION_TIMING, EVENT_MANIPULATION, ACTION_ORDER'),
        ]
        for kind, query in inventories:
            cur.execute(query, (schema, 'avnadmin@%'))
            for item in cur.fetchall():
                name = item['name']
                cur.execute(f'SHOW CREATE {kind} {quote(schema)}.{quote(name)}')
                definition = cur.fetchone()
                key = {'VIEW': 'Create View', 'PROCEDURE': 'Create Procedure',
                       'FUNCTION': 'Create Function', 'TRIGGER': 'SQL Original Statement'}[kind]
                sql = definition[key]
                repaired, replacements = re.subn(
                    r'''DEFINER\s*=\s*[`"']avnadmin[`"']\s*@\s*[`"']%[`"']''',
                    'DEFINER=CURRENT_USER', sql, count=1)
                if replacements != 1:
                    raise RuntimeError(f'Unrecognized definer in {kind} {name}')
                objects.append(dict(kind=kind, name=name, original=sql,
                                    repaired=repaired, settings=definition))

        cur.execute('SELECT TABLE_NAME FROM information_schema.TABLES WHERE TABLE_SCHEMA=%s AND TABLE_TYPE=%s', (schema, 'BASE TABLE'))
        tables = [row['TABLE_NAME'] for row in cur.fetchall()]

        def counts():
            result = {}
            for table in tables:
                cur.execute(f'SELECT COUNT(*) AS n FROM {quote(schema)}.{quote(table)}')
                result[table] = cur.fetchone()['n']
            return result

        before = counts()
        print(f"Database: {schema}; replacement account: {identity['account']}")
        for kind, _ in inventories:
            print(f'{kind}: {sum(item["kind"] == kind for item in objects)} definitions to repair')
        if not args.apply or not objects:
            return

        # Refuse to silently discard grants when recreating routines.
        cur.execute('SELECT Routine_name AS ROUTINE_NAME FROM mysql.procs_priv WHERE Db=%s', (schema,))
        granted = {row['ROUTINE_NAME'] for row in cur.fetchall()}
        if any(item['name'] in granted for item in objects if item['kind'] in ('PROCEDURE', 'FUNCTION')):
            raise RuntimeError('Explicit routine grants exist; preserve them before recreating routines.')

        backup_dir = Path(tempfile.mkdtemp(prefix='afms_definers_'))
        backup = backup_dir / 'definitions.json'
        backup.write_text(json.dumps(dict(identity=identity, created=datetime.now().isoformat(),
                                         row_counts=before, objects=objects), indent=2, default=str), encoding='utf-8')
        print(f'Original definitions backed up to {backup}', flush=True)

        for item in objects:
            kind, name = item['kind'], item['name']
            settings = item['settings']
            charset = settings.get('character_set_client')
            collation = settings.get('collation_connection')
            if charset and collation:
                cur.execute('SET character_set_client=%s, collation_connection=%s', (charset, collation))
            if 'sql_mode' in settings:
                cur.execute('SET SESSION sql_mode=%s', (settings['sql_mode'],))
            if kind == 'VIEW':
                cur.execute(re.sub(r'^CREATE\b', 'ALTER', item['repaired'], count=1))
            else:
                cur.execute(f'DROP {kind} {quote(schema)}.{quote(name)}')
                try:
                    cur.execute(item['repaired'])
                except Exception:
                    cur.execute(item['original'])
                    raise
            print(f'Repaired {kind} {name}', flush=True)

        if before != counts():
            raise RuntimeError('Table row counts changed during repair; investigate concurrent writes.')
        print('Repair complete. All application table row counts are unchanged.')
    finally:
        cur.close()
        conn.close()


if __name__ == '__main__':
    main()
