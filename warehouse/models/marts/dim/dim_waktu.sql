{{
  config(
    materialized='table'
  )
}}

{% set batch_size = 1000 %}
{% set batch_number = 0 %}  

with waktu as (
    select distinct date(tgl_transaksi) as tgl
    from {{ ref('stg_tr_penjualan') }}
    limit {{ batch_size }} offset {{ batch_number * batch_size }}
)

select
    tgl,
    year(tgl) as tahun,
    month(tgl) as bulan,
    day(tgl) as hari,
    weekday(tgl) + 1 as hari_ke_minggu,  -- 1=Senin, 7=Minggu
    quarter(tgl) as kuartal,
    concat(year(tgl), '-', lpad(month(tgl),2,'0')) as tahun_bulan
from waktu
order by tgl
