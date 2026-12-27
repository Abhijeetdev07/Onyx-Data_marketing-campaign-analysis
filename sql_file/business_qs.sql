CREATE DATABASE marketing_campaign_analysis;
use marketing_campaign_analysis;

select count(*) from marketing_campaign_data;

select * from marketing_campaign_data;

DESCRIBE marketing_campaign_data;


SELECT
    SUM(daily_average_cpc IS NULL) AS missing_cpc,
    SUM(ROAS IS NULL) AS missing_roas
FROM marketing_campaign_data;


SELECT campaign, COUNT(*) AS total_records
FROM marketing_campaign_data
GROUP BY campaign;

SELECT channel, COUNT(*) AS total_records
FROM marketing_campaign_data
GROUP BY channel;


--  What is the overall advertising performance (impressions, clicks, spend, conversions and revenue)? 

SELECT
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    round(sum(spend_gbp),2) AS total_spend,
    SUM(conversions) AS total_conversions,
    round(SUM(total_conversion_value_gbp),2) AS total_revenue
FROM marketing_campaign_data;


--  Q2. What are the overall CTR, CPC, Conversion Rate and ROAS?

SELECT
    ROUND(SUM(clicks) / SUM(impressions) * 100, 2) AS CTR,
    ROUND(SUM(spend_gbp) / SUM(clicks), 2) AS CPC,
    ROUND(SUM(conversions) / SUM(clicks) * 100, 2) AS Conversion_Rate,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data;



-- 3	Which campaign generated the highest ROAS?

SELECT
    campaign,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY campaign
ORDER BY ROAS DESC;

-- 4	Which campaign generated the highest conversion value?

SELECT
    campaign,
    ROUND(SUM(total_conversion_value_gbp), 2) AS total_revenue
FROM marketing_campaign_data
GROUP BY campaign
ORDER BY total_revenue DESC;

-- 5	Which city delivered the highest ROAS and conversion rate?

SELECT
    city_location,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS,
    ROUND(SUM(conversions) / SUM(clicks) * 100, 2) AS conversion_rate
FROM marketing_campaign_data
GROUP BY city_location
ORDER BY ROAS DESC;

-- 6	Which advertising channel generated the highest ROAS?

SELECT
    channel,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY channel
ORDER BY ROAS DESC;

-- 7	Which channel generated the most conversions and revenue?

SELECT
    channel,
    SUM(conversions) AS total_conversions,
    ROUND(SUM(total_conversion_value_gbp), 2) AS total_revenue
FROM marketing_campaign_data
GROUP BY channel
ORDER BY total_revenue DESC;

-- 8	Which device (Desktop or Mobile) performed better?

SELECT
    device,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    ROUND(SUM(total_conversion_value_gbp), 2) AS revenue,
    ROUND(SUM(conversions) / SUM(clicks) * 100, 2) AS conversion_rate,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY device;

-- 9	Which advertisement type (Collection or Discount) performed better?

SELECT
    ad,
    SUM(conversions) AS total_conversions,
    ROUND(SUM(total_conversion_value_gbp), 2) AS revenue,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY ad
ORDER BY ROAS DESC;

-- 10	Which month had the highest advertising spend?

SELECT
    month,
    ROUND(SUM(spend_gbp), 2) AS total_spend
FROM marketing_campaign_data
GROUP BY month
ORDER BY total_spend DESC;

-- 11	Which month generated the highest conversion value?

SELECT
    month,
    ROUND(SUM(total_conversion_value_gbp), 2) AS total_revenue
FROM marketing_campaign_data
GROUP BY month
ORDER BY total_revenue DESC;

-- 12	How did ROAS change month by month?

SELECT
    month,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY month
ORDER BY month;

-- 13	Which channel and city combination delivered the highest ROAS?

SELECT
    channel,
    city_location,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY channel, city_location
ORDER BY ROAS DESC;

-- 14	Which campaign and device combination delivered the highest conversion rate?

SELECT
    campaign,
    device,
    ROUND(SUM(conversions) / SUM(clicks) * 100, 2) AS conversion_rate
FROM marketing_campaign_data
GROUP BY campaign, device
ORDER BY conversion_rate DESC;

-- 15	Which advertisement and channel combination generated the highest ROAS?

SELECT
    ad,
    channel,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY ad, channel
ORDER BY ROAS DESC;

-- 16	Which campaigns or channels have high spending but comparatively low ROAS?

SELECT
    channel,
    ROUND(SUM(spend_gbp), 2) AS total_spend,
    ROUND(SUM(total_conversion_value_gbp) / SUM(spend_gbp), 2) AS ROAS
FROM marketing_campaign_data
GROUP BY channel
ORDER BY total_spend DESC;

-- 17	Are there records with zero advertising spend but positive clicks?

SELECT COUNT(*) AS affected_records
FROM marketing_campaign_data
WHERE spend_gbp = 0
AND clicks > 0;

-- 18	How many clicks and conversions came from zero-spend records?

SELECT
    COUNT(*) AS total_records,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions
FROM marketing_campaign_data
WHERE spend_gbp = 0
AND clicks > 0;

-- 19	Are there records where conversions exceed clicks?

SELECT COUNT(*) AS affected_records
FROM marketing_campaign_data
WHERE conversions > clicks;

-- 20	Which campaigns, cities or channels have the most zero-spend records?

SELECT
    campaign,
    COUNT(*) AS zero_spend_records
FROM marketing_campaign_data
WHERE spend_gbp = 0
AND clicks > 0
GROUP BY campaign
ORDER BY zero_spend_records DESC;

-- city wise 

SELECT
    city_location,
    COUNT(*) AS zero_spend_records
FROM marketing_campaign_data
WHERE spend_gbp = 0
AND clicks > 0
GROUP BY city_location
ORDER BY zero_spend_records DESC;

-- channel wise 

SELECT
    channel,
    COUNT(*) AS zero_spend_records
FROM marketing_campaign_data
WHERE spend_gbp = 0
AND clicks > 0
GROUP BY channel
ORDER BY zero_spend_records DESC;




