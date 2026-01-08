{{
  config(
    materialized='view'
  )
}}

select
    kode_produk,
    kode_cabang,
    cast(tgl_berlaku as date) as tgl_berlaku,
    cast(harga_berlaku_cabang as decimal(15,2)) as harga_berlaku_cabang,
    cast(modal_cabang as decimal(15,2)) as modal_cabang
from {{ source('db_staging', 'ms_harga_harian') }}
where tgl_berlaku is not null
  and kode_produk is not null
  and kode_cabang is not null
  and harga_berlaku_cabang > 0
  and modal_cabang > 0
