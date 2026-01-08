{{
  config(
    materialized='table'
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
        (p.jumlah_pembelian * h.harga_berlaku_cabang) as revenue,
        (p.jumlah_pembelian * h.modal_cabang) as cost,
        (p.jumlah_pembelian * h.harga_berlaku_cabang - p.jumlah_pembelian * h.modal_cabang) as profit
    from penjualan_base p
    inner join {{ ref('stg_ms_harga_harian') }} h
        on p.kode_produk = h.kode_produk
        and p.kode_cabang = h.kode_cabang
        and p.tgl_transaksi = h.tgl_berlaku
),

karyawan_stats as (
    select
        kode_kasir as kode_karyawan,
        tgl_transaksi,
        count(*) as jumlah_transaksi,
        sum(revenue) as total_penjualan,
        sum(profit) as laba,
        avg(revenue) as avg_penjualan_per_transaksi,
        avg(profit) as avg_laba_per_transaksi
    from penjualan_dengan_harga
    group by kode_kasir, tgl_transaksi
)

select
    kode_karyawan,
    tgl_transaksi,
    jumlah_transaksi,
    total_penjualan,
    laba,
    round(laba / total_penjualan * 100, 2) as profit_margin_pct,
    round(avg_penjualan_per_transaksi, 2) as avg_penjualan_per_transaksi,
    round(avg_laba_per_transaksi, 2) as avg_laba_per_transaksi
from karyawan_stats order by tgl_transaksi, total_penjualan desc
