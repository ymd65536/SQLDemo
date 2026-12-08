import duckdb

with duckdb.connect("ossie_demo.duckdb") as con:
    con.execute("INSTALL ossie FROM community")
    con.execute("LOAD ossie")
    con.execute("CALL ossie_load('sales_model.yaml', validate_sources => true)")

    sql = con.execute(
        "SELECT ossie_compile(['revenue'], ['customers.country'], [])"
    ).fetchall()[0][0]
    print(sql)

    con.sql("""
        SELECT *
        FROM ossie_query(['revenue'], ['customers.country'])
        ORDER BY 1
    """).show()
 