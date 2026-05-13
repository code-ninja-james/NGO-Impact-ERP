page 50202 "NGO Projects"
{
    PageType = List;
    SourceTable = "NGO Project";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'NGO Projects';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Project No."; Rec."Project No.") { ApplicationArea = All; }
                field("Grant No."; Rec."Grant No.") { ApplicationArea = All; }
                field("Project Name"; Rec."Project Name") { ApplicationArea = All; }
                field(Region; Rec.Region) { ApplicationArea = All; }
                field("Budget Amount"; Rec."Budget Amount") { ApplicationArea = All; }
                field("Actual Amount"; Rec."Actual Amount") { ApplicationArea = All; }
                field("Remaining Budget"; Rec."Remaining Budget") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field("Approval Status"; Rec."Approval Status") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Recalculate Budget")
            {
                ApplicationArea = All;
                Image = Calculate;
                trigger OnAction()
                var
                    ProjectMgmt: Codeunit "NGO Project Management";
                begin
                    ProjectMgmt.RecalculateProjectBudget(Rec."Project No.");
                    CurrPage.Update(false);
                end;
            }

            action("Submit Approval")
            {
                ApplicationArea = All;
                Image = SendApprovalRequest;
                trigger OnAction()
                var
                    ApprovalMgmt: Codeunit "NGO Approval Management";
                begin
                    ApprovalMgmt.SubmitProjectApproval(Rec);
                    CurrPage.Update(false);
                end;
            }

            action("Approve Project")
            {
                ApplicationArea = All;
                Image = Approve;
                trigger OnAction()
                var
                    ApprovalMgmt: Codeunit "NGO Approval Management";
                begin
                    ApprovalMgmt.ApproveProject(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
