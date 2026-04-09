view: distributor_performance {
  derived_table: {
    sql:
      SELECT
        o.distributor_id,
        d.distributor_name,
        d.region,
        d.zone,
        d.distributor_type,
        DATE_TRUNC(o.order_date, MONTH)         AS month,
        COUNT(DISTINCT o.order_id)              AS total_orders,
        SUM(o.revenue)                          AS total_revenue,
        COUNTIF(o.status = 'completed')         AS completed_orders,
        COUNTIF(o.status = 'pending')           AS pending_orders,
        SUM(o.quantity)                         AS total_quantity,
        AVG(o.revenue)                          AS avg_order_value,
        d.credit_limit,
        SUM(o.revenue) / NULLIF(d.credit_limit, 0) AS credit_utilization
      FROM `sales.orders` o
      LEFT JOIN `sales.distributors` d
        ON o.distributor_id = d.distributor_id
      WHERE o.order_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 12 MONTH)
      GROUP BY 1, 2, 3, 4, 5, 6, 13
    ;;
    datagroup_trigger: daily_refresh
  }

  dimension: distributor_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.distributor_id ;;
    hidden: yes
  }

  dimension: distributor_name {
    type: string
    sql: ${TABLE}.distributor_name ;;
    label: "Distributor Name"
  }

  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
    label: "Region"
  }

  dimension: zone {
    type: string
    sql: ${TABLE}.zone ;;
    label: "Zone"
  }

  dimension: distributor_type {
    type: string
    sql: ${TABLE}.distributor_type ;;
    label: "Distributor Type"
  }

  dimension_group: month {
    type: time
    timeframes: [month, quarter, year]
    sql: ${TABLE}.month ;;
    label: "Month"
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

  measure: credit_utilization_rate {
    type: average
    sql: ${TABLE}.credit_utilization ;;
    label: "Credit Utilization Rate"
    value_format_name: percent_2
  }

  measure: total_distributors {
    type: count_distinct
    sql: ${distributor_id} ;;
    label: "Total Distributors"
  }
}
