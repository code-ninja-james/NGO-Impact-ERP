codeunit 50200 "NGO Project Management"
{
    procedure RecalculateProjectBudget(ProjectNo: Code[20])
    var
        Project: Record "NGO Project";
        Expense: Record "NGO Expense";
        ActualAmount: Decimal;
    begin
        if not Project.Get(ProjectNo) then
            Error('Project %1 does not exist.', ProjectNo);

        Expense.SetRange("Project No.", ProjectNo);
        Expense.SetFilter(Status, '%1|%2', Expense.Status::Approved, Expense.Status::Posted);

        if Expense.FindSet() then
            repeat
                ActualAmount += Expense.Amount;
            until Expense.Next() = 0;

        Project."Actual Amount" := ActualAmount;
        Project."Remaining Budget" := Project."Budget Amount" - ActualAmount;
        Project.Modify();

        if Project."Remaining Budget" < 0 then
            Message('Warning: Project %1 is over budget by %2.', Project."Project No.", Abs(Project."Remaining Budget"));
    end;

    procedure PostExpenseToProject(var Expense: Record "NGO Expense")
    begin
        if Expense.Status <> Expense.Status::Approved then
            Error('Only approved expenses can be posted.');

        Expense.Status := Expense.Status::Posted;
        Expense.Modify();

        RecalculateProjectBudget(Expense."Project No.");
        Message('Expense %1 posted and project budget updated.', Expense."Expense No.");
    end;
}
