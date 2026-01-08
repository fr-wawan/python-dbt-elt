{{
  config(
    materialized='table',
    description='Dimension table for date/time attributes'
  )
}}

{% set demo_limit = var('demo_limit', 50000) %}

with tanggal_transaksi as (
    select distinct date(tgl_transaksi) as tgl
    from {{ ref('stg_tr_penjualan') }}
    order by tgl
    limit {{ demo_limit }}
)

select
    tgl,
    year(tgl) as tahun,
    month(tgl) as bulan,
    day(tgl) as hari,
    dayofweek(tgl) as hari_ke_minggu,  
    case dayofweek(tgl)
        when 1 then 'Minggu'
        when 2 then 'Senin'
        when 3 then 'Selasa'
        when 4 then 'Rabu'
        when 5 then 'Kamis'
        when 6 then 'Jumat'
        when 7 then 'Sabtu'
    end as nama_hari,
    quarter(tgl) as kuartal,
    concat(year(tgl), '-', lpad(month(tgl), 2, '0')) as tahun_bulan,
    case 
        when dayofweek(tgl) in (1, 7) then 'Weekend'
        else 'Weekday'
    end as tipe_hari
from tanggal_transaksi
order by tgl
