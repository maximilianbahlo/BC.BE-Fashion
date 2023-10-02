/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
page 5407552 "BET FN Job Queue Entrs Chg Co "
{
    ObsoleteState = Pending;
    ObsoleteReason = '#27632 - Job Queue Entries Change Company will be removed.';
    ObsoleteTag = '22.5';

    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = false;
    Caption = 'Fashion Job Queue Entries';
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
                StyleExpr = true;
            }
            repeater(Group)
            {
                field(ID; Rec.ID)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ID.';
                    Visible = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(XML; Rec.XML)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the XML.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Last Ready State"; Rec."Last Ready State")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Ready State.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Expiration Date/Time"; Rec."Expiration Date/Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expiration Date/Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Earliest Start Date/Time"; Rec."Earliest Start Date/Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Earliest Start Date/Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Type to Run"; Rec."Object Type to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Object Type to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object ID to Run"; Rec."Object ID to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Object ID to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Caption to Run"; Rec."Object Caption to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Object Caption to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Maximum No. of Attempts to Run"; Rec."Maximum No. of Attempts to Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Maximum No. of Attempts to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Record ID to Process"; Rec."Record ID to Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record ID to Process.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Parameter String"; Rec."Parameter String")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parameter String.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Recurring Job"; Rec."Recurring Job")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the job queue is an recurring job.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("No. of Minutes between Runs"; Rec."No. of Minutes between Runs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Minutes between Runs.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Mondays"; Rec."Run on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Mondays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Tuesdays"; Rec."Run on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Tuesdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Wednesdays"; Rec."Run on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Wednesdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Thursdays"; Rec."Run on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Thursdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Fridays"; Rec."Run on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Fridays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Saturdays"; Rec."Run on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Saturdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Sundays"; Rec."Run on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Sundays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Starting Time"; Rec."Starting Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ending Time"; Rec."Ending Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run in User Session"; Rec."Run in User Session")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue runs in a user session.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session ID"; Rec."User Session ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User Session ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Job Queue Category Code"; Rec."Job Queue Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Job Queue Category Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Message.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Service Instance ID"; Rec."User Service Instance ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User Service Instance ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session Started"; Rec."User Session Started")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the user session was started.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Notify On Success"; Rec."Notify On Success")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a notification will be created on success.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Notification"; Rec."BET FN Error Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Notification Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Success Notification"; Rec."BET FN Success Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Success Notification Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Next Start Calculation"; Rec."BET FN Next Start Calculation")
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

    trigger OnOpenPage()
    var
        JobQueueEntry: Record "Job Queue Entry";
    begin
        SetCompany(CompanyName());
        SetRec(JobQueueEntry);
    end;

    var
        ThisCompany_G: Text;

    procedure SetCompany(ThisCompany_P: Text)
    begin
        ThisCompany_G := ThisCompany_P;
    end;

    procedure SetRec(var JobQueueEntry_PT: Record "Job Queue Entry")
    begin
        Rec.DeleteAll();
        if JobQueueEntry_PT.FindSet() then
            repeat
                Rec.Init();
                Rec := JobQueueEntry_PT;
                Rec.Insert();
            until JobQueueEntry_PT.Next() = 0;
    end;
}

