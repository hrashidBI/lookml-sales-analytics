view: orders {
  sql_table_name: `sales.orders` ;;

  dimension: order_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.order_id ;;
    label: "Order ID"
  }

  dimension: distributor_id {
    type: string
    sql: ${TABLE}.distributor_id ;;
    hidden: yes
  }

  dimension: product_id {
    type: string
    sql: ${TABLE}.product_id ;;
    hidden: yes
  }

  dimension: field_officer_id {
    type: string
    sql: ${TABLE}.field_officer_id ;;
    hidden: yes
  }

  dimension: promotion_id {
    type: string
    sql: ${TABLE}.promotion_id ;;
    hidden: yes
  }

  dimension_group: order {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    sql: ${TABLE}.order_date ;;
    label: "Order"
  }

  dimension: order_status {
    type: string
    sql: ${TABLE}.status ;;
    label: "Order Status"
  }

  dimension: order_type {
    type: string
    sql: ${TABLE}.order_type ;;
    label: "Order Type"
  }

  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
    label: "Region"
  }

  dimension: channel {
    type: string
    sql: ${TABLE}.channel ;;
    label: "Sales Channel"
    description: "B2B, B2C, Institution, Retail"
  }

  dimension: is_replacement {
    type: yesno
    sql: ${TABLE}.is_replacement ;;
    label: "Is Replacement Order"
  }

  dimension: revenue {
    type: number
    sql: ${TABLE}.revenue ;;
    hidden: yes
  }

  measure: total_orders {
    type: count
    label: "Total Orders"
    drill_fields: [order_id, order_date, distributor_id, order_status]
  }

  measure: total_revenue {
    type: sum
    sql: ${TABLE}.revenue ;;
    label: "Total Revenue"
    value_format_name: decimal_2
  }

  measure: average_order_value {
    type: average
    sql: ${TABLE}.revenue ;;
    label: "Average Order Value"
    value_format_name: decimal_2
  }

  measure: total_quantity {
    type: sum
    sql: ${TABLE}.quantity ;;
    label: "Total Quantity"
  }

  measure: completed_orders {
    type: count
    filters: [order_status: "completed"]
    label: "Completed Orders"
  }

  measure: pending_orders {
    type: count
    filters: [order_status: "pending"]
    label: "Pending Orders"
  }

  measure: replacement_orders {
    type: count
    filters: [is_replacement: "yes"]
    label: "Replacement Orders"
  }

  measure: order_fulfillment_rate {
    type: number
    sql: ${completed_orders} / NULLIF(${total_orders}, 0) ;;
    label: "Order Fulfillment Rate"
    value_format_name: percent_2
  }
}
