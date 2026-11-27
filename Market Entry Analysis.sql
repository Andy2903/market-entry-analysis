USE brandsdata;
DROP table camp_data;
CREATE table camp_data (
	[campaign_id] VARCHAR(15),
	[campaign_type] VARCHAR(15), 
	[target_audience] VARCHAR(25), 
	[duration] DECIMAL(10,2),
    [email_used] VARCHAR(3), 
	[facebook_used] VARCHAR(3), 
	[google_used] VARCHAR(3), 
	[instagram_used]VARCHAR(3), 
	[whatsapp_used] VARCHAR(3), 
	[youtube_used] VARCHAR(3), 
	[impressions] DECIMAL(10,2), 
	[clicks] DECIMAL(10,2), 
	[leads] DECIMAL(10,2), 
	[conversions] DECIMAL(10,2),
    [revenue] DECIMAL(10,2), 
	[acquisition_cost] DECIMAL(10,2), 
	[roi] DECIMAL(10,2), 
	[language]  VARCHAR(15), 
	[engagement_score] DECIMAL(10,2),
    [customer_segment] VARCHAR(25), 
	[date] datetime)	

SELECT COLUMN_NAME,
DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'camp_data'

SELECT * FROM camp_data;


-- Q1.The Demographics Alignment Gap (Audience vs. Segment Conflict)
SELECT 
	target_audience, 
	customer_segment, 
	COUNT(campaign_id) as Total_campaings, 
	CAST(AVG(roi) AS DECIMAL(10,2)) as Avg_ROI
FROM camp_data
GROUP BY target_audience, customer_segment
ORDER BY Avg_ROI DESC;
-- Finding: Campaign volume is distributed evenly across target audiences, with Premium Shopper campaigns generating cross-segment traction and strong overall ROI.
-- Recommendation: Prioritize Premium Shopper targeting at market entry to capture broader customer segments while maintaining strong return on ad spend.


--Q2. Hyper-Localization Efficiency Matrix (Language vs. Segment Performance).
SELECT
	customer_segment, 
	language,
	SUM(acquisition_cost) AS Total_spent, 
	SUM(conversions) AS Total_conversions, 
	CAST(SUM(acquisition_cost)/SUM(conversions) AS DECIMAL (10,2)) AS Cost_per_converstion
FROM camp_data
GROUP BY customer_segment, language
ORDER BY customer_segment, Cost_per_converstion ASC;
-- Finding: English, Hindi, and Tamil deliver identical, top-tier conversion efficiency (0.36 cost per conversion) across Tier-2 Cities and Premium Shoppers.
-- Recommendation: Launch multilingual campaigns across English, Hindi, and Tamil simultaneously in Tier-2 markets without sacrificing acquisition efficiency.


--Q3.Campaign Efficiency Quadrant (Low Cost vs. High Yield)
WITH channel_matrix AS (
    SELECT 'Email' AS channel, COUNT(campaign_id) AS campaign_count, AVG(acquisition_cost) AS avg_cost, AVG(revenue) AS avg_revenue, AVG(roi) AS avg_roi FROM camp_data WHERE email_used = 'YES'
    UNION ALL
    SELECT 'Facebook' AS channel, COUNT(campaign_id) AS campaign_count, AVG(acquisition_cost) AS avg_cost, AVG(revenue) AS avg_revenue, AVG(roi) AS avg_roi FROM camp_data WHERE facebook_used = 'YES'
    UNION ALL
    SELECT 'Google' AS channel, COUNT(campaign_id) AS campaign_count, AVG(acquisition_cost) AS avg_cost, AVG(revenue) AS avg_revenue, AVG(roi) AS avg_roi FROM camp_data WHERE google_used = 'YES'
    UNION ALL
    SELECT 'Instagram' AS channel, COUNT(campaign_id) AS campaign_count, AVG(acquisition_cost) AS avg_cost, AVG(revenue) AS avg_revenue, AVG(roi) AS avg_roi FROM camp_data WHERE instagram_used = 'YES'
    UNION ALL
    SELECT 'WhatsApp' AS channel, COUNT(campaign_id) AS campaign_count, AVG(acquisition_cost) AS avg_cost, AVG(revenue) AS avg_revenue, AVG(roi) AS avg_roi FROM camp_data WHERE whatsapp_used = 'YES'
    UNION ALL
    SELECT 'YouTube' AS channel, COUNT(campaign_id) AS campaign_count, AVG(acquisition_cost) AS avg_cost, AVG(revenue) AS avg_revenue, AVG(roi) AS avg_roi FROM camp_data WHERE youtube_used = 'YES'
), 
total_averages AS (
    SELECT 
        AVG(acquisition_cost) AS overall_avg_cost, 
        AVG(revenue) AS overall_avg_rev, 
        AVG(roi) AS overall_avg_roi
    FROM camp_data
)
SELECT 
    c.channel, 
    c.campaign_count, 
    CAST(c.avg_cost AS DECIMAL(10,2)) AS avg_cost, 
    CAST(c.avg_revenue AS DECIMAL(10,2)) AS avg_revenue, 
    CAST(c.avg_roi AS DECIMAL(10,2)) AS avg_roi,
    CASE 
        WHEN c.avg_cost < t.overall_avg_cost AND c.avg_revenue > t.overall_avg_rev THEN 'High Performer' 
        ELSE 'Below Average' 
    END AS performance_tier
FROM channel_matrix c
CROSS JOIN total_averages t
ORDER BY c.avg_roi DESC;
-- Finding: Email and Instagram outperform all other channels by generating above-average revenue at below-average acquisition cost.
-- Recommendation: Allocate primary launch budget toward Email and Instagram to maximize early market-entry ROI.


--Q4.The Engagement Velocity Index (Score vs. Conversion Efficiency)
SELECT
	CASE WHEN engagement_score < 11 THEN 'Low Engagement (0-10)'
		 WHEN engagement_score < 21 THEN 'Medium Engagement (11-20)'
		 ELSE 'High Engagement (>20)'
		 END AS Engagement_tier,
	COUNT(campaign_id) AS campaign_count,
	CAST((SUM(conversions)*100.0/SUM(clicks)) AS DECIMAL(10,2)) AS clicks_to_conversion_pct,
	CAST(AVG(roi) AS DECIMAL(10,2)) as Avg_ROI
FROM camp_data
GROUP BY CASE WHEN engagement_score < 11 THEN 'Low Engagement (0-10)'
			  WHEN engagement_score < 21 THEN 'Medium Engagement (11-20)'
			  ELSE 'High Engagement (>20)'
			  END
ORDER BY Avg_ROI DESC;
-- Finding: High-engagement campaigns (>20 score) make up the smallest share of runs but deliver the highest click-to-conversion rate and ROI.
-- Recommendation: Shift creative strategy toward interactive, high-engagement formats rather than high-volume, low-engagement impressions.


--Q5. The Channel Saturation Point (Duration vs. ROI Decay)
WITH duration_details AS (
    SELECT 
        CASE WHEN duration < 11 THEN 'Short (1-10 Days)'
             WHEN duration < 21 THEN 'Medium (11-20 Days)' 
             ELSE 'Long (21-30 Days)' 
			 END AS duration_category,
			 roi 
    FROM camp_data
)
SELECT 
    duration_category, 
    CAST(SUM(roi) * 100.0 / (SELECT SUM(roi) FROM camp_data) AS DECIMAL(10,2)) AS pct_of_total_roi
FROM duration_details
GROUP BY duration_category
ORDER BY pct_of_total_roi DESC;
-- Finding: Medium-to-long campaigns (11-30 days) account for the majority of cumulative ROI compared to short bursts under 10 days.
-- Recommendation: Run sustained 20-30 day campaign cycles during launch to allow ad algorithms and customer frequency to convert.


--Q6. Marketing Funnnel Conversion Rates by Customer Segment.
SELECT
	customer_segment,   
	CAST(100*SUM(clicks)/SUM(impressions) AS DECIMAL(10,2)) AS 'click_through_rate(CTR)',
	CAST(100*SUM(leads)/SUM(clicks) AS DECIMAL(10,2)) AS 'Cliks_to_lead_conversion_rate(opt-in_rate)', 
	CAST(100*SUM(conversions)/SUM(leads) AS DECIMAL(10,2)) AS 'leads_to_sale_conversion(close_Rate)'
FROM camp_data
GROUP BY customer_segment;
-- Finding: Ad creatives attract strong click-through rates and ~55% of captured leads convert to sales, but ~60% of clickers drop off before submitting lead details.
-- Recommendation: Optimize landing-page hooks, load speed, and lead-capture offers to recover lost click-to-lead traffic.


-- Q7. Monthly Revenue Growth & Engagement Trend (MoM Analysis)
WITH monthly_data AS 
	(SELECT 
		FORMAT(date, 'yyyy-MM') AS sales_month,
		CAST(AVG(engagement_score) AS DECIMAL(10,2)) AS Avg_engagement_score,
		SUM(revenue) AS monthly_sales 
	FROM camp_data
	GROUP BY FORMAT(date, 'yyyy-MM')
),
sales_growth AS (
	SELECT 
		sales_month, 
		Avg_engagement_score, 
		monthly_sales,
		LAG(monthly_sales,1,monthly_sales) OVER (ORDER BY months ASC) AS Prev_sales
	FROM monthly_data)
SELECT 
	sales_month, 
	Avg_engagement_score, 
	monthly_sales, 
	CAST((monthly_sales-prev_sales)*100/prev_sales AS DECIMAL(10,2)) AS 'mom_growth%'
FROM sales_growth;
-- Finding: Tracks month-over-month revenue momentum alongside average engagement scores to monitor post-launch scaling stability.


GO
-- Reporting View -- 
CREATE VIEW campaign_performance AS (
	SELECT
			campaign_type,
			target_audience,		
			language, 
			COUNT(campaign_id) AS No_of_campaign, 
			SUM(duration) AS Total_duration, 
			SUM(acquisition_cost) AS Total_spend, 
			SUM(revenue) AS Total_Revenue, 
			SUM(engagement_score) AS Total_engagement,
			SUM(impressions) AS Total_impression, 
			SUM(clicks) AS Total_clicks,
			SUM(leads) AS Total_leads, 
			SUM(conversions) AS Total_conver, 
			CAST((SUM(clicks)*100)/SUM(impressions) AS DECIMAL(10,2)) AS Click_through_rate, 
			CAST((SUM(leads)*100)/SUM(clicks) AS DECIMAL(10,2)) AS Click_to_leads_rt, 
			CAST((SUM(conversions)*100)/SUM(leads) AS DECIMAL(10,2)) AS Leads_to_conve_rt
	FROM camp_data
	GROUP BY campaign_type, 
			 target_audience,
			 language);
GO

