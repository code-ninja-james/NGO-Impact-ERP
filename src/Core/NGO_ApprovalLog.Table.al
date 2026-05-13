table 50204 "NGO Approval Log"
{
    Caption = 'NGO Approval Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }

        field(2; "Document Type"; Option)
        {
            OptionMembers = Project,Expense,Grant;
        }

        field(3; "Document No."; Code[20]) { }

        field(4; Action; Option)
        {
            OptionMembers = Submitted,Approved,Rejected;
        }

        field(5; "Action By"; Code[50]) { }

        field(6; "Action Date"; DateTime) { }

        field(7; Comment; Text[250]) { }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Document; "Document Type", "Document No.") { }
    }
}
