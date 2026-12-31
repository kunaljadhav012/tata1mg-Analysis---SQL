# tata1mg-Analysis---SQL
This MySQL project analyzes tata1mg_db to uncover key e-pharmacy metrics across four areas. It calculates October 2026 KPIs (total and delivered orders, revenue, and AOV), identifies the top 10 cities by order volume and share, tracks late express deliveries (>60 mins) per city using CTEs, and measures YoY revenue growth for Fever &amp; Cold products.

Project Overview - 
This project uses MySQL to analyze the tata1mg_db database, focusing on operational performance, geographic distribution, delivery efficiency, and seasonal sales growth for an e-pharmacy business. The queries are structured to extract actionable business insights using multi-table joins, conditional aggregations, Common Table Expressions (CTEs), and date/time calculations.

Database Tables Used - orders: Order details, statuses, timestamps, delivery types, and order valuesorder_items: Line-item quantities, unit prices, and fulfillment statusesproducts: Product IDs and categories (e.g., Fever & Cold)customers: Customer records linked to city IDscities: City IDs and names for geographic grouping

Key Analyses & Business Questions -
1. Monthly Performance KPIs (October 2026)Calculates core e-pharmacy metrics for October 2026 in a single pass using conditional aggregation (CASE WHEN):Total Orders: Overall volume of orders placed in October 2026.Delivered Orders: Count of orders successfully marked as 'delivered'.Total Revenue: Sum of order_value for delivered orders.Average Order Value (AOV): Average spend per delivered order, rounded to two decimal places.
2. Top 10 Cities by Order ShareJoins cities, customers, and orders to rank the top 10 cities by total order volume. Uses a scalar subquery to compute each city's percentage share relative to all orders in the database.
3. Express Delivery Delay AnalysisUses a CTE (order_time) and TIMESTAMPDIFF to measure delivery duration in minutes for 'Express' orders across cities. Calculates the percentage of orders delivered after 60 minutes per city, ordered from highest to lowest delay rate to pinpoint logistics bottlenecks.
4. Year-over-Year (YoY) Seasonal GrowthCompares September–October 2026 against September–October 2025 revenue for the Fever & Cold category. Uses separate CTEs (sales_25 and sales_26) to aggregate quantity * unit_price strictly for fulfilled items in delivered orders, then joins both periods to calculate the percentage YoY revenue growth.
  
SQL Techniques Demonstrated - Conditional Aggregation: SUM(CASE WHEN ... END) and AVG(CASE WHEN ... END)CTEs (WITH clause): Modularizing multi-step delivery time and YoY sales calculationsJoins: Multi-table JOIN with ON and USING clauses across normalized tablesDate & Time Functions: Range-based datetime filtering and TIMESTAMPDIFFSubqueries & Math: Percentage share calculations, ROUND(), and string formatting with CONCAT(
