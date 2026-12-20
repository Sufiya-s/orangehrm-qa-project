# Test Cases: OrangeHRM 5.x

Priority: H = High, M = Medium, L = Low. Status values are examples, so replace them with your real results.

## Login / Logout
| ID | Title | Preconditions | Steps | Expected Result | Priority | Status |
|---|---|---|---|---|---|---|
| TC_LOGIN_01 | Login with valid credentials | User exists | 1. Open login page 2. Enter Admin / admin123 3. Click Login | Dashboard opens | H | Pass |
| TC_LOGIN_02 | Login with invalid password | User exists | Enter Admin / wrong123, click Login | "Invalid credentials" shown | H | Pass |
| TC_LOGIN_03 | Login with invalid username | None | Enter wrongUser / admin123, click Login | "Invalid credentials" shown | H | Pass |
| TC_LOGIN_04 | Login with empty fields | None | Leave both fields empty, click Login | "Required" shown under both fields | M | Pass |
| TC_LOGIN_05 | Password field is masked | None | Type in password field | Characters are hidden | M | Pass |
| TC_LOGIN_06 | Logout | Logged in | Click profile menu, then Logout | Login page opens, back button does not restore session | H | Pass |
| TC_LOGIN_07 | Forgot password link | None | Click "Forgot your password?" | Reset page opens | L | Pass |
| TC_LOGIN_08 | Username with leading/trailing spaces | User exists | Enter " Admin " / admin123 | Record observed behaviour (trim or reject) | L | Pass |

## PIM (Employee Management)
| ID | Title | Preconditions | Steps | Expected Result | Priority | Status |
|---|---|---|---|---|---|---|
| TC_PIM_01 | Add employee with mandatory fields | Logged in as Admin | PIM > Add Employee, enter first and last name, Save | Employee saved, success message, Personal Details page opens | H | Pass |
| TC_PIM_02 | Add employee without first name | Logged in | Leave first name empty, Save | "Required" shown, not saved | H | Pass |
| TC_PIM_03 | Add employee with login details | Logged in | Enable Create Login Details, enter username, password, status | Employee and user both created | H | Pass |
| TC_PIM_04 | First name max length boundary | Logged in | Enter 30 characters, then 31 characters | 30 accepted, 31 rejected | M | Pass |
| TC_PIM_05 | Duplicate employee ID | Employee exists | Add employee using an existing ID | "Employee Id already exists" | M | Pass |
| TC_PIM_06 | Search employee by name | Employee exists | Enter name in Employee List search | Matching record listed | H | Pass |
| TC_PIM_07 | Search with no match | None | Search "zzzzzz" | "No Records Found" | M | Pass |
| TC_PIM_08 | Edit employee personal details | Employee exists | Change nationality, Save | Success message, value persists after refresh | H | Pass |
| TC_PIM_09 | Delete single employee | Employee exists | Select employee, Delete, confirm | Employee removed from list | H | Pass |
| TC_PIM_10 | Cancel delete | Employee exists | Select employee, Delete, Cancel | Employee remains | L | Pass |
| TC_PIM_11 | Upload profile picture over size limit | Logged in | Upload an image above 1 MB | Error message shown | L | Fail |

## Admin (User Management)
| ID | Title | Preconditions | Steps | Expected Result | Priority | Status |
|---|---|---|---|---|---|---|
| TC_ADMIN_01 | Add ESS user | Employee exists | Admin > Add, role ESS, pick employee, enter username/password | User created | H | Pass |
| TC_ADMIN_02 | Duplicate username | User exists | Add user with an existing username | "Already exists" | H | Pass |
| TC_ADMIN_03 | Password and confirm mismatch | Logged in | Enter different passwords | Error shown | M | Pass |
| TC_ADMIN_04 | Weak password rejected | Logged in | Enter "abc" | Strength rule message shown | M | Pass |
| TC_ADMIN_05 | Search user by role | Users exist | Filter by Admin role | Only Admin users listed | M | Pass |
| TC_ADMIN_06 | Disable user then login | User exists | Set status Disabled, try login | Login blocked | H | Fail |
| TC_ADMIN_07 | Delete user | User exists | Delete, confirm | User removed from list | H | Pass |
| TC_ADMIN_08 | Reset reasonable username length | Logged in | Enter 4 chars, then 5 chars | Minimum length rule enforced | M | Pass |

## Leave
| ID | Title | Preconditions | Steps | Expected Result | Priority | Status |
|---|---|---|---|---|---|---|
| TC_LEAVE_01 | Apply for leave | ESS user with balance | Leave > Apply, select type and dates, Apply | Status Pending Approval | H | Pass |
| TC_LEAVE_02 | Apply with To Date before From Date | Logged in | Enter reversed dates | Validation error | H | Pass |
| TC_LEAVE_03 | Apply exceeding balance | Logged in | Apply for more days than available | "Failed to submit, balance not sufficient" | H | Pass |
| TC_LEAVE_04 | Overlapping leave | Leave exists | Apply for dates overlapping existing leave | Overlap warning | M | Fail |
| TC_LEAVE_05 | Approve leave | Pending leave | Admin approves | Status Scheduled, balance reduced | H | Pass |
| TC_LEAVE_06 | Reject leave | Pending leave | Admin rejects | Status Rejected, balance unchanged | H | Pass |
| TC_LEAVE_07 | Cancel approved leave | Scheduled leave | Cancel | Status Cancelled, balance restored | H | Pass |
| TC_LEAVE_08 | Apply leave on weekend | Logged in | Select a Saturday | Weekend not counted | M | Pass |
| TC_LEAVE_09 | Half-day leave | Logged in | Choose Half Day | 0.5 day deducted | M | Pass |
| TC_LEAVE_10 | Leave list filter by status | Leaves exist | Filter by Pending | Only pending leaves shown | L | Pass |

## Dashboard
| ID | Title | Preconditions | Steps | Expected Result | Priority | Status |
|---|---|---|---|---|---|---|
| TC_DASH_01 | Dashboard widgets load | Logged in | Open Dashboard | All widgets render | M | Pass |
| TC_DASH_02 | Side menu navigation | Logged in | Click each main menu item | Correct page opens for each | M | Pass |
| TC_DASH_03 | Quick launch shortcuts | Logged in | Click Assign Leave, Leave List, etc. | Correct page opens | L | Pass |
