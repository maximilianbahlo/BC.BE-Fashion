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
        area(Content)
        {
            field("This Company"; ThisCompany_G)
            {
                ToolTip = 'Specifies the Company.';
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
                    ToolTip = 'Specifies the ID.';
                    Visible = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
#pragma warning disable AW0004
                field(XML; Rec.XML)
                {
                    ToolTip = 'Specifies the XML.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
#pragma warning restore AW0004
                field("Last Ready State"; Rec."Last Ready State")
                {
                    ToolTip = 'Specifies the Last Ready State.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Expiration Date/Time"; Rec."Expiration Date/Time")
                {
                    ToolTip = 'Specifies the Expiration Date/Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Earliest Start Date/Time"; Rec."Earliest Start Date/Time")
                {
                    ToolTip = 'Specifies the Earliest Start Date/Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Type to Run"; Rec."Object Type to Run")
                {
                    ToolTip = 'Specifies the Object Type to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object ID to Run"; Rec."Object ID to Run")
                {
                    ToolTip = 'Specifies the Object ID to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Object Caption to Run"; Rec."Object Caption to Run")
                {
                    ToolTip = 'Specifies the Object Caption to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Maximum No. of Attempts to Run"; Rec."Maximum No. of Attempts to Run")
                {
                    ToolTip = 'Specifies the Maximum No. of Attempts to Run.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Record ID to Process"; Rec."Record ID to Process")
                {
                    ToolTip = 'Specifies the Record ID to Process.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Parameter String"; Rec."Parameter String")
                {
                    ToolTip = 'Specifies the Parameter String.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Recurring Job"; Rec."Recurring Job")
                {
                    ToolTip = 'Specifies the job queue is an recurring job.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("No. of Minutes between Runs"; Rec."No. of Minutes between Runs")
                {
                    ToolTip = 'Specifies the number of Minutes between Runs.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Mondays"; Rec."Run on Mondays")
                {
                    ToolTip = 'Specifies if the job queue will run on Mondays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Tuesdays"; Rec."Run on Tuesdays")
                {
                    ToolTip = 'Specifies if the job queue will run on Tuesdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Wednesdays"; Rec."Run on Wednesdays")
                {
                    ToolTip = 'Specifies if the job queue will run on Wednesdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Thursdays"; Rec."Run on Thursdays")
                {
                    ToolTip = 'Specifies if the job queue will run on Thursdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Fridays"; Rec."Run on Fridays")
                {
                    ToolTip = 'Specifies if the job queue will run on Fridays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Saturdays"; Rec."Run on Saturdays")
                {
                    ToolTip = 'Specifies if the job queue will run on Saturdays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run on Sundays"; Rec."Run on Sundays")
                {
                    ToolTip = 'Specifies if the job queue will run on Sundays.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Starting Time"; Rec."Starting Time")
                {
                    ToolTip = 'Specifies the Starting Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ending Time"; Rec."Ending Time")
                {
                    ToolTip = 'Specifies the Ending Time.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Run in User Session"; Rec."Run in User Session")
                {
                    ToolTip = 'Specifies if the job queue runs in a user session.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session ID"; Rec."User Session ID")
                {
                    ToolTip = 'Specifies the User Session ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Job Queue Category Code"; Rec."Job Queue Category Code")
                {
                    ToolTip = 'Specifies the Job Queue Category Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ToolTip = 'Specifies the Error Message.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Service Instance ID"; Rec."User Service Instance ID")
                {
                    ToolTip = 'Specifies the User Service Instance ID.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("User Session Started"; Rec."User Session Started")
                {
                    ToolTip = 'Specifies when the user session was started.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Notify On Success"; Rec."Notify On Success")
                {
                    ToolTip = 'Specifies if a notification will be created on success.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Error Notification"; Rec."BET FN Error Notification")
                {
                    ToolTip = 'Specifies the Error Notification Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Success Notification"; Rec."BET FN Success Notification")
                {
                    ToolTip = 'Specifies the Success Notification Code.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Next Start Calculation"; Rec."BET FN Next Start Calculation")
                {
                    ToolTip = 'Specifies the date formula that defines the start of the next calculation.';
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

