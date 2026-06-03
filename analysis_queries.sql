SELECT field3 AS Protocol, COUNT(*) as frequency 
FROM data_2 
GROUP BY field3 
ORDER BY frequency DESC;

SELECT field4 AS Source_IP, COUNT(*) AS Attack_Count 
FROM data_2 
GROUP BY field4 
HAVING Attack_Count > 100 
ORDER BY Attack_Count DESC;

SELECT field11 AS State, COUNT(*) AS State_Count 
FROM data_2 
GROUP BY field11 
ORDER BY State_Count DESC;

SELECT 
    field3 AS Protocol, 
    field11 AS State, 
    COUNT(*) AS total_events,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM data_2), 2) AS percentage
FROM data_2
GROUP BY field3, field11
ORDER BY total_events DESC;
