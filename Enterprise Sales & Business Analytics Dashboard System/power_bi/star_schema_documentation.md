# Power BI Star Schema Data Model & Architecture Documentation

## 1. Overview & Data Model Design Strategy
The Power BI Data Model is designed following enterprise **Star Schema** best practices. Centralizing fact tables and decoupling lookup dimension tables guarantees optimal query performance, fast DAX calculations, and clean visual filtering behavior.

```
                  +-------------------+
                  |     dim_date      |
                  +-------------------+
                            | (1)
                            | 
                            | (*)
+-------------------+     +-------------------+     +-------------------+
|   dim_customers   |---->| sales_transactions|<----|    dim_products   |
+-------------------+ (1) |    (Fact Table)   | (*) +-------------------+
                          +-------------------+
                            | (*)       (*) |
                        (1) |           |   | (1)
                  +-------------------+ | +-------------------+
                  |  dim_sales_reps   | | |    dim_regions    |
                  +-------------------+ | +-------------------+
                            | (1)       |
                            |           | (1)
                            v (*)       v
                          +-------------------+
                          |      targets      |
                          +-------------------+
```

---

## 2. Table Catalog & Schema Mapping

### Fact Table: `sales_transactions`
- **Granularity**: 1 row per individual line-item transaction order.
- **Keys**: `transaction_id` (PK), `customer_id` (FK), `product_id` (FK), `rep_id` (FK), `region_id` (FK), `order_date` (FK to Date Dim).
- **Measures / Metrics**: `quantity`, `unit_price`, `discount_percent`, `total_gross_revenue`, `discount_amount`, `net_revenue`, `unit_cost`, `total_cost`, `net_profit`.

### Fact Table: `targets`
- **Granularity**: 1 row per Sales Rep per Year per Quarter.
- **Keys**: `target_id` (PK), `rep_id` (FK).
- **Metrics**: `target_year`, `target_quarter`, `target_revenue`.

### Dimension Tables:
1. `dim_customers`: `customer_id`, `customer_code`, `customer_name`, `customer_segment`, `city`, `state`, `region_id`.
2. `dim_products`: `product_id`, `product_sku`, `product_name`, `category`, `sub_category`, `unit_cost`, `unit_price`.
3. `dim_sales_reps`: `rep_id`, `first_name`, `last_name`, `email`, `region_id`, `hire_date`, `status`.
4. `dim_regions`: `region_id`, `region_name`, `country`, `headquarters`.
5. `dim_date` (Generated via DAX): `Date`, `Year`, `Quarter`, `Month`, `MonthName`, `DayOfWeek`, `IsWeekend`.

---

## 3. Relationships & Cardinality Configuration

| From Table | From Column | To Table | To Column | Cardinality | Cross Filter Direction |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `dim_date` | `Date` | `sales_transactions` | `order_date` | 1 to Many (`1:*`) | Single (`dim_date` filters `sales_transactions`) |
| `dim_customers` | `customer_id` | `sales_transactions` | `customer_id` | 1 to Many (`1:*`) | Single |
| `dim_products` | `product_id` | `sales_transactions` | `product_id` | 1 to Many (`1:*`) | Single |
| `dim_sales_reps` | `rep_id` | `sales_transactions` | `rep_id` | 1 to Many (`1:*`) | Single |
| `dim_regions` | `region_id` | `sales_transactions` | `region_id` | 1 to Many (`1:*`) | Single |
| `dim_sales_reps` | `rep_id` | `targets` | `rep_id` | 1 to Many (`1:*`) | Single |

---

## 4. Row-Level Security (RLS) Setup
To enforce data governance so regional sales managers only view their region's data:

### Role: `Regional_Manager_North_East`
```dax
[region_id] = 1
```

### Role: `Dynamic_User_Security`
```dax
[email] = USERPRINCIPALNAME()
```
