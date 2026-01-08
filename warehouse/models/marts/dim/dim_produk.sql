select
    p.kode_produk,
    p.nama_produk,
    k.nama_kategori,
    p.unit,
    p.kode_satuan
from {{ ref('stg_ms_produk') }} p
left join {{ ref('stg_ms_kategori') }} k
    on p.kode_kategori = k.kode_kategori
