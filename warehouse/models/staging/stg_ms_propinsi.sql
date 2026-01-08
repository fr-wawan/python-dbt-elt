select
    kode_propinsi,
    nama_propinsi
from {{ source('db_staging', 'ms_propinsi') }}
