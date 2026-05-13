report 50252 "NGO Expense Summary"
{
    Caption = 'NGO Expense Summary';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(Expense; "NGO Expense")
        {
            column(ExpenseNo; "Expense No.") { }
            column(ProjectNo; "Project No.") { }
            column(Description; Description) { }
            column(Amount; Amount) { }
            column(ExpenseDate; "Expense Date") { }
            column(Category; Category) { }
            column(PaymentMethod; "Payment Method") { }
            column(Status; Status) { }
            column(CreatedBy; "Created By") { }
            column(ApprovedBy; "Approved By") { }

            trigger OnPreDataItem()
            begin
                if FilterPostedOnly then
                    SetRange(Status, Status::Posted);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filters)
                {
                    field(FilterPostedOnly; FilterPostedOnly)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Expenses Only';
                    }
                }
            }
        }
    }

    var
        FilterPostedOnly: Boolean;
}
