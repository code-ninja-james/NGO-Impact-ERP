page 50204 "NGO Approval Logs"
{
    PageType = List;
    SourceTable = "NGO Approval Log";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'NGO Approval Logs';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; }
                field("Document Type"; Rec."Document Type") { ApplicationArea = All; }
                field("Document No."; Rec."Document No.") { ApplicationArea = All; }
                field(Action; Rec.Action) { ApplicationArea = All; }
                field("Action By"; Rec."Action By") { ApplicationArea = All; }
                field("Action Date"; Rec."Action Date") { ApplicationArea = All; }
                field(Comment; Rec.Comment) { ApplicationArea = All; }
            }
        }
    }
}
