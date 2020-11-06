/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
page 5407552 "Job Queue Entries Changecompan"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                ApplicationArea = All;
                Tooltip = 'Specifies the Company.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ID.';
                    Visible = false;
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(XML; XML)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the XML.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Last Ready State"; "Last Ready State")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Ready State.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Expiration Date/Time"; "Expiration Date/Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expiration Date/Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Earliest Start Date/Time"; "Earliest Start Date/Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Earliest Start Date/Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Type to Run"; "Object Type to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Object Type to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object ID to Run"; "Object ID to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Object ID to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Caption to Run"; "Object Caption to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Object Caption to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Maximum No. of Attempts to Run"; "Maximum No. of Attempts to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum No. of Attempts to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Record ID to Process"; "Record ID to Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record ID to Process.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Parameter String"; "Parameter String")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parameter String.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Recurring Job"; "Recurring Job")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the job queue is an recurring job.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("No. of Minutes between Runs"; "No. of Minutes between Runs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Minutes between Runs.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Mondays"; "Run on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Mondays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Tuesdays"; "Run on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Tuesdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Wednesdays"; "Run on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Wednesdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Thursdays"; "Run on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Thursdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Fridays"; "Run on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Fridays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Saturdays"; "Run on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Saturdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Sundays"; "Run on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Sundays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Starting Time"; "Starting Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ending Time"; "Ending Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run in User Session"; "Run in User Session")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue runs in a user session.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session ID"; "User Session ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User Session ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Job Queue Category Code"; "Job Queue Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Job Queue Category Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Message"; "Error Message")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Message.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Service Instance ID"; "User Service Instance ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User Service Instance ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session Started"; "User Session Started")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the user session was started.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Notify On Success"; "Notify On Success")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a notification will be created on success.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Notification"; "Error Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Notification Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Success Notification"; "Success Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Success Notification Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Next Start Calculation"; "Next Start Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the date formula that defines the start of the next calculation.';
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

