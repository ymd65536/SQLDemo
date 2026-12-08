from pathlib import Path

import duckdb

with duckdb.connect("ossie_demo.duckdb") as con:
    con.execute(Path("customers.sql").read_text())
    con.execute(Path("orders.sql").read_text())
    con.sql("SELECT * FROM orders ORDER BY order_id").show()
