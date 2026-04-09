connection: "bigquery_sales"

include: "/views/*.view.lkml"

datagroup: daily_refresh {
  sql_trigger: SELECT MAX(DATE(created_at)) FROM sales.orders ;;
  max_cache_age: "24 hours"
}

explore: orders {
  label: "Sales Analytics"
  description: "End-to-end sales performance analysis"

  join: distributors {
    type: left_outer
    sql_on: ${orders.distributor_id} = ${distributors.distributor_id} ;;
    relationship: many_to_one
  }

  join: products {
    type: left_outer
    sql_on: ${orders.product_id} = ${products.product_id} ;;
    relationship: many_to_one
  }

  join: field_officers {
    type: left_outer
    sql_on: ${orders.field_officer_id} = ${field_officers.field_officer_id} ;;
    relationship: many_to_one
  }

  join: trade_promotions {
    type: left_outer
    sql_on: ${orders.promotion_id} = ${trade_promotions.promotion_id} ;;
    relationship: many_to_one
  }
}

explore: kpi_dashboard {
  label: "Executive KPI Dashboard"
  description: "C-suite KPI monitoring — Sales, Revenue, Distributor Performance"
}

explore: distributor_performance {
  label: "Distributor Performance"
  description: "250+ distributor KPI monitoring and trade promotion tracking"

  join: distributors {
    type: left_outer
    sql_on: ${distributor_performance.distributor_id} = ${distributors.distributor_id} ;;
    relationship: many_to_one
  }
}
