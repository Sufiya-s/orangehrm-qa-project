# OrangeHRM QA Project: Manual, API (Postman) and Database (SQL) Testing

Manual functional testing, REST API testing with Postman, and backend data validation with SQL for **OrangeHRM 5.x**, an open-source HRM application.

## Objective
Verify that core HR workflows (Login, PIM, Admin, Leave) work correctly through the **UI**, the **API** and the **database**, and that data stays consistent across all three layers.

## Tools and Technologies
| Area | Tool |
|---|---|
| Application under test | OrangeHRM 5.x (demo site or local install) |
| Manual testing | Test cases in Markdown/Excel, exploratory testing |
| API testing | Postman (collections, environments, tests, Newman) |
| Database testing | MySQL / MariaDB, MySQL Workbench |
| Defect tracking | Bug report templates (Jira-style) |
| Version control | Git, GitHub |

## Scope
| Module | UI | API | DB |
|---|---|---|---|
| Login / Logout | Yes | Yes | Yes |
| PIM (Employee management) | Yes | Yes | Yes |
| Admin (User management) | Yes | Yes | Yes |
| Leave (Apply / Approve / Cancel) | Yes | Yes | Yes |
| Dashboard | Yes | No | No |

Out of scope: performance, security penetration, and mobile testing.

## Repository Structure
```
orangehrm-qa-project/
├── README.md
├── docs/
│   ├── Test_Plan.md
│   ├── Test_Cases.md
│   ├── Requirement_Traceability_Matrix.md
│   └── Bug_Reports.md
├── postman/
│   └── OrangeHRM_API.postman_collection.json
└── sql/
    └── db_validation_queries.sql
```

## Setup
1. **Application:** use the public demo at https://opensource-demo.orangehrmlive.com (Admin / admin123), or run OrangeHRM locally (Docker or XAMPP) if you need database access. The public demo does not expose its database.
2. **Postman:** import `postman/OrangeHRM_API.postman_collection.json`, then set the collection variables `baseUrl`, `username` and `password`.
3. **SQL:** connect MySQL Workbench to your local OrangeHRM database and run `sql/db_validation_queries.sql`.

## Approach
1. Analysed requirements and wrote the test plan.
2. Designed test cases using equivalence partitioning, boundary value analysis and error guessing.
3. Executed UI test cases manually and logged defects.
4. Tested the REST endpoints in Postman: status codes, response schema, negative and auth cases.
5. Cross-checked UI and API results against the database with SQL (data integrity, soft deletes, duplicates).
6. Mapped requirements to test cases in the traceability matrix.

## Summary of Results
| Metric | Count |
|---|---|
| Total test cases | 40 |
| Passed | 36 |
| Failed | 4 |
| Defects logged | 4 |

(Replace these numbers with your actual execution results.)

## Key Learnings
- UI actions often create rows in more than one table, so checking only the screen misses data issues.
- OrangeHRM uses soft deletes (`deleted_at` / `deleted` flags), so a record can disappear from the UI while still existing in the database.
- Negative API tests (missing fields, wrong types, no session) found more defects than happy-path tests.

## Author
Sufiya Shaik | sufiyashaik269@gmail.com | [LinkedIn](https://www.linkedin.com/in/sufiya-shaik-673290362)
