-- DB
use Incident_Management

-- KPI Queries

-- KPI 1. Total Tickets
select count(*) as Total_Tickets from [dbo].[Incident_Management_Dataset_10000]

-- KPI 2. Open Tickets
select count(*) as Open_Tickets from [dbo].[Incident_Management_Dataset_10000] where Current_Status='Open'

-- KPI 3. Closed Tickets
select count(*) as Closed_Tickets from [dbo].[Incident_Management_Dataset_10000] where Current_Status='Closed'

-- KPI 4. Escalated Tickets
select count(*) as Escalated_Tickets from [dbo].[Incident_Management_Dataset_10000] where Escalated=1

-- KPI 5. SLA Compliance %
select cast(round(count(case when SLA_Status='Met' then 1 end)*100.0/
count(case when SLA_Status in ('Met','Breached') then 1 end),2) as DECIMAL(5,2))
as SLA_Compliance_pct from [dbo].[Incident_Management_Dataset_10000]

-- KPI 6. Documentation Compliance
select CAST(round(count(case when Documentation_Compliance= 'Compliant' then 1 end)*100.0/
count(*)
,2) AS DECIMAL(5,2))
as Documentation_Compliance_pct
from dbo.Incident_Management_Dataset_10000

--CHART REQUIREMENTS

-- Chart 7. Ticket Trend by Month
SELECT DATENAME(Month,Create_Date) as Month_name,
MONTH(Create_Date) as Month_num,
count(*) as Total_Tickets
from dbo.Incident_Management_Dataset_10000
group by DATENAME(Month,Create_Date), MONTH(Create_Date)
order by MONTH(Create_Date);

-- Chart 8. Open vs Closed by Month
SELECT DATENAME(MONTH,Create_Date) as Month_name,
MONTH(Create_Date) as Month_num,
Current_Status, count(*) as Total_Tickets
from dbo.Incident_Management_Dataset_10000
group by DATENAME(MONTH,Create_Date), MONTH(Create_Date), Current_Status
order by MONTH(Create_Date)

-- Chart 9. Tickets by Priority
select Priority, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Priority
order by 
case 
when Priority='High' then 1
when Priority='Medium' then 2
when Priority='Low' then 3
END

-- Chart 10. Tickets by Workstream
select Workstream, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Workstream
order by count(*) desc

-- Chart 11. Tickets by Product
select Product, COUNT(*) AS Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Product
order by count(*) desc;

-- Chart 12. Tickets by Team
select Team, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Team
order by count(*) desc;

-- Chart 13. RCA Distribution
select Initial_RCA, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Initial_RCA
order by count(*) desc;

-- Chart 14. Symptom Distribution
select Symptom, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Symptom
order by count(*) desc;

-- Chart 15. Error Task Distribution
select Error_Task, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Error_Task
order by count(*) desc;

-- Chart 16. Escalation by Priority
select Priority, Escalated, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Priority, Escalated
order by 
case 
when Priority='High' then 1
when Priority='Medium' then 2
when Priority='Low' then 3
END

-- Chart 17. Ticket Status Distribution
select Ticket_Status, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Ticket_Status
order by count(*) desc;

-- Chart 18. Region-wise Tickets
select Region, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Region
order by count(*) desc;

-- Chart 19. Ticket Source
select Ticket_Source, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Ticket_Source;

-- Chart 20. Top 10 Engineers by Assigned Tickets
select TOP 10 Assigned_To, count(*) as Total_Tickets from dbo.Incident_Management_Dataset_10000
group by Assigned_To
order by count(*) desc
