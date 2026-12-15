
----CREATING DIMENTATIONS--
---Dim_Geography---
CREATE VIEW vw_Dim_Geography AS
SELECT 
    DISTINCT
	  Country,
      Region,
      Site
FROM
    call_center_operations_wfo;

-----Dim_Date----
CREATE OR ALTER VIEW dbo.vw_Dim_Date AS
SELECT DISTINCT
    COALESCE(
        TRY_CONVERT(DATE, TRIM([Date]), 105),
        TRY_CONVERT(DATE, TRIM([Date]), 23),
        TRY_CONVERT(DATE, TRIM([Date]), 101)
    ) AS [Date],
    [Weekday],
    [Week_Number],
    [Month],
    [Year],
    DATEPART(QUARTER, COALESCE(
        TRY_CONVERT(DATE, TRIM([Date]), 105),
        TRY_CONVERT(DATE, TRIM([Date]), 23),
        TRY_CONVERT(DATE, TRIM([Date]), 101)
    )) AS [Quarter]
FROM [dbo].[call_center_operations_wfo];

---Dim_Queue---
ALTER VIEW vw_Dim_Queue AS
SELECT
    DISTINCT
  CONCAT([Queue_Name], '|', [Channel], '|', [Business_Unit], '|', [All_Units_Filter], '|', [ASU_Tier_Filter]) AS Queue_Key,
      Queue_Name,
      Channel,
      All_Units_Filter,
      Queue_Units_Filter,
      ASU_Tier_Filter,
      Business_Unit
FROM
    call_center_operations_wfo;


----Facts----
ALTER VIEW vw_Fact_WFO AS
SELECT
      CONVERT(DATE, [Date], 105) AS Date,
      Hour,
      Site,
  CONCAT([Queue_Name], '|', [Channel], '|', [Business_Unit], '|', [All_Units_Filter], '|', [ASU_Tier_Filter]) AS Queue_Key,
      planned_Volume,
      offered_Volume,
      handled_Volume,
      abandoned_Volume,
      backlog_Volume,
      aHT_Seconds,
      handle_Time_Total,
      Wait_Time_Avg,
      shrinkage_Percent,
      required_FTE,
      agent_Count,
      utilization_percent,
      Active_Agents,
      Service_Level_Percent,
      Occupancy_Percent
FROM    
     call_center_operations_wfo;