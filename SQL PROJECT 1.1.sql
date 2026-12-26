SELECT * FROM project_profit_analysis.startup;
select count(*) from startup;
select*from startup limit 5;
select count(*) as total_startups,sum(profit) as total_profit,avg(profit) as average_profit
from startup;
select state,count(*) as total_startups,avg(profit) as average_profit,sum(profit) as total_profit from startup group by state;
select avg(RD_Spend) as average_RD,avg(Administration) as average_administration,avg(Marketing_Spend) as average_marketing,avg(profit) as average_profit from startup;
select state,RD_Spend,Administration,Marketing_Spend,profit from startup order by profit desc limit 10;
select state, avg(RD_Spend) as average_RD,avg(Administration) as average_administration,avg(Marketing_Spend) as average_marketing,avg(profit) as average_profit from startup group by state order by Average_profit desc;
select RD_Spend,Profit,(Profit / RD_Spend) as Profit_per_RD from startup where RD_Spend > 0 order by RD_Spend desc;
select max(profit) as Highest_Profit,min(profit) as Lowest_Profit,max(profit) - min(profit) as Profit_Difference from startup;
SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN RD_Spend IS NULL THEN 1 ELSE 0 END) AS Missing_RD,
    SUM(CASE WHEN Administration IS NULL THEN 1 ELSE 0 END) AS Missing_Admin,
    SUM(CASE WHEN Marketing_Spend IS NULL THEN 1 ELSE 0 END) AS Missing_Marketing,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS Negative_Profit
FROM startup;
SELECT
    State,
    Profit,
    CASE
        WHEN Profit >= 150000 THEN 'High Profit'
        WHEN Profit >= 80000 THEN 'Medium Profit'
        ELSE 'Low Profit'
    END AS Profit_Category
FROM startup
ORDER BY Profit DESC;
SELECT
    State,
    RD_Spend,
    Administration,
    Marketing_Spend,
    Profit
FROM startup
WHERE Profit > (
    SELECT AVG(Profit)
    FROM startup
)
ORDER BY Profit DESC;
SELECT
    State,
    COUNT(*) AS Startup_Count,
    ROUND(AVG(Profit), 2) AS Average_Profit,
    ROUND(AVG(RD_Spend), 2) AS Average_RD,
    ROUND(AVG(Administration), 2) AS Average_Admin,
    ROUND(AVG(Marketing_Spend), 2) AS Average_Marketing
FROM startup
GROUP BY State
ORDER BY Average_Profit DESC;
SELECT
    RD_Spend,
    Administration,
    Marketing_Spend,
    State,
    Profit,
    COUNT(*) AS Duplicate_Count
FROM startup
GROUP BY
    RD_Spend,
    Administration,
    Marketing_Spend,
    State,
    Profit
HAVING COUNT(*) > 1;