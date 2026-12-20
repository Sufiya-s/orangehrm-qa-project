-- =====================================================================
-- OrangeHRM 5.x database validation queries (MySQL / MariaDB)
-- Run against a LOCAL install. The public demo does not expose its DB.
-- Table and column names follow OrangeHRM 5.x. Run SHOW COLUMNS FROM <table>
-- first to confirm them for your version.
-- =====================================================================

-- SQL-01: Login data. Confirm the user exists and is active
SELECT u.id, u.user_name, u.status, u.deleted, r.name AS role
FROM ohrm_user u
JOIN ohrm_user_role r ON r.id = u.user_role_id
WHERE u.user_name = 'Admin';

-- SQL-02: Employee created from UI/API is stored correctly
SELECT emp_number, employee_id, emp_firstname, emp_middle_name, emp_lastname, purged_at
FROM hs_hr_employee
WHERE emp_lastname LIKE 'User%'
ORDER BY emp_number DESC
LIMIT 10;

-- SQL-03: Duplicate employee IDs (expected: no rows)
SELECT employee_id, COUNT(*) AS cnt
FROM hs_hr_employee
WHERE employee_id IS NOT NULL
GROUP BY employee_id
HAVING COUNT(*) > 1;

-- SQL-04: Soft delete check. Deleted from UI but still present in DB?
-- Replace 123 with the empNumber used in the test.
SELECT emp_number, emp_firstname, emp_lastname, purged_at
FROM hs_hr_employee
WHERE emp_number = 123;

-- SQL-05: Duplicate usernames (expected: no rows)
SELECT user_name, COUNT(*) AS cnt
FROM ohrm_user
WHERE deleted = 0
GROUP BY user_name
HAVING COUNT(*) > 1;

-- SQL-06: Users and their status (check the disabled-user defect)
SELECT u.id, u.user_name, u.status, u.deleted, e.emp_firstname, e.emp_lastname
FROM ohrm_user u
LEFT JOIN hs_hr_employee e ON e.emp_number = u.emp_number
ORDER BY u.id DESC
LIMIT 20;

-- SQL-06b: Orphan users, where the linked employee does not exist (expected: no rows)
SELECT u.id, u.user_name, u.emp_number
FROM ohrm_user u
LEFT JOIN hs_hr_employee e ON e.emp_number = u.emp_number
WHERE u.emp_number IS NOT NULL AND e.emp_number IS NULL;

-- SQL-07: Leave requests with their daily leave rows
-- ohrm_leave.status: 1 = Pending, 2 = Scheduled, 3 = Taken, 0 = Rejected, -1 = Cancelled
SELECT lr.id AS request_id, lr.emp_number, lr.date_applied,
       l.date AS leave_date, l.length_days, l.status
FROM ohrm_leave_request lr
JOIN ohrm_leave l ON l.leave_request_id = lr.id
ORDER BY lr.id DESC
LIMIT 20;

-- SQL-08: Leave balance after approval or cancellation
SELECT e.emp_number, e.no_of_days AS entitled, e.days_used,
       (e.no_of_days - e.days_used) AS balance
FROM ohrm_leave_entitlement e
WHERE e.deleted = 0
ORDER BY e.id DESC
LIMIT 20;

-- SQL-09: Overlapping leave for the same employee (expected: no rows)
SELECT a.emp_number, a.date, a.id AS leave_a, b.id AS leave_b
FROM ohrm_leave a
JOIN ohrm_leave b
  ON a.emp_number = b.emp_number AND a.date = b.date AND a.id < b.id
WHERE a.status IN (1, 2, 3) AND b.status IN (1, 2, 3);

-- SQL-10: Record counts per module (quick sanity check)
SELECT 'employees' AS tbl, COUNT(*) AS cnt FROM hs_hr_employee
UNION ALL SELECT 'users', COUNT(*) FROM ohrm_user
UNION ALL SELECT 'leave_requests', COUNT(*) FROM ohrm_leave_request;
