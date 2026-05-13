permissionset 50200 "NGO IMPACT SUPER"
{
    Caption = 'NGO Impact ERP Super';
    Assignable = true;

    Permissions =
        tabledata "NGO Donor" = RIMD,
        tabledata "NGO Grant" = RIMD,
        tabledata "NGO Project" = RIMD,
        tabledata "NGO Expense" = RIMD,
        tabledata "NGO Approval Log" = RIMD,
        table "NGO Donor" = X,
        table "NGO Grant" = X,
        table "NGO Project" = X,
        table "NGO Expense" = X,
        table "NGO Approval Log" = X,
        page "NGO Dashboard" = X,
        page "NGO Donors" = X,
        page "NGO Grants" = X,
        page "NGO Projects" = X,
        page "NGO Expenses" = X,
        page "NGO Approval Logs" = X,
        page "NGO Project API" = X,
        page "NGO Expense API" = X,
        codeunit "NGO Approval Management" = X,
        codeunit "NGO Project Management" = X,
        report "NGO Budget vs Actual" = X,
        report "NGO Donor Fund Report" = X,
        report "NGO Expense Summary" = X;
}
