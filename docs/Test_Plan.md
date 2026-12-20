# Test Plan: OrangeHRM 5.x

## 1. Introduction
This plan describes the approach, scope, environment and schedule for testing the Login, PIM, Admin and Leave modules of OrangeHRM.

## 2. Objectives
- Validate functional behaviour against requirements.
- Validate REST API responses (status code, body, headers).
- Validate database consistency after UI and API operations.
- Report defects with clear steps and evidence.

## 3. Scope
**In scope:** Login/Logout, PIM (add, edit, search, delete employee), Admin (add, edit, delete system user), Leave (apply, approve, reject, cancel).
**Out of scope:** Performance, load, security penetration, mobile, and third-party integrations.

## 4. Test Types
| Type | Description |
|---|---|
| Smoke | Quick check that login and main menus work |
| Functional | Each feature against its requirement |
| Negative | Invalid input, missing fields, unauthorised access |
| Integration | UI to API to DB data consistency |
| Regression | Re-test after defect fixes |
| Exploratory | Unscripted testing of PIM and Leave flows |

## 5. Test Techniques
Equivalence partitioning, boundary value analysis, decision tables (leave rules), error guessing.

## 6. Test Environment
| Item | Detail |
|---|---|
| Application | OrangeHRM 5.x |
| Browser | Chrome (latest), Firefox (latest) |
| API tool | Postman |
| Database | MySQL / MariaDB (local install) |
| OS | Windows 10/11 |

## 7. Entry Criteria
- Build deployed and accessible.
- Test data and user accounts available.
- Test cases reviewed.

## 8. Exit Criteria
- All planned test cases executed.
- No open Critical or High defects.
- Test summary report prepared.

## 9. Defect Management
Severity: Critical, High, Medium, Low. Lifecycle: New, Assigned, Open, Fixed, Retest, Closed or Reopened.

## 10. Deliverables
Test plan, test cases, Postman collection, SQL scripts, bug reports, traceability matrix, test summary.

## 11. Risks
| Risk | Mitigation |
|---|---|
| Public demo data resets regularly | Keep test data creation inside the test steps |
| No DB access on the demo site | Use a local install for SQL validation |
| Shared demo may be changed by other users | Use unique names, for example a timestamp suffix |
