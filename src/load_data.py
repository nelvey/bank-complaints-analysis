import duckdb

con = duckdb.connect("data/complaints.duckdb")
con.execute("""
    CREATE OR REPLACE TABLE complaints AS
    SELECT * FROM read_csv_auto('data/complaints.csv', sample_size=-1)
""")

print(con.execute("SELECT COUNT(*) FROM complaints").fetchone())
print(con.execute("""
    SELECT Company, COUNT(*) AS n
    FROM complaints
    WHERE Company ILIKE '%axos%'
    GROUP BY Company
""").fetchall())
