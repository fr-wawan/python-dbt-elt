select
    tgl_transaksi,
    kode_cabang,
    kode_kasir,
    kode_produk,
    jumlah_pembelian
from {{ source('db_staging', 'tr_penjualan') }}
