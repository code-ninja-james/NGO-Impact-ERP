codeunit 50201 "NGO Approval Management"
{
    procedure SubmitProjectApproval(var Project: Record "NGO Project")
    begin
        if Project."Project No." = '' then
            Error('Project No. is required.');

        if Project."Budget Amount" <= 0 then
            Error('Budget amount must be greater than zero.');

        Project."Approval Status" := Project."Approval Status"::Pending;
        Project.Modify();

        InsertApprovalLog(0, Project."Project No.", 0, 'Project submitted for approval.');
        Message('Project %1 submitted for approval.', Project."Project No.");
    end;

    procedure ApproveProject(var Project: Record "NGO Project")
    begin
        if Project."Approval Status" <> Project."Approval Status"::Pending then
            Error('Only pending projects can be approved.');

        Project."Approval Status" := Project."Approval Status"::Approved;
        Project.Status := Project.Status::Active;
        Project.Modify();

        InsertApprovalLog(0, Project."Project No.", 1, 'Project approved.');
        Message('Project %1 approved.', Project."Project No.");
    end;

    procedure SubmitExpenseApproval(var Expense: Record "NGO Expense")
    begin
        if Expense.Amount <= 0 then
            Error('Expense amount must be greater than zero.');

        if Expense."Project No." = '' then
            Error('Project No. is required.');

        Expense.Status := Expense.Status::PendingApproval;
        Expense."Created By" := UserId;
        Expense.Modify();

        InsertApprovalLog(1, Expense."Expense No.", 0, 'Expense submitted for approval.');
        Message('Expense %1 submitted for approval.', Expense."Expense No.");
    end;

    procedure ApproveExpense(var Expense: Record "NGO Expense")
    begin
        if Expense.Status <> Expense.Status::PendingApproval then
            Error('Only pending expenses can be approved.');

        Expense.Status := Expense.Status::Approved;
        Expense."Approved By" := UserId;
        Expense.Modify();

        InsertApprovalLog(1, Expense."Expense No.", 1, 'Expense approved.');
        Message('Expense %1 approved.', Expense."Expense No.");
    end;

    local procedure InsertApprovalLog(DocumentTypeInteger: Integer; DocumentNo: Code[20]; ActionInteger: Integer; CommentText: Text[250])
    var
        ApprovalLog: Record "NGO Approval Log";
    begin
        ApprovalLog.Init();
        ApprovalLog."Document Type" := DocumentTypeInteger;
        ApprovalLog."Document No." := DocumentNo;
        ApprovalLog.Action := ActionInteger;
        ApprovalLog."Action By" := UserId;
        ApprovalLog."Action Date" := CurrentDateTime;
        ApprovalLog.Comment := CommentText;
        ApprovalLog.Insert();
    end;
}
