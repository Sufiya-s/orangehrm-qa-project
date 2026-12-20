# Requirement Traceability Matrix

| Req ID | Requirement | UI Test Cases | API Tests (Postman) | DB Checks (SQL) |
|---|---|---|---|---|
| REQ-01 | User can log in with valid credentials and is blocked with invalid ones | TC_LOGIN_01 to 04, 08 | API-01, API-02 | SQL-01 |
| REQ-02 | User can log out and the session ends | TC_LOGIN_06 | API-03 | None |
| REQ-03 | Admin can add an employee with mandatory fields | TC_PIM_01 to 05 | API-04, API-05 | SQL-02, SQL-03 |
| REQ-04 | Admin can search and view employees | TC_PIM_06, 07 | API-06 | SQL-02 |
| REQ-05 | Admin can edit employee details | TC_PIM_08 | API-07 | SQL-02 |
| REQ-06 | Admin can delete an employee (soft delete) | TC_PIM_09, 10 | API-08 | SQL-04 |
| REQ-07 | Admin can create, search, edit and delete system users | TC_ADMIN_01 to 08 | API-09, API-10 | SQL-05, SQL-06 |
| REQ-08 | Disabled users cannot log in | TC_ADMIN_06 | API-02 | SQL-06 |
| REQ-09 | Employee can apply for leave and balance rules are enforced | TC_LEAVE_01 to 04, 08, 09 | API-11 | SQL-07 |
| REQ-10 | Admin can approve, reject and cancel leave, and balance updates | TC_LEAVE_05 to 07 | API-12 | SQL-07, SQL-08 |
| REQ-11 | Dashboard and navigation work | TC_DASH_01 to 03 | None | None |

## Coverage Notes
- Every requirement has at least one UI test.
- REQ-11 is UI-only by design.
- Data integrity checks (duplicates, orphans, soft deletes) are listed in `sql/db_validation_queries.sql`.
