-- Attrition Rate

SELECT 
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Status = 'Exited' THEN 1 ELSE 0 END) AS exited_employees,
    ROUND(
        SUM(CASE WHEN Status = 'Exited' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS attrition_rate
FROM HR_Data;


-- Performance Distribution

SELECT 
    CASE 
        WHEN Performance_Rating >= 4 THEN 'High Performer'
        WHEN Performance_Rating = 3 THEN 'Average Performer'
        ELSE 'Low Performer'
    END AS performance_category,
    COUNT(*) AS employee_count
FROM HR_Data
GROUP BY performance_category;


-- Employee Ranking

SELECT 
    Employee_ID,
    Department,
    Performance_Rating,
    RANK() OVER (ORDER BY Performance_Rating DESC) AS rank_position
FROM HR_Data;


