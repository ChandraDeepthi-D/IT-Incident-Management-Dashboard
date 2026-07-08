# IT Incident Management Dashboard

An end-to-end Business Intelligence project developed using **SQL Server** and **Microsoft Power BI** to monitor IT incident performance, SLA compliance, documentation quality, and operational trends through interactive dashboards.

---

## Project Overview

This project demonstrates the complete development of an **IT Incident Management Dashboard** using SQL Server and Microsoft Power BI.

The project includes:
- Data preparation in SQL Server
- SQL validation queries
- Data modeling
- DAX calculations
- Interactive dashboard design
- KPI development
- Page navigation
- Bookmark-based Clear Filters
- Business documentation

The dashboard enables stakeholders to monitor incident operations, analyze service performance, and identify operational improvement opportunities.

---

## Business Problem

IT support teams process thousands of incident tickets every month. Monitoring operational performance using raw data is time-consuming and inefficient.

Without centralized reporting it becomes difficult to:

- Monitor ticket volume
- Track SLA compliance
- Analyze incident trends
- Identify frequently impacted products
- Measure documentation quality
- Monitor escalations
- Understand workload distribution across teams

This dashboard provides a centralized reporting solution that transforms operational data into actionable business insights.

---

## Project Objectives

- Provide a centralized view of IT incident performance.
- Monitor key operational KPIs.
- Analyze monthly ticket trends.
- Track SLA compliance.
- Monitor documentation compliance.
- Identify products generating the highest number of incidents.
- Analyze Root Cause Analysis (RCA) trends.
- Monitor escalation patterns.
- Support operational reporting through interactive visualizations.

---

## Technologies Used

- SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Power BI Desktop
- DAX
- SQL
- Data Modeling

---

## Data Source

- **Original Dataset:** CSV
- **Imported Into:** SQL Server
- **Data Preparation:** SQL Queries
- **Reporting Source:** SQL Server
- **Reporting Tool:** Microsoft Power BI
- **Dataset Size:** 10,000 Incident Records

### Data Flow

```text
CSV Dataset
      │
      ▼
SQL Server
(Database Creation & Data Import)
      │
      ▼
SQL Validation & Data Preparation
      │
      ▼
Power BI
(Data Modeling & DAX)
      │
      ▼
Interactive Dashboard
```

---

## Dashboard Features

- KPI Cards
- Ticket Trend Analysis
- Open vs Closed Analysis
- SLA Compliance Monitoring
- Documentation Compliance Monitoring
- Priority Analysis
- Workstream Analysis
- Product Analysis
- Initial RCA Analysis
- Team Performance Analysis
- Escalation Analysis
- Interactive Filters
- Bookmark-based Clear Filters
- Page Navigation
- Cross Filtering

---

## Dashboard Pages

### Executive Summary

Provides a high-level overview of IT Incident Management performance.

**KPIs**
- Total Tickets
- Open Tickets
- Closed Tickets
- SLA Compliance %
- Documentation Compliance %
- Escalated Tickets

**Visuals**
- Ticket Trend by Month
- Open vs Closed by Month
- Tickets by Priority
- Tickets by Workstream
- SLA Status
- Documentation Compliance

### Operational Insights

Provides detailed operational analysis.

**Visuals**
- Top Products by Tickets
- Initial RCA Analysis
- Top Error Tasks
- Tickets by Team
- Escalations by Priority
- Ticket Status Distribution

---

## DAX Measures

The dashboard includes custom DAX measures for:
- Total Tickets
- Open Tickets
- Closed Tickets
- Escalated Tickets
- SLA Compliance %
- Documentation Compliance %

Detailed formulas are available in `Documentation/02_DAX_Measures.docx`.

---

## Project Structure

```text
IT_Incident_Management_Dashboard
├── Dashboard
│   └── IT_Incident_Management_Dashboard.pbix
├── SQL
│   └── Incident_Management.sql
├── Images
│   ├── Executive_Summary.png
│   └── Operational_Insights.png
├── Documentation
│   ├── 01_Data_Dictionary.xlsx
│   ├── 02_DAX_Measures.docx
│   └── 03_Dashboard_Requirements.docx
└── README.md
```

---

## Dashboard Screenshots

After uploading your screenshots to the Images folder, replace these placeholders:

```markdown
![Executive Summary](Images/Executive_Summary.png)

![Operational Insights](Images/Operational_Insights.png)
```

---

## Key Insights

- Monitor overall incident volume.
- Track SLA compliance.
- Identify products generating the highest number of incidents.
- Analyze Root Cause Analysis trends.
- Monitor documentation quality.
- Review escalation patterns.
- Analyze workload across support teams.

---

## Skills Demonstrated

- SQL Server
- SQL Querying & Data Validation
- Power BI Dashboard Development
- Data Modeling
- DAX
- KPI Design
- Dashboard Design
- Interactive Data Visualization
- Bookmark Navigation
- Interactive Slicers
- Business Reporting

---

## Future Enhancements

- Row-Level Security (RLS)
- Incremental Refresh
- Power BI Service Deployment
- Drill-through Reports
- Scheduled Data Refresh
- Real-time Incident Monitoring

---

## Contact

**Prepared By:** Chandra Deepthi D

If you found this project helpful or would like to discuss it, feel free to connect with me on LinkedIn "chandra-deepthi-doruvupalagiri-03358b1b2"