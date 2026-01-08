{{
  config(
    materialized='table',
    description='Product performance with category context'
  )
}}

{% set demo_limit = var('demo_limit', 50000) %}

with penjualan_base as (
    select 
        p.tgl_transaksi,
        p.kode_produk,
        p.kode_cabang,
        p.jumlah_pembelian
    from {{ ref('stg_tr_penjualan') }} p
    order by tgl_transaksi, kode_cabang
    limit {{ demo_limit }}
),

penjualan_dengan_harga as (
    select 
        p.kode_produk,
        p.kode_cabang,
        pr.nama_produk,
        pr.kode_kategori,
        p.jumlah_pembelian,
        (p.jumlah_pembelian * h.harga_berlaku_cabang) as revenue,
        (p.jumlah_pembelian * h.modal_cabang) as cost,
        (p.jumlah_pembelian * h.harga_berlaku_cabang - p.jumlah_pembelian * h.modal_cabang) as profit,
        h.harga_berlaku_cabang
    from penjualan_base p
    inner join {{ ref('stg_ms_harga_harian') }} h
        on p.kode_produk = h.kode_produk
        and p.kode_cabang = h.kode_cabang
        and p.tgl_transaksi = h.tgl_berlaku
    left join {{ ref('stg_ms_produk') }} pr
        on p.kode_produk = pr.kode_produk
)

select
    kode_produk,
    nama_produk,
    kode_kategori,
    count(*) as jumlah_transaksi,
    count(distinct kode_cabang) as jumlah_cabang,
    sum(jumlah_pembelian) as total_unit_terjual,
    round(sum(revenue), 2) as total_penjualan,
    round(sum(cost), 2) as total_modal,
    round(sum(profit), 2) as total_laba,
    round(avg(revenue), 2) as avg_revenue_per_transaksi,
    round(sum(profit) / nullif(sum(revenue), 0) * 100, 2) as profit_margin_pct,
    round(avg(harga_berlaku_cabang), 2) as avg_harga_jual
from penjualan_dengan_harga
where kode_produk is not null
group by kode_produk, nama_produk, kode_kategori
order by total_penjualan desc
