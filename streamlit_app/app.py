import streamlit as st
import pandas as pd


st.set_page_config(
    page_title="Superstore Sales Dashboard",
    page_icon="",
    layout="wide"
)

from sqlalchemy import create_engine
import os

engine = create_engine("postgresql+psycopg2://postgres:PASSWORD@localhost:5432/superstore_db")
st.title("Superstore Sales Analytics Dashboard")

# KPI Section
kpi_df = pd.read_sql("SELECT * FROM sales_summary;", engine)

col1, col2, col3, col4, col5 = st.columns(5)

col1.metric("Total Sales", f"${kpi_df['total_sales'][0]:,.0f}")
col2.metric("Total Profit", f"${kpi_df['total_profit'][0]:,.0f}")
col3.metric("Total Orders", f"{kpi_df['total_orders'][0]:,.0f}")
col4.metric("Customers", f"{kpi_df['total_customers'][0]:,.0f}")
col5.metric("Profit Margin", f"{kpi_df['profit_margin_pct'][0]}%")

# Yearly Sales Trend
yearly_df = pd.read_sql(
    "SELECT * FROM yearly_summary ORDER BY year;",
    engine
)

st.subheader("Yearly Sales Trend")
st.line_chart(yearly_df.set_index("year")["total_sales"])


# Category + Regional Analysis

regional_df = pd.read_sql(
    "SELECT * FROM regional_summary ORDER BY total_sales DESC;",
    engine
)

# Category Sales
category_df = pd.read_sql(
    "SELECT * FROM category_summary;",
    engine
)

col1, col2 = st.columns(2)

with col1:
    st.subheader("Category Performance")
    st.bar_chart(
        category_df.set_index("category")["total_sales"]
    )

with col2:
    st.subheader("Regional Performance")
    st.bar_chart(
        regional_df.set_index("region")["total_sales"]
    )




# Top Customers + Products

customers_df = pd.read_sql(
    "SELECT * FROM top_customers;",
    engine
)

products_df = pd.read_sql(
    "SELECT * FROM top_products;",
    engine
)

col1, col2 = st.columns(2)

with col1:
    st.subheader("Top 10 Customers")
    st.dataframe(
        customers_df,
        width="stretch"
    )

with col2:
    st.subheader("Top 10 Products")
    st.dataframe(
        products_df,
        width="stretch"
    )