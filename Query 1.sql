-- Marketing Data Insights Query (Google Analytics Sample Dataset)
SELECT
  PARSE_DATE('%Y%m%d', date) AS session_date,

  -- Traffic & Channel Info
  CASE
    WHEN trafficSource.medium = 'organic' THEN 'Organic Search'
    WHEN trafficSource.medium = 'cpc' THEN 'Paid Search'
    WHEN trafficSource.medium = 'referral' THEN 'Referral'
    WHEN trafficSource.medium = '(none)' THEN 'Direct'
    ELSE 'Other'
  END AS channel_group,
  trafficSource.source AS source,
  trafficSource.medium AS medium,
  device.deviceCategory AS device,
  geoNetwork.country AS country,

  -- Core Metrics
  SUM(totals.visits) AS sessions,
  SUM(totals.pageviews) AS pageviews,
  SAFE_DIVIDE(SUM(totals.pageviews), SUM(totals.visits)) AS pages_per_session,
  SAFE_MULTIPLY(SAFE_DIVIDE(SUM(totals.bounces), SUM(totals.visits)), 100) AS bounce_rate,
  SUM(totals.transactions) AS transactions,
  SAFE_MULTIPLY(SAFE_DIVIDE(SUM(totals.transactions), SUM(totals.visits)), 100) AS conversion_rate,
  SAFE_DIVIDE(SUM(totals.totalTransactionRevenue), 1000000) AS revenue_million_usd,

  -- Derived Metrics
  SAFE_DIVIDE(SUM(totals.totalTransactionRevenue), SUM(totals.transactions)) AS avg_order_value,
  SAFE_DIVIDE(SUM(totals.totalTransactionRevenue), SUM(totals.visits)) AS revenue_per_session

FROM
  `bigquery-public-data.google_analytics_sample.ga_sessions_*`

WHERE
  _TABLE_SUFFIX BETWEEN '20170701' AND '20170731'  -- Filter: July 2017 data

GROUP BY
  session_date, channel_group, source, medium, device, country
ORDER BY
  session_date, revenue_million_usd DESC;
