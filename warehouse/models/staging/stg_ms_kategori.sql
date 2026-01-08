select
    kode_kategori,
    nama_kategori
from {{ source('db_staging', 'ms_kategori') }}
