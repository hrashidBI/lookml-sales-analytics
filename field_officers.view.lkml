view: field_officers {
  sql_table_name: `sales.field_officers` ;;

  dimension: field_officer_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.officer_id ;;
    hidden: yes
  }

  dimension: officer_name {
    type: string
    sql: ${TABLE}.officer_name ;;
    label: "Officer Name"
  }

  dimension: officer_type {
    type: string
    sql: ${TABLE}.officer_type ;;
    label: "Officer Type"
    description: "TSM / RSM / DSM"
  }

  dimension: territory {
    type: string
    sql: ${TABLE}.territory ;;
    label: "Territory"
  }

  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
    label: "Region"
  }

  dimension: is_active {
    type: yesno
    sql: ${TABLE}.is_active ;;
    label: "Is Active"
  }

  measure: total_officers {
    type: count_distinct
    sql: ${field_officer_id} ;;
    label: "Total Field Officers"
  }

  measure: tsm_count {
    type: count_distinct
    sql: ${field_officer_id} ;;
    filters: [officer_type: "TSM"]
    label: "TSM Count"
  }

  measure: rsm_count {
    type: count_distinct
    sql: ${field_officer_id} ;;
    filters: [officer_type: "RSM"]
    label: "RSM Count"
  }

  measure: dsm_count {
    type: count_distinct
    sql: ${field_officer_id} ;;
    filters: [officer_type: "DSM"]
    label: "DSM Count"
  }
}
