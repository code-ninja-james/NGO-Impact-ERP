report 50250 "NGO Budget vs Actual"
{
    Caption = 'NGO Budget vs Actual';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(Project; "NGO Project")
        {
            column(ProjectNo; "Project No.") { }
            column(ProjectName; "Project Name") { }
            column(GrantNo; "Grant No.") { }
            column(Region; Region) { }
            column(BudgetAmount; "Budget Amount") { }
            column(ActualAmount; "Actual Amount") { }
            column(RemainingBudget; "Remaining Budget") { }
            column(Status; Status) { }
            column(ApprovalStatus; "Approval Status") { }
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
                    field(ShowApprovedOnly; ShowApprovedOnly)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Approved Projects Only';
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if ShowApprovedOnly then
            Project.SetRange("Approval Status", Project."Approval Status"::Approved);
    end;

    var
        ShowApprovedOnly: Boolean;
}
