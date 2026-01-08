{{
  config(
    materialized='table'
  )
}}

{% set use_sample = var('use_sample', true) %}
{% set sample_pct = var('sample_pct', 10) %}  -- 10% of data

with penjualan_filtered as (
    select 
        tgl_transaksi,
        kode_produk,
        kode_cabang,
        kode_kasir,
        jumlah_pembelian
    from {{ ref('stg_tr_penjualan') }}
    {% if use_sample %}
    where MOD(ABS(CRC32(CONCAT(kode_produk, kode_cabang, tgl_transaksi))), 100) < {{ sample_pct }}
    {% endif %}
),

penjualan_dengan_harga as (
    select 
        p.tgl_transaksi,
        p.kode_produk,
        p.kode_cabang,
        p.kode_kasir,
        p.jumlah_pembelian,
        h.harga_berlaku_cabang,
        h.modal_cabang
    from penjualan_filtered p
    inner join {{ ref('stg_ms_harga_harian') }} h
        on p.kode_produk = h.kode_produk
        and p.kode_cabang = h.kode_cabang
        and p.tgl_transaksi = h.tgl_berlaku
)

select
    tgl_transaksi,
    count(*) as jumlah_transaksi,
    sum(jumlah_pembelian * harga_berlaku_cabang) as total_penjualan,
    sum(jumlah_pembelian * modal_cabang) as total_modal,
    sum((jumlah_pembelian * harga_berlaku_cabang) - (jumlah_pembelian * modal_cabang)) as laba,
    round(sum((jumlah_pembelian * harga_berlaku_cabang) - (jumlah_pembelian * modal_cabang)) / 
          sum(jumlah_pembelian * harga_berlaku_cabang) * 100, 2) as profit_margin_pct
from penjualan_dengan_harga
group by tgl_transaksi
order by tgl_transaksi
