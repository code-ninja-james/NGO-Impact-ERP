page 50241 "NGO Expense API"
{
    PageType = API;
    APIPublisher = 'cryotech';
    APIGroup = 'ngo';
    APIVersion = 'v1.0';
    EntityName = 'ngoExpense';
    EntitySetName = 'ngoExpenses';
    SourceTable = "NGO Expense";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(expenseNo; Rec."Expense No.") { }
                field(projectNo; Rec."Project No.") { }
                field(description; Rec.Description) { }
                field(amount; Rec.Amount) { }
                field(expenseDate; Rec."Expense Date") { }
                field(category; Rec.Category) { }
                field(paymentMethod; Rec."Payment Method") { }
                field(status; Rec.Status) { }
                field(createdBy; Rec."Created By") { }
                field(approvedBy; Rec."Approved By") { }
            }
        }
    }
}
