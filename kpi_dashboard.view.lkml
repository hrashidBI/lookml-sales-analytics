view: kpi_dashboard {
  derived_table: {
    sql:
      SELECT
        DATE_TRUNC(order_date, MONTH)           AS month,
        region,
        channel,
        COUNT(DISTINCT order_id)                AS total_orders,
        SUM(revenue)                            AS total_revenue,
        COUNT(DISTINCT distributor_id)          AS active_distributors,
        SUM(quantity)                           AS total_quantity,
        COUNTIF(status = 'completed')           AS completed_orders,
        COUNTIF(status = 'pending')             AS pending_orders,
        COUNTIF(is_replacement = TRUE)          AS replacement_orders,
        AVG(revenue)                            AS avg_order_value
      FROM `sales.orders`
      WHERE order_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 24 MONTH)
      GROUP BY 1, 2, 3
    ;;
    datagroup_trigger: daily_refresh
  }

  dimension_group: month {
    type: time
    timeframes: [month, quarter, year]
    sql: ${TABLE}.month ;;
    label: "Month"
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
  }

  measure: total_orders {
    type: sum
    sql: ${TABLE}.total_orders ;;
    label: "Total Orders"
  }

  measure: total_revenue {
    type: sum
    sql: ${TABLE}.total_revenue ;;
    label: "Total Revenue"
    value_format_name: decimal_2
  }

  measure: active_distributors {
    type: sum
    sql: ${TABLE}.active_distributors ;;
    label: "Active Distributors"
  }

  measure: total_quantity {
    type: sum
    sql: ${TABLE}.total_quantity ;;
    label: "Total Quantity"
  }

  measure: completed_orders {
    type: sum
    sql: ${TABLE}.completed_orders ;;
    label: "Completed Orders"
  }

  measure: pending_orders {
    type: sum
    sql: ${TABLE}.pending_orders ;;
    label: "Pending Orders"
  }

  measure: replacement_orders {
    type: sum
    sql: ${TABLE}.replacement_orders ;;
    label: "Replacement Orders"
  }

  measure: fulfillment_rate {
    type: number
    sql: SUM(${TABLE}.completed_orders) / NULLIF(SUM(${TABLE}.total_orders), 0) ;;
    label: "Fulfillment Rate"
    value_format_name: percent_2
  }

  measure: average_order_value {
    type: average
    sql: ${TABLE}.avg_order_value ;;
    label: "Average Order Value"
    value_format_name: decimal_2
  }
}
