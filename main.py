from config import engine_main, engine_wh
from extract import extract_table
from load import load_raw
from state import get_last_timestamp, save_last_timestamp

def run_incremental(table, incremental_col):
    last_ts = get_last_timestamp(table)

    df = extract_table(
        engine_main,
        table,
        incremental_col=incremental_col,
        last_value=last_ts
    )

    if df.empty:
        print(f"{table}: no new data")
        return

    load_raw(df, engine_wh, table)

    max_ts = df[incremental_col].max()
    save_last_timestamp(table, str(max_ts))

    print(f"{table}: loaded up to {max_ts}")

def main():
    run_incremental("tr_penjualan", "tgl_transaksi")
    run_incremental("ms_harga_harian", "tgl_berlaku")

    for table in [
        "ms_produk",
        "ms_kategori",
        "ms_cabang",
        "ms_kota",
        "ms_propinsi",
        "ms_karyawan"
    ]:
        df = extract_table(engine_main, table)
        df.to_sql(
            table,
            engine_wh,
            if_exists="replace",
            index=False
        )
        print(f"{table}: refreshed")

if __name__ == "__main__":
    main()
