# Analytics Guide

## What the Ecommerce platform workspaces contain

Ecommerce platform is the main company workspace with data for all merchants. BigBox Retailer, Clothing Retailer and Electronics Retailer are merchant workspaces: each sees only its own orders (workspace data filter on client_id) and its own product categories. All of them share the same metrics, dashboards and definitions, so a number means the same thing in every workspace. Data covers order lines, returns, customers, products and monthly inventory, from late 2021 until today. Questions asked in a merchant workspace are always answered for that merchant only.

## How net sales and revenue are calculated

Net Sales is the revenue measure to use for revenue, sales or turnover. It starts from Total Sales (unit price × quantity of processed orders), subtracts Total Discounts and subtracts Total Returns (money refunded for returned products). Only processed orders count; carts and canceled orders never add revenue. Total Sales is gross revenue before discounts and returns. The Net Sales Breakdown and Sales to Net Revenue Breakdown charts show this path step by step. Net Sales is the first KPI on the Overview dashboard.

## How gross profit and gross margin are calculated

Gross Profit is Net Sales minus COGS. COGS is the cost of goods sold for processed orders (unit cost × quantity) minus the cost of returned units. Gross Margin is Gross Profit divided by Net Sales: 50 % means half of every dollar of net sales is left after paying for the goods. Use Gross Profit for amounts and Gross Margin for percentages or profitability comparisons. Total Product Costs in the waterfall charts is the same cost shown as a negative amount, so the bars step down from sales to what is left.

## Which orders count: order status

Every order has one status: Processed (paid and fulfilled), In Cart (started but not paid) or Canceled. Net Orders counts processed orders and is the standard order count. Orders (All Statuses) counts every order including carts and cancellations; use it for funnel, cart or cancellation questions. Net Delivered Orders is processed minus canceled orders, the last step of the Order Fulfillment Funnel. The Order Status Breakdown and Orders by Status Over Time charts on the Sales dashboard show the mix of statuses.

## Average order value and net sales per order

Average Order Value is Net Sales divided by Net Orders: what a completed order is worth on average. Net Sales per Order (All Statuses) divides by all orders including carts and canceled orders, so it is lower and only useful as a trend against its all-time average. For questions about basket value or order size in money, use Average Order Value. It is one of the four KPIs on the Sales dashboard. Orders often contain several products, so the average order value is in the thousands of dollars.

## Which date to use for time questions

Use Date for all time filters and trends. Date is the order date for order lines, the return date for returns and the snapshot month for inventory, so sales, returns and stock line up on one timeline. Order Date and Return Date exist for questions about those events only. Customer Signup Date is when the customer account was created; use it only for signup questions. Dashboards default to the last quarter. Relative periods such as last quarter, this year or the last 12 months are always calculated on Date.

## Repeat customers, retention and new customers

To measure loyalty, use Customers with Multiple Orders (repeat buyers) and Customers with Single Order (one-time buyers). New Customers only counts customers who ordered on the day they signed up, which is rare in this data, so Customer Retention Rate stays near 100 % and Returning Customers is almost equal to Active Customers. Do not use those three for retention questions. The One-Time vs Repeat Customers chart on the Customers dashboard compares the two groups side by side.

## Customer value metrics

Active Customers counts customers with at least one order in the period. Average Sales per Customer is Net Sales divided by Active Customers. Orders per Customer is Net Orders divided by Active Customers. Customer Lifetime Value estimates the value of a customer as average sales per customer times orders per customer. Top 10 and Bottom 10 Customers rank customers by net sales. These KPIs sit on the Customers dashboard with weekly trends. Spending per customer means Average Sales per Customer.

## Countries, states, cities and regions

Customers are in two countries: the United States and Canada. Customer Country answers questions about regions or markets, Customer State covers US states and Canadian provinces, and Customer City gives the city. Maps use the city coordinates for points and state codes for area maps. The Overview dashboard has US and Canada tabs that keep all other filters when you switch. Top 5 Cities by Net Sales and Top 5 States by Orders rank locations; the maps show where customers and orders are.

## Products, brands, categories and ratings

Products belong to five categories: Audio & Video Accessories, Clothing, Computers & Accessories, Furniture and Home Goods, and to 39 brands such as Adidas, Apple, IKEA and Nike. Product Rating is a star rating from * to *****; Average Product Rating averages the numeric 1–5 rating. Products Sold counts different products in processed orders; Average Product Price is the average unit selling price. The Product Performance Trends cards show each product's photo, weekly net sales, price, cost and rating.

## Sales goal and the Sales growth target parameter

Net Sales Goal is the previous period's net sales increased by the Sales growth target (%) parameter, 10 % by default. Change the parameter on the Sales dashboard filter bar to move the goal. Net Sales vs Goal shows net sales as a share of the goal: under 100 % means the goal is not yet reached. The parameter accepts 0 to 100. The goal follows the date filter, so for last quarter it compares with the quarter before. The Net Sales vs Goal (Bullet) chart shows the same comparison as a single bar with the goal as a marker.

## Top N rankings and the Top N parameter

The Top N parameter, 10 by default and between 3 and 50, sets how many products the Top N Sold Products chart shows on the Products dashboard. It drives the Net Orders (Top N) metric, which keeps net orders only for the top N items in the view. Other rankings, such as Top 10 Customers or Best-Selling Product Brands, use a fixed top 10. When a question asks for another number, such as the top 5 brands, build that ranking directly instead of changing the parameter.

## Brand segments: what clusters 0 to 3 mean

The Brand Performance Segments chart groups brands by net sales and net orders into four clusters. Cluster 0 are Challengers with solid sales and orders, Cluster 1 are Niche Brands with low sales and orders, Cluster 2 are Leaders with the highest sales and orders, and Cluster 3 are Emerging Players with moderate performance. Clusters are calculated from the data in view. Use the clusters to compare groups of brands; for one brand's numbers use Net Sales and Net Orders by Product Brand.

## Price elasticity of demand

Price Elasticity of Demand is approximated as the correlation between unit price and quantity ordered, from −100 % to 100 %. A negative value means customers buy less when the price is higher; a value near zero means price barely changes demand. Unit Elastic is only a fixed reference value, not a measurement. The Price Elasticity by Product Brand chart on the Products dashboard shows one column per brand; brands with large negative values are the most price-sensitive, so discounts there move demand the most.

## Returns and return rate

Total Returns is the money refunded for returned products. Return Rate (Units) divides returned units by units sold on processed orders, so it compares quantities, not money. Returns are dated by Date (the return date), so a return can fall into a later period than its original order. Use Total Returns for refund or returns value questions and Return Rate (Units) for how often products come back; Return Rate (Units) by Product Category shows which categories come back most often.

## Inventory and stock levels

Monthly Inventory holds one snapshot per product and month: Stock at Beginning of Month (BOM) and Stock at End of Month (EOM). Use it for stock level and inventory turnover questions, filtered by Inventory Month or Date. Inventory is not linked to customers, so it cannot be split by customer country. Inventory turnover compares units sold with average stock: low turnover means stock stays on the shelf for long. Stock levels are counts of units, not money; for current stock use Stock at End of Month of the latest month.

## Which dashboard answers which question

1. Overview gives the executive picture: net sales, orders, active customers, gross profit, geography and brands, with US and Canada tabs. 2. Sales covers net sales against the goal, average order value, margin, the sales forecast and order status. 3. Customers covers repeat buyers, customer value, location and top and bottom customers. 4. Products covers prices, product rankings with Top N, brand profitability and price elasticity. Each dashboard opens with a short intro and example questions for the AI Assistant.
