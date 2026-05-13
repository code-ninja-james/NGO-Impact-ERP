table 50200 "NGO Donor"
{
    Caption = 'NGO Donor';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Donor No."; Code[20])
        {
            Caption = 'Donor No.';
        }

        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }

        field(3; "Contact Email"; Text[100])
        {
            Caption = 'Contact Email';
        }

        field(4; "Country"; Text[50])
        {
            Caption = 'Country';
        }

        field(5; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
        }

        field(6; Active; Boolean)
        {
            Caption = 'Active';
        }
    }

    keys
    {
        key(PK; "Donor No.")
        {
            Clustered = true;
        }
    }
}
