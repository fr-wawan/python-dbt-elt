select
    kode_karyawan,
    kode_cabang,
    concat_ws(' ', nama_depan, nama_belakang) as nama_lengkap,
    jenis_kelamin
from {{ source('db_staging', 'ms_karyawan') }}
