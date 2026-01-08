def load_raw(df, engine, table):
    df.to_sql(
        table,
        engine,
        if_exists="append",
        index=False
    )
