page 5407552 "Job Queue Entries Changecompan"
{
    AutoSplitKey = false;
    Caption = 'Job Queue Entries';
    DataCaptionExpression = ThisCompany_G;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    MultipleNewLines = false;
    PageType = List;
    RefreshOnActivate = false;
    SaveValues = false;
    SourceTable = "Job Queue Entry";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            field("This Company"; ThisCompany_G)
            {
                AssistEdit = false;
                Caption = 'Company';
                DrillDown = false;
                Editable = false;
                Lookup = false;
                Style = StrongAccent;
                StyleExpr = TRUE;
            }
            repeater(Group)
            {
                field(ID; ID)
                {
                    Visible = false;
                }
                field("User ID"; "User ID")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(XML; XML)
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Last Ready State"; "Last Ready State")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Expiration Date/Time"; "Expiration Date/Time")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Earliest Start Date/Time"; "Earliest Start Date/Time")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Type to Run"; "Object Type to Run")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object ID to Run"; "Object ID to Run")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Caption to Run"; "Object Caption to Run")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Maximum No. of Attempts to Run"; "Maximum No. of Attempts to Run")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Status; Status)
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Record ID to Process"; "Record ID to Process")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Parameter String"; "Parameter String")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Recurring Job"; "Recurring Job")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("No. of Minutes between Runs"; "No. of Minutes between Runs")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Mondays"; "Run on Mondays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Tuesdays"; "Run on Tuesdays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Wednesdays"; "Run on Wednesdays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Thursdays"; "Run on Thursdays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Fridays"; "Run on Fridays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Saturdays"; "Run on Saturdays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Sundays"; "Run on Sundays")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Starting Time"; "Starting Time")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ending Time"; "Ending Time")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Description; Description)
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run in User Session"; "Run in User Session")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session ID"; "User Session ID")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Job Queue Category Code"; "Job Queue Category Code")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Message"; "Error Message")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Service Instance ID"; "User Service Instance ID")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session Started"; "User Session Started")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Notify On Success"; "Notify On Success")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Notification"; "Error Notification")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Success Notification"; "Success Notification")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Next Start Calculation"; "Next Start Calculation")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
            }
        }
    }

    actions
    {
    }

    var
        ThisCompany_G: Text;

    [Scope('OnPrem')]
    procedure SetCompany(ThisCompany_P: Text)
    begin
        ThisCompany_G := ThisCompany_P;
    end;

    [Scope('OnPrem')]
    procedure SetRec(var JobQueueEntry_PT: Record "Job Queue Entry")
    begin
        DeleteAll();
        if JobQueueEntry_PT.FindSet() then
            repeat
                Init();
                Rec := JobQueueEntry_PT;
                Insert();
            until JobQueueEntry_PT.Next() = 0;
    end;
}

