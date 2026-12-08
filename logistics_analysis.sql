/*
Project: South African Freight & Corridor Logistics Analysis
Description: SQL exploratory analysis of shipment delays, fuel efficiency, and border bottlenecks.
*/

-- 1. Overall On-Time Delivery (OTD) KPI
SELECT 
    COUNT(*) AS Total_Shipments,
    SUM(CASE WHEN Delivery_Status = 'On Time' THEN 1 ELSE 0 END) AS On_Time_Count,
    ROUND(SUM(CASE WHEN Delivery_Status = 'On Time' THEN 1.0 ELSE 0 END) / COUNT(*) * 100, 1) AS OTD_Percentage
FROM sa_freight_shipments;

-- 2. Corridor Performance: Average delay hours and fuel cost per km (ZAR)
SELECT 
    Corridor,
    COUNT(*) AS Total_Trips,
    ROUND(AVG(Actual_Hours - Planned_Hours), 2) AS Avg_Delay_Hours,
    ROUND(SUM(Fuel_Cost_ZAR) / SUM(Distance_Km), 2) AS Fuel_Cost_Per_Km_ZAR
FROM sa_freight_shipments
GROUP BY Corridor
ORDER BY Avg_Delay_Hours DESC;

-- 3. Root Cause Analysis: Top reasons for delayed shipments
SELECT 
    Delay_Reason,
    COUNT(*) AS Incident_Count,
    ROUND(AVG(Actual_Hours - Planned_Hours), 2) AS Avg_Hours_Lost
FROM sa_freight_shipments
WHERE Delivery_Status = 'Delayed'
GROUP BY Delay_Reason
ORDER BY Incident_Count DESC;
