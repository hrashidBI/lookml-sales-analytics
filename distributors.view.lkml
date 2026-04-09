view: distributors {
  sql_table_name: `sales.distributors` ;;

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

  dimension: distributor_region {
    type: string
    sql: ${TABLE}.region ;;
    label: "Region"
  }

  dimension: distributor_zone {
    type: string
    sql: ${TABLE}.zone ;;
    label: "Zone"
  }

  dimension: distributor_type {
    type: string
    sql: ${TABLE}.distributor_type ;;
    label: "Distributor Type"
  }

  dimension: is_active {
    type: yesno
    sql: ${TABLE}.is_active ;;
    label: "Is Active"
  }

  dimension_group: onboarded {
    type: time
    timeframes: [date, month, year]
    sql: ${TABLE}.onboarded_date ;;
    label: "Onboarded"
  }

  dimension: credit_limit {
    type: number
    sql: ${TABLE}.credit_limit ;;
    label: "Credit Limit"
    value_format_name: decimal_2
  }

  measure: total_distributors {
    type: count_distinct
    sql: ${distributor_id} ;;
    label: "Total Distributors"
  }

  measure: active_distributors {
    type: count_distinct
    sql: ${distributor_id} ;;
    filters: [is_active: "yes"]
    label: "Active Distributors"
  }

  measure: average_credit_limit {
    type: average
    sql: ${credit_limit} ;;
    label: "Average Credit Limit"
    value_format_name: decimal_2
  }
}
