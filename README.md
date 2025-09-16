# Northwind Business Intelligence Analysis

## 📊 Project Overview

This project analyzes the Northwind database to provide business intelligence insights across multiple dimensions including product pricing, logistics performance, employee productivity, and supply chain management. The analysis uses SQL queries to extract meaningful business metrics and provides actionable recommendations for operational improvements.

## 🎯 Business Objectives

- **Product Strategy**: Identify optimal pricing ranges and product performance patterns
- **Logistics Optimization**: Analyze shipping delays and identify improvement opportunities
- **Employee Performance**: Measure sales team effectiveness and identify training needs
- **Supply Chain Management**: Assess supplier performance and inventory levels by region
- **Financial Analysis**: Track sales trends and identify growth opportunities

## 📁 Project Structure

```
dsp_at1_25940471/
├── queries/                 # SQL query files
│   ├── Q1.sql              # Product pricing analysis ($20-$50 range)
│   ├── Q2.sql              # Logistics performance by country (1998)
│   ├── Q3.sql              # Employee demographics and management structure
│   ├── Q4.sql              # Monthly performance analysis (1997-1998)
│   ├── Q5.sql              # Product price increase analysis
│   ├── Q6.sql              # Category performance by price range
│   ├── Q7.sql              # Regional supplier stock analysis
│   ├── Q8.sql              # Product vs category price positioning
│   ├── Q9.sql              # Employee performance KPIs
│   └── Q10.sql             # Employee performance by category
├── csv/                    # Query output files
│   ├── Q1.csv              # Product pricing results
│   ├── Q2.csv              # Logistics performance results
│   ├── Q3.csv              # Employee demographics results
│   ├── Q4.csv              # Monthly performance results
│   ├── Q5.csv              # Price increase analysis results
│   ├── Q6.csv              # Category performance results
│   ├── Q7.csv              # Supplier stock analysis results
│   ├── Q8.csv              # Price positioning results
│   ├── Q9.csv              # Employee KPI results
│   └── Q10.csv             # Category-specific employee performance results
└── README.md               # This file
```

## 🔍 Analysis Questions

### 1. Product Pricing Strategy (Q1)
**Question**: Which products are priced between $20-$50 and are currently active?
**Business Value**: Identifies the mid-price range sweet spot for customer demand and market positioning.

### 2. Logistics Performance (Q2)
**Question**: Which countries had shipping delays ≥5 days with >10 orders in 1998?
**Business Value**: Highlights operational challenges that impact customer satisfaction and require immediate attention.

### 3. Employee Demographics (Q3)
**Question**: What was each employee's age when hired and who do they report to?
**Business Value**: Provides insights into hiring patterns and organizational structure for HR planning.

### 4. Monthly Performance Trends (Q4)
**Question**: Which months in 1997-1998 had >35 orders and what was their freight performance?
**Business Value**: Identifies seasonal patterns and high-performing periods for business planning.

### 5. Price Increase Analysis (Q5)
**Question**: Which products had price increases outside the 20%-30% range?
**Business Value**: Identifies aggressive pricing changes that may impact customer retention.

### 6. Category Performance by Price Range (Q6)
**Question**: How do different product categories perform across price ranges ($20, $20-$50, $50+)?
**Business Value**: Reveals which price segments drive revenue for each category.

### 7. Regional Supplier Analysis (Q7)
**Question**: What are the current stock levels by category and supplier region?
**Business Value**: Assesses supply chain risk and identifies regional dependencies.

### 8. Product Price Positioning (Q8)
**Question**: How do individual products compare to their category's average and median prices?
**Business Value**: Identifies pricing opportunities and market positioning insights.

### 9. Employee Performance KPIs (Q9)
**Question**: What are the comprehensive sales metrics for each employee?
**Business Value**: Enables performance management and identifies top performers for knowledge sharing.

### 10. Category-Specific Employee Performance (Q10)
**Question**: How does each employee perform across different product categories?
**Business Value**: Identifies employee specializations and category-specific training opportunities.

## 🛠️ Technical Implementation

### Database
- **Platform**: PostgreSQL
- **Dataset**: Northwind Database (1997-1998 business data)
- **Tables**: Products, Orders, Order_Details, Employees, Categories, Suppliers

### SQL Features Used
- **Window Functions**: For calculating averages and medians
- **Common Table Expressions (CTEs)**: For complex multi-step calculations
- **Aggregations**: SUM, AVG, COUNT, PERCENTILE_CONT
- **Joins**: INNER, LEFT, CROSS joins for data relationships
- **Date Functions**: For time-based analysis
- **CASE Statements**: For conditional logic and categorization

### Data Quality
- **Completeness**: High - most records contain complete information
- **Accuracy**: Good - business data appears consistent and logical
- **Timeliness**: Historical data from 1997-1998 period
- **Relevance**: High - directly addresses business questions and KPIs

## 📈 Key Findings

### 🎯 Strategic Opportunities
- **$20-$50 Price Range**: Strong performance with 28 active products showing high customer demand
- **Premium Products**: Unique items like Côte de Blaye show pricing headroom
- **April 1998 Success**: Exceptional performance (74 orders, $6,394 freight) - conditions should be replicated

### ⚠️ Critical Issues
- **Shipping Delays**: Sweden (13+ days), France (9+ days), Brazil (8+ days) require immediate attention
- **Supply Chain Risk**: Heavy dependence on European suppliers while Asia-Pacific shows concerning gaps
- **Price Increases**: 3 products show aggressive increases (up to 50%) that may impact customer retention

### 📊 Performance Insights
- **Employee Variation**: Significant performance differences across sales team
- **Category Specialization**: Clear patterns in employee strengths by product category
- **Seasonal Patterns**: Q1-Q2 1998 stronger than Q3-Q4 1997

## 🚀 Business Recommendations

### Immediate Actions (This Week)
1. **Contact shipping partners** in Sweden and France to address delays
2. **Review price increases** for Queso Cabrales and Singaporean Hokkien Fried Mee
3. **Contact Asia-Pacific suppliers** to improve stock levels, especially for Confections

### Short-term Actions (This Month)
1. **Employee training programs** based on top performer strategies
2. **Performance monitoring** setup for shipping delays and employee metrics
3. **Category analysis** to identify expansion opportunities

### Long-term Strategic Actions (Next Quarter)
1. **Supply chain diversification** beyond Europe
2. **Pricing strategy review** across all categories
3. **Success replication** strategies for April 1998 performance

## 📋 Usage Instructions

### Prerequisites
- PostgreSQL database
- Northwind database loaded
- Access to query execution environment

### Running the Analysis
1. **Load the database schema** using the provided SQL files
2. **Execute queries** in sequence (Q1.sql through Q10.sql)
3. **Review CSV outputs** for detailed results
4. **Implement recommendations** based on findings

### Query Execution
```sql
-- Example: Run individual query
\i Q1.sql

-- Example: Run all queries
\i Q1.sql
\i Q2.sql
-- ... continue for all queries
```

## 📊 Expected Outcomes

### For Product Team
- Clear understanding of pricing sweet spots
- Data-driven pricing strategy recommendations
- Product performance insights by category

### For Logistics Team
- Identified shipping delay hotspots
- Monthly performance benchmarks
- Regional logistics optimization opportunities

### For HR Team
- Employee performance metrics
- Training and development insights
- Organizational structure analysis

### For Sales Team
- Individual and team performance KPIs
- Category-specific performance data
- Sales optimization recommendations

### For Management
- Strategic business insights
- Risk assessment and mitigation strategies
- Growth opportunity identification

## 🔧 Technical Requirements

- **Database**: PostgreSQL 12+
- **SQL Engine**: Standard SQL with PostgreSQL extensions
- **Data Volume**: ~2,000+ records across multiple tables
- **Processing Time**: <5 minutes for all queries combined

## 📈 Success Metrics

- **Shipping Delays**: Reduce average delay time by 50% within 3 months
- **Employee Performance**: Improve average sales performance by 20% within 6 months
- **Stock Levels**: Achieve 95% stock availability across all categories
- **Customer Satisfaction**: Maintain or improve customer retention rates

## 🤝 Contributing

This project is part of a Data Science Practice assignment. For questions or improvements:
1. Review the SQL queries for optimization opportunities
2. Suggest additional business metrics
3. Propose new visualization approaches
4. Identify additional data sources

## 📄 License

This project is for educational purposes as part of Data Science Practice coursework.

---

**Project Author**: SKSHRIKUL  
**Last Updated**: January 2025  
**Database**: Northwind (1997-1998)  
**Analysis Period**: Historical business data analysis
