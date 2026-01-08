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
        p.jumlah_pembelian
    from {{ ref('stg_tr_penjualan') }} p
    order by tgl_transaksi, kode_cabang
    limit {{ demo_limit }}
),

penjualan_dengan_harga as (
    select 
        p.tgl_transaksi,
        p.kode_produk,
        p.jumlah_pembelian,
        pr.kode_kategori,
        (p.jumlah_pembelian * h.harga_berlaku_cabang) as revenue,
        (p.jumlah_pembelian * h.modal_cabang) as cost,
        (p.jumlah_pembelian * h.harga_berlaku_cabang - p.jumlah_pembelian * h.modal_cabang) as profit
    from penjualan_base p
    inner join {{ ref('stg_ms_harga_harian') }} h
        on p.kode_produk = h.kode_produk
        and p.kode_cabang = h.kode_cabang
        and p.tgl_transaksi = h.tgl_berlaku
    left join {{ ref('stg_ms_produk') }} pr
        on p.kode_produk = pr.kode_produk
)

select
    tgl_transaksi,
    kode_kategori,
    count(*) as jumlah_transaksi,
    sum(jumlah_pembelian) as jumlah_terjual,
    sum(revenue) as total_penjualan,
    sum(cost) as total_modal,
    sum(profit) as laba,
    round(sum(profit) / sum(revenue) * 100, 2) as profit_margin_pct
from penjualan_dengan_harga
where kode_kategori is not null
group by tgl_transaksi, kode_kategori
order by tgl_transaksi, kode_kategori
