{% macro get_sales_base(additional_select='', additional_joins='') %}

{% set demo_limit = var('demo_limit', 5000) %}

with penjualan_base as (
    select 
        p.tgl_transaksi,
        p.kode_produk,
        p.kode_cabang,
        p.kode_kasir,
        p.jumlah_pembelian
    from {{ ref('stg_tr_penjualan') }}
    order by tgl_transaksi, kode_cabang
    limit {{ demo_limit }}
),

penjualan_dengan_harga as (
    select 
        p.tgl_transaksi,
        p.kode_produk,
        p.kode_cabang,
        p.kode_kasir,
        p.jumlah_pembelian,
        h.harga_berlaku_cabang,
        h.modal_cabang,
        (p.jumlah_pembelian * h.harga_berlaku_cabang) as revenue,
        (p.jumlah_pembelian * h.modal_cabang) as cost,
        (p.jumlah_pembelian * h.harga_berlaku_cabang - p.jumlah_pembelian * h.modal_cabang) as profit
        {{ additional_select }}
    from penjualan_base p
    inner join {{ ref('stg_ms_harga_harian') }} h
        on p.kode_produk = h.kode_produk
        and p.kode_cabang = h.kode_cabang
        and p.tgl_transaksi = h.tgl_berlaku
    {{ additional_joins }}
)

select * from penjualan_dengan_harga

{% endmacro %}
