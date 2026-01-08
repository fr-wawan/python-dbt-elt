select
    kode_karyawan,
    nama_lengkap,
    jenis_kelamin,
    kode_cabang
from {{ ref('stg_ms_karyawan') }}
