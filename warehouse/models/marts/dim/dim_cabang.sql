select
    c.kode_cabang,
    c.nama_cabang,
    k.nama_kota,
    p.nama_propinsi
from {{ ref('stg_ms_cabang') }} c
left join {{ ref('stg_ms_kota') }} k
    on c.kode_kota = k.kode_kota
left join {{ ref('stg_ms_propinsi') }} p
    on k.kode_propinsi = p.kode_propinsi
