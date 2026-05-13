# Demo Script

## 60-Second Walkthrough

I built an NGO-focused Business Central ERP extension that helps organizations track donor grants, project budgets, expenses, approvals, and reports.

The system starts with donor and grant setup. A grant can fund multiple projects, and each project tracks budget, actual spending, and remaining balance.

Expenses are captured against projects and submitted for approval. When an expense is approved and posted, the project budget is recalculated automatically.

I also added approval logs for audit tracking and custom reports such as Budget vs Actual, Donor Fund Report, and Expense Summary.

The project is API-first, exposing project and expense data through Business Central API pages for possible integration with React dashboards, mobile apps, or Power BI.
