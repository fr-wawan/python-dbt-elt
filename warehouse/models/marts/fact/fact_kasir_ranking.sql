{{
  config(
    materialized='table',
    description='Cashier performance ranking for incentive calculations'
  )
}}

{% set demo_limit = var('demo_limit', 50000) %}

with penjualan_base as (
    select 
        p.tgl_transaksi,
        p.kode_produk,
        p.kode_cabang,
        p.kode_kasir,
        p.jumlah_pembelian
    from {{ ref('stg_tr_penjualan') }} p
    order by tgl_transaksi, kode_cabang
    limit {{ demo_limit }}
),

penjualan_dengan_harga as (
    select 
        p.tgl_transaksi,
        p.kode_kasir,
        p.kode_cabang,
        p.kode_produk,
        c.nama_cabang,
        (p.jumlah_pembelian * h.harga_berlaku_cabang) as revenue,
        (p.jumlah_pembelian * h.modal_cabang) as cost,
        (p.jumlah_pembelian * h.harga_berlaku_cabang - p.jumlah_pembelian * h.modal_cabang) as profit
    from penjualan_base p
    inner join {{ ref('stg_ms_harga_harian') }} h
        on p.kode_produk = h.kode_produk
        and p.kode_cabang = h.kode_cabang
        and p.tgl_transaksi = h.tgl_berlaku
    left join {{ ref('stg_ms_cabang') }} c
        on p.kode_cabang = c.kode_cabang
),

kasir_metrics as (
    select
        kode_kasir,
        kode_cabang,
        nama_cabang,
        count(*) as jumlah_transaksi,
        count(distinct tgl_transaksi) as hari_kerja,
        count(distinct kode_produk) as produk_diversity,
        round(sum(revenue), 2) as total_penjualan,
        round(sum(profit), 2) as total_laba,
        round(avg(revenue), 2) as avg_per_transaksi,
        round(sum(revenue) / nullif(count(distinct tgl_transaksi), 0), 2) as avg_penjualan_per_hari,
        round(sum(profit) / nullif(sum(revenue), 0) * 100, 2) as profit_margin_pct
    from penjualan_dengan_harga
    group by kode_kasir, kode_cabang, nama_cabang
)

select
    kode_kasir,
    kode_cabang,
    nama_cabang,
    jumlah_transaksi,
    hari_kerja,
    produk_diversity,
    total_penjualan,
    total_laba,
    avg_per_transaksi,
    avg_penjualan_per_hari,
    profit_margin_pct,
    row_number() over (partition by kode_cabang order by total_penjualan desc) as rank_in_branch,
    row_number() over (order by total_penjualan desc) as rank_overall
from kasir_metrics
order by total_penjualan desc
