import sys
import duckdb

con = duckdb.connect("data/complaints.duckdb", read_only=True)
for q in open(sys.argv[1]).read().split(";"):
    if q.strip():
        print(con.execute(q).df().to_string(index=False))
        print()
