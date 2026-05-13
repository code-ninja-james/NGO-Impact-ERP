page 50230 "NGO Dashboard"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    Caption = 'NGO Impact Dashboard';

    layout
    {
        area(Content)
        {
            group("KPI Summary")
            {
                field("Total Active Projects"; TotalActiveProjects)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Total Grant Funding"; TotalGrantFunding)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Total Approved Expenses"; TotalApprovedExpenses)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Pending Expense Approvals"; PendingExpenseApprovals)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Remaining Project Budget"; RemainingBudget)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

            group("Quick Links")
            {
                field("Open Donors"; OpenDonorsText)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Open Projects"; OpenProjectsText)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Open Expenses"; OpenExpensesText)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Refresh Dashboard")
            {
                ApplicationArea = All;
                Image = Refresh;
                trigger OnAction()
                begin
                    LoadKpis();
                    CurrPage.Update(false);
                end;
            }

            action("Open Projects")
            {
                ApplicationArea = All;
                Image = Project;
                trigger OnAction()
                begin
                    Page.Run(Page::"NGO Projects");
                end;
            }

            action("Open Expenses")
            {
                ApplicationArea = All;
                Image = Expenses;
                trigger OnAction()
                begin
                    Page.Run(Page::"NGO Expenses");
                end;
            }

            action("Open Approval Logs")
            {
                ApplicationArea = All;
                Image = Log;
                trigger OnAction()
                begin
                    Page.Run(Page::"NGO Approval Logs");
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        OpenDonorsText := 'Use search to open NGO Donors';
        OpenProjectsText := 'Use action to open NGO Projects';
        OpenExpensesText := 'Use action to open NGO Expenses';
        LoadKpis();
    end;

    local procedure LoadKpis()
    var
        Project: Record "NGO Project";
        Grant: Record "NGO Grant";
        Expense: Record "NGO Expense";
    begin
        Clear(TotalActiveProjects);
        Clear(TotalGrantFunding);
        Clear(TotalApprovedExpenses);
        Clear(PendingExpenseApprovals);
        Clear(RemainingBudget);

        Project.SetRange(Status, Project.Status::Active);
        TotalActiveProjects := Project.Count();

        if Grant.FindSet() then
            repeat
                TotalGrantFunding += Grant."Grant Amount";
            until Grant.Next() = 0;

        Expense.SetFilter(Status, '%1|%2', Expense.Status::Approved, Expense.Status::Posted);
        if Expense.FindSet() then
            repeat
                TotalApprovedExpenses += Expense.Amount;
            until Expense.Next() = 0;

        Expense.Reset();
        Expense.SetRange(Status, Expense.Status::PendingApproval);
        PendingExpenseApprovals := Expense.Count();

        Project.Reset();
        if Project.FindSet() then
            repeat
                RemainingBudget += Project."Remaining Budget";
            until Project.Next() = 0;
    end;

    var
        TotalActiveProjects: Integer;
        TotalGrantFunding: Decimal;
        TotalApprovedExpenses: Decimal;
        PendingExpenseApprovals: Integer;
        RemainingBudget: Decimal;
        OpenDonorsText: Text[80];
        OpenProjectsText: Text[80];
        OpenExpensesText: Text[80];
}
