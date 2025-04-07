/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
page 5079442 "BET FN Job Queue Entry Cockpit"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#27632 - Job Queue Entries Cockpit will be removed.';
    ObsoleteTag = '22.5';

    ApplicationArea = All;
    Caption = 'Job Queue Entry Cockpit';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Job Queue Entry Cockpit";
    UsageCategory = None;
    SourceTableTemporary = true;
    SourceTableView = sorting("Job Queue Category Code");

    layout
    {
        area(Content)
        {
            repeater(Control5079229)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                }
                field(Company; Rec.Company)
                {
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Job Queue Category Code"; Rec."Job Queue Category Code")
                {
                }
                field("User Session Started"; Rec."User Session Started")
                {
                }
                field("Parameter String"; Rec."Parameter String")
                {
                    Visible = false;
                }
                field("Earliest Start Date/Time"; Rec."Earliest Start Date/Time")
                {
                }
                field("Last Ready State"; Rec."Last Ready State")
                {
                    Visible = false;
                }
                field(Priority; Rec.Priority)
                {
                    Visible = false;
                }
                field("Start Job after Error"; Rec."Start Job after Error")
                {
                }
                field("Starting Time"; Rec."Starting Time")
                {
                }
                field("Ending Time"; Rec."Ending Time")
                {
                }
                field("Error Notification"; Rec."Error Notification")
                {
                }
                field("Notify On Success"; Rec."Notify On Success")
                {
                    Visible = false;
                }
                field("Success Notification"; Rec."Success Notification")
                {
                    Visible = false;
                }
                field("Recurring Job"; Rec."Recurring Job")
                {
                    Visible = false;
                }
                field("No. of Minutes between Runs"; Rec."No. of Minutes between Runs")
                {
                }
                field("No. of Seconds between Runs"; Rec."No. of Seconds between Runs")
                {
                }
                field("Run on Mondays"; Rec."Run on Mondays")
                {
                }
                field("Run on Tuesdays"; Rec."Run on Tuesdays")
                {
                }
                field("Run on Wednesdays"; Rec."Run on Wednesdays")
                {
                }
                field("Run on Thursdays"; Rec."Run on Thursdays")
                {
                }
                field("Run on Fridays"; Rec."Run on Fridays")
                {
                }
                field("Run on Saturdays"; Rec."Run on Saturdays")
                {
                }
                field("Run on Sundays"; Rec."Run on Sundays")
                {
                }
                field("Delete Date Formular Job Q. L."; Rec."Delete Date Formular Job Q. L.")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    var
        // JobQueueEntryCockpitMgt_GC: Codeunit "Job Queue Entry Cockpit Mgt.";
        GUIDFilter_G: Text;

    procedure SetGUIDFilter(GUIDFilter_P: Text)
    begin
        GUIDFilter_G := GUIDFilter_P;
    end;
}

