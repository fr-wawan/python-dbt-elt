select
    kode_cabang,
    nama_cabang,
    kode_kota
from {{ source('db_staging', 'ms_cabang') }}
