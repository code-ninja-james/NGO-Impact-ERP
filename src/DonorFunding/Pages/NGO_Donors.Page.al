page 50200 "NGO Donors"
{
    PageType = List;
    SourceTable = "NGO Donor";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'NGO Donors';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Donor No."; Rec."Donor No.") { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field("Contact Email"; Rec."Contact Email") { ApplicationArea = All; }
                field(Country; Rec.Country) { ApplicationArea = All; }
                field("Phone No."; Rec."Phone No.") { ApplicationArea = All; }
                field(Active; Rec.Active) { ApplicationArea = All; }
            }
        }
    }
}
