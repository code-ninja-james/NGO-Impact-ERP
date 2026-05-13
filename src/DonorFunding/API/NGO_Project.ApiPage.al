page 50240 "NGO Project API"
{
    PageType = API;
    APIPublisher = 'cryotech';
    APIGroup = 'ngo';
    APIVersion = 'v1.0';
    EntityName = 'ngoProject';
    EntitySetName = 'ngoProjects';
    SourceTable = "NGO Project";
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(projectNo; Rec."Project No.") { }
                field(grantNo; Rec."Grant No.") { }
                field(projectName; Rec."Project Name") { }
                field(region; Rec.Region) { }
                field(budgetAmount; Rec."Budget Amount") { }
                field(actualAmount; Rec."Actual Amount") { }
                field(remainingBudget; Rec."Remaining Budget") { }
                field(status; Rec.Status) { }
                field(approvalStatus; Rec."Approval Status") { }
            }
        }
    }
}
