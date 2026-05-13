# Architecture Notes

## Business Problem

NGOs need strong accountability around donor funds, project spending, expense approvals, and reporting. Manual spreadsheets can cause weak visibility, delayed approvals, and poor donor reporting.

## Solution

This extension centralizes:

- donor data
- grants
- project budgets
- expenses
- approvals
- audit logs
- reports

## Relational Data Model

```text
NGO Donor
   ↓
NGO Grant
   ↓
NGO Project
   ↓
NGO Expense

NGO Approval Log links to Project / Expense documents
```

## Senior Design Choices

- Tables are separated by business domain.
- Workflow logic is placed in codeunits, not directly in pages.
- Reports are separated in the Reports folder.
- API pages expose project and expense data for future React or Power BI integration.
- Approval logs provide traceability and audit readiness.
