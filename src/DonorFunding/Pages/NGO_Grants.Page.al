page 50201 "NGO Grants"
{
    PageType = List;
    SourceTable = "NGO Grant";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'NGO Grants';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Grant No."; Rec."Grant No.") { ApplicationArea = All; }
                field("Donor No."; Rec."Donor No.") { ApplicationArea = All; }
                field("Grant Name"; Rec."Grant Name") { ApplicationArea = All; }
                field("Grant Amount"; Rec."Grant Amount") { ApplicationArea = All; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
            }
        }
    }
}
