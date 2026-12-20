# Bug Reports

These are sample defect reports in Jira style, tied to the failed test cases in `Test_Cases.md`. Replace the details with what you actually observe when you run the tests.

---

## BUG-001: Image over 1 MB is accepted as profile picture
| Field | Detail |
|---|---|
| Module | PIM |
| Severity | Low |
| Priority | Low |
| Environment | OrangeHRM 5.x demo, Chrome latest, Windows 11 |
| Linked test case | TC_PIM_11 |

**Steps to reproduce**
1. Log in as Admin.
2. Go to PIM > Add Employee.
3. Upload an image larger than 1 MB as the profile picture.
4. Save.

**Expected:** An error states the file exceeds the size limit.
**Actual:** The file is accepted without an error.
**Attachment:** screenshot

---

## BUG-002: Disabled user can still log in
| Field | Detail |
|---|---|
| Module | Admin |
| Severity | High |
| Priority | High |
| Environment | OrangeHRM 5.x, Chrome latest |
| Linked test case | TC_ADMIN_06 |

**Steps to reproduce**
1. Create an ESS user.
2. Edit the user and set Status to Disabled.
3. Log out and log in with that user's credentials.

**Expected:** Login is blocked with an "Account disabled" message.
**Actual:** Login succeeds.
**DB evidence:** `ohrm_user.status = 0` for the user (see SQL-06).

---

## BUG-003: Overlapping leave request is accepted without a warning
| Field | Detail |
|---|---|
| Module | Leave |
| Severity | Medium |
| Priority | Medium |
| Environment | OrangeHRM 5.x, Chrome latest |
| Linked test case | TC_LEAVE_04 |

**Steps to reproduce**
1. Apply for leave on 10 to 12 of a month.
2. Apply again for 11 to 13 of the same month.

**Expected:** An overlap warning is shown.
**Actual:** The second request is accepted.

---

## BUG-004: API returns 200 with an error body for missing mandatory field
| Field | Detail |
|---|---|
| Module | PIM API |
| Severity | Medium |
| Priority | Medium |
| Environment | Postman, OrangeHRM 5.x |
| Linked test | API-05 |

**Steps to reproduce**
1. Send `POST /api/v2/pim/employees` with `lastName` missing.

**Expected:** HTTP 422 (or 400) with a validation message.
**Actual:** HTTP 200 with an error message in the body.

---

## Defect Report Template
```
ID:
Title:
Module:
Severity / Priority:
Environment:
Linked test case:
Steps to reproduce:
Expected result:
Actual result:
Attachments:
Status:
```
