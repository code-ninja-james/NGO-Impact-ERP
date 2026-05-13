page 50203 "NGO Expenses"
{
    PageType = List;
    SourceTable = "NGO Expense";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'NGO Expenses';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Expense No."; Rec."Expense No.") { ApplicationArea = All; }
                field("Project No."; Rec."Project No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Amount; Rec.Amount) { ApplicationArea = All; }
                field("Expense Date"; Rec."Expense Date") { ApplicationArea = All; }
                field(Category; Rec.Category) { ApplicationArea = All; }
                field("Payment Method"; Rec."Payment Method") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field("Created By"; Rec."Created By") { ApplicationArea = All; }
                field("Approved By"; Rec."Approved By") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Submit Expense")
            {
                ApplicationArea = All;
                Image = SendApprovalRequest;
                trigger OnAction()
                var
                    ApprovalMgmt: Codeunit "NGO Approval Management";
                begin
                    ApprovalMgmt.SubmitExpenseApproval(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Approve Expense")
            {
                ApplicationArea = All;
                Image = Approve;
                trigger OnAction()
                var
                    ApprovalMgmt: Codeunit "NGO Approval Management";
                begin
                    ApprovalMgmt.ApproveExpense(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Post Expense")
            {
                ApplicationArea = All;
                Image = Post;
                trigger OnAction()
                var
                    ProjectMgmt: Codeunit "NGO Project Management";
                begin
                    ProjectMgmt.PostExpenseToProject(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
