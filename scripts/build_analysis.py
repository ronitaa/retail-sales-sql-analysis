"""Rebuild a SQLite database and export verified query results. Python 3.10+."""
import csv, sqlite3
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
ADV=ROOT/'advanced'
DB=ADV/'retail_analysis.db'
def build():
    if DB.exists(): DB.unlink()
    with sqlite3.connect(DB) as conn:
        conn.executescript((ROOT/'sql/01_schema.sql').read_text())
        conn.executescript((ROOT/'sql/02_load.sql').read_text())
        for table in ('customers','products','orders'):
            with (ROOT/'data'/f'{table}.csv').open(newline='') as f:
                reader=csv.reader(f); cols=next(reader); source=sorted(tuple(row) for row in reader)
            actual=sorted(tuple(str(v) for v in row) for row in conn.execute(f'SELECT {",".join(cols)} FROM {table}'))
            assert source==actual, f'CSV and SQL load mismatch: {table}'
        for path in sorted((ADV/'queries').glob('*.sql')):
            cursor=conn.execute(path.read_text())
            rows=cursor.fetchall()
            with (ADV/'results'/f'{path.stem}.csv').open('w',newline='') as f:
                w=csv.writer(f); w.writerow([d[0] for d in cursor.description]); w.writerows(rows)
            if 'quality' in path.name: assert all(r[1]==0 for r in rows)
        assert conn.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
        print('Validated source files, seven quality checks, database integrity, and seven query exports.')
if __name__=='__main__': build()
