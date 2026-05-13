table 50202 "NGO Project"
{
    Caption = 'NGO Project';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Project No."; Code[20])
        {
            Caption = 'Project No.';
        }

        field(2; "Grant No."; Code[20])
        {
            Caption = 'Grant No.';
            TableRelation = "NGO Grant"."Grant No.";
        }

        field(3; "Project Name"; Text[100])
        {
            Caption = 'Project Name';
        }

        field(4; "Region"; Text[80])
        {
            Caption = 'Region';
        }

        field(5; "Budget Amount"; Decimal)
        {
            Caption = 'Budget Amount';
        }

        field(6; "Actual Amount"; Decimal)
        {
            Caption = 'Actual Amount';
            Editable = false;
        }

        field(7; "Remaining Budget"; Decimal)
        {
            Caption = 'Remaining Budget';
            Editable = false;
        }

        field(8; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Planned,Active,OnHold,Closed;
        }

        field(9; "Approval Status"; Option)
        {
            Caption = 'Approval Status';
            OptionMembers = Open,Pending,Approved,Rejected;
        }

        field(10; "Start Date"; Date) { }
        field(11; "End Date"; Date) { }
    }

    keys
    {
        key(PK; "Project No.")
        {
            Clustered = true;
        }

        key(Grant; "Grant No.") { }
    }
}
