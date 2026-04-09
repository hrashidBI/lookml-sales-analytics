view: trade_promotions {
  sql_table_name: `sales.trade_promotions` ;;

  dimension: promotion_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.promotion_id ;;
    hidden: yes
  }

  dimension: promotion_name {
    type: string
    sql: ${TABLE}.promotion_name ;;
    label: "Promotion Name"
  }

  dimension: promotion_type {
    type: string
    sql: ${TABLE}.promotion_type ;;
    label: "Promotion Type"
    description: "Special Offer / Trade Discount / Gift / Bundle"
  }

  dimension: target_channel {
    type: string
    sql: ${TABLE}.target_channel ;;
    label: "Target Channel"
  }

  dimension_group: promotion_start {
    type: time
    timeframes: [date, month, year]
    sql: ${TABLE}.start_date ;;
    label: "Promotion Start"
  }

  dimension_group: promotion_end {
    type: time
    timeframes: [date, month, year]
    sql: ${TABLE}.end_date ;;
    label: "Promotion End"
  }

  dimension: is_active {
    type: yesno
    sql: CURRENT_DATE() BETWEEN ${TABLE}.start_date AND ${TABLE}.end_date ;;
    label: "Is Active"
  }

  dimension: discount_percentage {
    type: number
    sql: ${TABLE}.discount_percentage ;;
    label: "Discount %"
    value_format_name: percent_2
  }

  measure: total_promotions {
    type: count
    label: "Total Promotions"
  }

  measure: active_promotions {
    type: count
    filters: [is_active: "yes"]
    label: "Active Promotions"
  }

  measure: promotion_revenue_impact {
    type: sum
    sql: ${TABLE}.revenue_impact ;;
    label: "Promotion Revenue Impact"
    value_format_name: decimal_2
  }

  measure: average_discount {
    type: average
    sql: ${discount_percentage} ;;
    label: "Average Discount %"
    value_format_name: percent_2
  }
}
