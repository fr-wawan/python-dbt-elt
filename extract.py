import pandas as pd
def extract_table(engine, table, incremental_col=None, last_value=None, limit=None, offset=None):
    sql = f"SELECT * FROM {table}"
    conditions = []
    if incremental_col and last_value:
        conditions.append(f"{incremental_col} > '{last_value}'")
    if conditions:
        sql += " WHERE " + " AND ".join(conditions)
    if limit:
        sql += f" LIMIT {limit}"
        if offset:
            sql += f" OFFSET {offset}"
    return pd.read_sql(sql, engine)
