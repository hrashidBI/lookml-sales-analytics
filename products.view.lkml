view: products {
  sql_table_name: `sales.products` ;;

  dimension: product_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.product_id ;;
    hidden: yes
  }

  dimension: product_name {
    type: string
    sql: ${TABLE}.product_name ;;
    label: "Product Name"
  }

  dimension: product_category {
    type: string
    sql: ${TABLE}.category ;;
    label: "Product Category"
  }

  dimension: product_brand {
    type: string
    sql: ${TABLE}.brand ;;
    label: "Brand"
  }

  dimension: unit_price {
    type: number
    sql: ${TABLE}.unit_price ;;
    label: "Unit Price"
    value_format_name: decimal_2
  }

  dimension: is_active {
    type: yesno
    sql: ${TABLE}.is_active ;;
    label: "Is Active"
  }

  measure: total_products {
    type: count_distinct
    sql: ${product_id} ;;
    label: "Total Products"
  }

  measure: active_products {
    type: count_distinct
    sql: ${product_id} ;;
    filters: [is_active: "yes"]
    label: "Active Products"
  }

  measure: average_unit_price {
    type: average
    sql: ${unit_price} ;;
    label: "Average Unit Price"
    value_format_name: decimal_2
  }
}
