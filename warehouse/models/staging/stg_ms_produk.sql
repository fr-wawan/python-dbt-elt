select
    kode_produk,
    kode_kategori,
    nama_produk,
    unit,
    kode_satuan
from {{ source('db_staging', 'ms_produk') }}
