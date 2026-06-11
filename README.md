⨀  Superstore Sales Analytics Dashboard

⨀ Project Overview

This project demonstrates a complete end-to-end Data Analytics workflow using PostgreSQL and Streamlit. The objective was to transform raw sales transaction data into actionable business insights through data cleaning, dimensional modeling, SQL analytics, and interactive dashboard development.

The project covers the full analytics lifecycle:

Raw Data → Data Cleaning -> Data Warehouse -> SQL Analytics -> Business Insights -> Interactive Dashboard


⨀ Technologies Used

• PostgreSQL
• SQL
• Python
• Pandas
• SQLAlchemy
• Streamlit
• VS Code



⨀ Database Architecture

⨀ Fact Table

• fact_sales

⨀ Dimension Tables

• dim_customers
• dim_products
• dim_locations
• dim_orders

⨀ Staging Table

• stg_superstore_orders

⨀ Dashboard Tables

• sales_summary
• category_summary
• regional_summary
• yearly_summary
• top_customers
• top_products


⨀ SQL Skills Demonstrated

⨀ Data Cleaning

• Missing value validation
• Duplicate detection
• Data type conversion
• Date formatting
• Numeric standardization

⨀ SQL Analytics

• Joins
• Aggregations
• GROUP BY
• HAVING
• CASE WHEN
• Subqueries
• Common Table Expressions (CTEs)

⨀ Advanced SQL

• ROW_NUMBER()
• RANK()
• DENSE_RANK()
• LAG()
• Running Totals
• Year-over-Year Growth Analysis

⨀ Data Warehousing

• Star Schema Design
• Fact and Dimension Modeling
• Analytical Tables
• SQL Views


⨀ Key Business Insights

⨀ Best Performing Category

Technology generated the highest sales and profit across all categories.

⨀ Weakest Category

Furniture generated high revenue but comparatively lower profitability.

⨀ Best Region

Central region produced the highest total profit.

⨀ Weakest Region

Southeast Asia generated significant sales but achieved only a 2.02% profit margin.

⨀ Top Customer

Tom Ashbrook was the highest revenue-generating customer.

⨀ Most Loss-Making Customer

Cindy Stewart generated the largest overall loss.

⨀ Top Product

Apple Smart Phone, Full Size achieved the highest sales.

⨀ Most Loss-Making Product

Cubify CubeX 3D Printer Double Head Print generated the largest loss.


⨀ Dashboard Features

⨀ Executive KPIs

• Total Sales
• Total Profit
• Total Orders
• Total Customers
• Profit Margin

⨀ Visual Analytics

• Yearly Sales Trend
• Category Performance
• Regional Performance

⨀ Business Intelligence Tables

• Top 10 Customers
• Top 10 Products


⨀ Project Structure

The project is organized into the following main components:

• data/ – Raw Superstore dataset
• database/ – Database creation and data loading scripts
• queries/ – SQL scripts for cleaning, analysis, business insights, views, and dashboard tables
• docs/ – Business understanding, data dictionary, and project documentation
• screenshots/ – Dashboard and database screenshots
• streamlit_app/ – Streamlit dashboard application
• README.md – Project documentation

Key SQL files include:

• create_tables.sql
• load_data.sql
• data_cleaning.sql
• basic_analysis.sql
• intermediate_analysis.sql
• advanced_analysis.sql
• business_insights.sql
• views.sql
• dashboard_tables.sql


⨀ Future Improvements

• Interactive filters
• Downloadable reports
• Streamlit Cloud deployment
• Advanced customer segmentation
• Predictive analytics using Machine Learning


⨀ Author

Gul E Zehra Soomro

