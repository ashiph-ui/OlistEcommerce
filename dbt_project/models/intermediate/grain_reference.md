# Staging Grain Reference

A quick reference for the grain of each staging model and how many rows it
produces per order. This drives the intermediate layer: any model with
**many** rows per order must be collapsed to one-row-per-order before it can be
safely joined into an order-grained mart, otherwise revenue and counts fan out
and get double-counted.

| Staging model | Grain (one row per...) | Rows per order | Notes |
|---|---|---|---|
| `stg_olist__orders` | order | **1** | The spine. `order_id` is unique. |
| `stg_olist__customers` | customer_id | **1** | Olist mints a new `customer_id` per order; `customer_unique_id` identifies the real person across orders. |
| `stg_olist__items` | item within an order | **many** | `order_id` + `order_item_id` grain. Multiple items per order fan out. |
| `stg_olist__payments` | payment installment / sequential | **many** | `order_id` + `payment_sequential`. Split payments create multiple rows per order. |
| `stg_olist__reviews` | review | **1 (sometimes many)** | Usually one review per order, but the same order can receive more than one. |
| `stg_olist__products` | product | **n/a** | Dimension. Related to orders only indirectly, via `stg_olist__items`. |
| `stg_olist__sellers` | seller | **n/a** | Dimension. Related to orders only indirectly, via `stg_olist__items`. |
| `stg_olist__category` | category translation | **n/a** | Dimension. Portuguese → English category name lookup. |
| `stg_olist__geolocation` | location (zip prefix) | **n/a** | Dimension. Related via customer/seller zip prefixes. |

## Implication for the intermediate layer

- `stg_olist__items` and `stg_olist__payments` are **many-per-order** → they need
  collapsing / reshaping before joining to an order-grained mart.
- `stg_olist__reviews` is **mostly one-per-order** → needs a dedup rule to
  guarantee exactly one row per order.
- Everything marked **n/a** is a pure dimension: join it in by its own key
  (`product_id`, `seller_id`, etc.) without changing grain.
