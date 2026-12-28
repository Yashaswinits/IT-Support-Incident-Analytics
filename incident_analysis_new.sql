
-- IT SUPPORT INCIDENT ANALYTICS
-- Database: it_support
-- Table: incidents

USE it_support;

-- 1. View all records
SELECT * FROM incidents;

-- 2. Total incidents
SELECT COUNT(*) AS total_incidents
FROM incidents;

-- 3. Resolved incidents
SELECT COUNT(*) AS resolved_incidents
FROM incidents
WHERE status = 'Resolved';

-- 4. Incident resolution rate
SELECT
ROUND(
    COUNT(CASE WHEN status = 'Resolved' THEN 1 END)
    * 100.0 / COUNT(*), 2
) AS resolution_rate
FROM incidents;

-- 5. Incidents by status
SELECT status, COUNT(*) AS incident_count
FROM incidents
GROUP BY status;

-- 6. Incidents by priority
SELECT priority, COUNT(*) AS incident_count
FROM incidents
GROUP BY priority
ORDER BY incident_count DESC;

-- 7. Incidents by issue category
SELECT issue_category, COUNT(*) AS incident_count
FROM incidents
GROUP BY issue_category
ORDER BY incident_count DESC;

-- 8. Average resolution time
SELECT ROUND(AVG(resolution_time_hours), 2)
AS avg_resolution_time
FROM incidents;

-- 9. Top 10 root causes
SELECT root_cause, COUNT(*) AS incident_count
FROM incidents
GROUP BY root_cause
ORDER BY incident_count DESC
LIMIT 10;

-- 10. Average resolution time by support team
SELECT support_team,
ROUND(AVG(resolution_time_hours), 2)
AS avg_resolution_time
FROM incidents
GROUP BY support_team
ORDER BY avg_resolution_time;

-- 11. High and critical priority incidents
SELECT *
FROM incidents
WHERE priority IN ('High', 'Critical');

-- 12. Priority versus customer impact
SELECT priority, customer_impact,
COUNT(*) AS incident_count
FROM incidents
GROUP BY priority, customer_impact
ORDER BY priority, customer_impact;

-- 13. Monthly incident trends
SELECT
DATE_FORMAT(incident_date, '%Y-%m') AS incident_month,
COUNT(*) AS total_incidents
FROM incidents
GROUP BY incident_month
ORDER BY incident_month;