# NGO Impact ERP – Business Central AL Project

## Overview

**NGO Impact ERP** is a Business Central extension designed for NGO finance and project operations. It demonstrates donor funding, grant management, project budgeting, expense approvals, audit logs, API-first integration, and custom reporting.

This project is designed for a job-application portfolio to demonstrate ERP thinking, relational data design, AL development, reporting, API pages, and workflow automation.

## Modules

### 1. Donor Funding
- Donor master data
- Grant tracking
- Funding periods
- Grant status

### 2. Project Management
- Project budgets
- Actual expenses
- Remaining budget
- Regional project tracking
- Approval status

### 3. Expense Management
- Expense capture
- Category tracking
- Payment method tracking
- Approval workflow
- Posting to project budgets

### 4. Approval Workflow
- Submit project for approval
- Approve project
- Submit expenses
- Approve expenses
- Audit trail through approval logs

### 5. API Layer
Custom API pages expose:
- NGO Projects
- NGO Expenses

Example endpoint pattern:

```text
http://bc-prod-dev:7048/BC/api/cryotech/ngo/v1.0/companies({companyId})/ngoProjects
```

### 6. Reports
Included report objects:
- NGO Budget vs Actual
- NGO Donor Fund Report
- NGO Expense Summary

## Pages to Search in Business Central

After publishing with F5, search for:

```text
NGO Impact Dashboard
NGO Donors
NGO Grants
NGO Projects
NGO Expenses
NGO Approval Logs
NGO Budget vs Actual
NGO Donor Fund Report
NGO Expense Summary
```

## Suggested Demo Flow

1. Open **NGO Donors** and create a donor.
2. Open **NGO Grants** and create a donor grant.
3. Open **NGO Projects** and create a project linked to the grant.
4. Submit project for approval.
5. Approve the project.
6. Create an expense under **NGO Expenses**.
7. Submit expense for approval.
8. Approve and post the expense.
9. Open **NGO Impact Dashboard** and refresh KPIs.
10. Run **NGO Budget vs Actual** report.

## Architecture

```text
Business Central AL
    ↓
Custom Tables
    ↓
Workflow Codeunits
    ↓
API Pages
    ↓
Reports / Dashboard
```

## Professional Positioning

This project demonstrates:

- ERP data modelling
- Relational database thinking
- Approval workflow logic
- Finance and project tracking
- API-first Business Central extension design
- Reporting and operational visibility

## Publisher

CryoTech Service Ltd
