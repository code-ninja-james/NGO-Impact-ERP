table 50203 "NGO Expense"
{
    Caption = 'NGO Expense';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Expense No."; Code[20])
        {
            Caption = 'Expense No.';
        }

        field(2; "Project No."; Code[20])
        {
            Caption = 'Project No.';
            TableRelation = "NGO Project"."Project No.";
        }

        field(3; Description; Text[150])
        {
            Caption = 'Description';
        }

        field(4; Amount; Decimal)
        {
            Caption = 'Amount';
        }

        field(5; "Expense Date"; Date)
        {
            Caption = 'Expense Date';
        }

        field(6; Category; Option)
        {
            Caption = 'Category';
            OptionMembers = FieldWork,Transport,Training,Supplies,Admin,Other;
        }

        field(7; "Payment Method"; Option)
        {
            Caption = 'Payment Method';
            OptionMembers = Mpesa,Bank,Cash;
        }

        field(8; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Draft,PendingApproval,Approved,Rejected,Posted;
        }

        field(9; "Created By"; Code[50])
        {
            Caption = 'Created By';
        }

        field(10; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
        }
    }

    keys
    {
        key(PK; "Expense No.")
        {
            Clustered = true;
        }

        key(Project; "Project No.") { }
    }
}
