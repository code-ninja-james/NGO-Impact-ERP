table 50201 "NGO Grant"
{
    Caption = 'NGO Grant';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Grant No."; Code[20])
        {
            Caption = 'Grant No.';
        }

        field(2; "Donor No."; Code[20])
        {
            Caption = 'Donor No.';
            TableRelation = "NGO Donor"."Donor No.";
        }

        field(3; "Grant Name"; Text[100])
        {
            Caption = 'Grant Name';
        }

        field(4; "Grant Amount"; Decimal)
        {
            Caption = 'Grant Amount';
        }

        field(5; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }

        field(6; "End Date"; Date)
        {
            Caption = 'End Date';
        }

        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Draft,Active,Closed;
        }
    }

    keys
    {
        key(PK; "Grant No.")
        {
            Clustered = true;
        }

        key(Donor; "Donor No.") { }
    }
}
