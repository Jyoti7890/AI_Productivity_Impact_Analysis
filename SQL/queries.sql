CREATE DATABASE ai_productivity_db;
USE ai_productivity_db;
select * from ai_dataset;

-- 1. Who benefited MOST from AI across roles?
SELECT 
    role,
    ROUND(AVG(productivity_change_pct),2) AS avg_productivity,
    RANK() OVER (ORDER BY AVG(productivity_change_pct) DESC) AS productivity_rank
FROM ai_dataset
GROUP BY role;

-- 2. Which AI tool gives highest productivity at lowest cost?
SELECT 
    ai_tool_clean,
    ROUND(AVG(productivity_change_pct),2) AS avg_productivity,
    ROUND(AVG(ai_tool_cost_per_month),2) AS avg_cost,
    ROUND(AVG(cost_per_productivity_point),2) AS cost_efficiency
FROM ai_dataset
GROUP BY ai_tool_clean
ORDER BY cost_efficiency ASC;

-- 3.Quantify AI’s net impact on workload
WITH workload_change AS (
    SELECT 
        employee_id,
        tasks_completed_after - tasks_completed_before AS task_diff,
        work_hours_before - work_hours_after AS hours_saved
    FROM ai_dataset
)
SELECT 
    ROUND(AVG(task_diff),2) AS avg_task_increase,
    ROUND(AVG(hours_saved),2) AS avg_hours_saved
FROM workload_change;

-- 4.Who is productive BUT risky?
SELECT 
    team,
    COUNT(*) AS overdependent_count,
    ROUND(AVG(productivity_change_pct),2) AS avg_productivity
FROM ai_dataset
WHERE ai_over_dependence = 1
GROUP BY team
ORDER BY overdependent_count DESC;

-- 5.Does experience affect AI gains?
SELECT 
    experience_level,
    COUNT(*) AS employees,
    ROUND(AVG(productivity_change_pct),2) AS avg_productivity,
    CASE 
        WHEN AVG(productivity_change_pct) > 10 THEN 'High AI Benefit'
        WHEN AVG(productivity_change_pct) BETWEEN 5 AND 10 THEN 'Moderate AI Benefit'
        ELSE 'Low AI Benefit'
    END AS ai_impact_category
FROM ai_dataset
GROUP BY experience_level;

-- 6.Who should be retained / rewarded?
SELECT 
    employee_id,
    team,
    role,
    productivity_change_pct,
    time_saved_hours,
    ai_efficiency
FROM ai_dataset
ORDER BY productivity_change_pct DESC, ai_efficiency DESC
LIMIT 10;

-- 7.AI Usage Intensity vs Productivity (Correlation Insight)
SELECT 
    ai_usage_level,
    ROUND(AVG(productivity_change_pct),2) AS avg_productivity,
    ROUND(AVG(time_saved_hours),2) AS avg_time_saved
FROM ai_dataset
GROUP BY ai_usage_level
ORDER BY avg_productivity DESC;





