report 50251 "NGO Donor Fund Report"
{
    Caption = 'NGO Donor Fund Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(Grant; "NGO Grant")
        {
            column(GrantNo; "Grant No.") { }
            column(DonorNo; "Donor No.") { }
            column(GrantName; "Grant Name") { }
            column(GrantAmount; "Grant Amount") { }
            column(StartDate; "Start Date") { }
            column(EndDate; "End Date") { }
            column(Status; Status) { }
        }
    }
}
