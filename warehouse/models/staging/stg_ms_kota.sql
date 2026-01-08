select
    kode_kota,
    nama_kota,
    kode_propinsi
from {{ source('db_staging', 'ms_kota') }}
