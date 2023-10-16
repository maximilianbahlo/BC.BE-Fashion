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
    SourceTableView = SORTING("Job Queue Category Code");

    layout
    {
        area(content)
        {
            repeater(Control5079229)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Job Queue Category Code"; Rec."Job Queue Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Job Queue Category Code.';
                }
                field("User Session Started"; Rec."User Session Started")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the user session was started.';
                }
                field("Parameter String"; Rec."Parameter String")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parameter String.';
                    Visible = false;
                }
                field("Earliest Start Date/Time"; Rec."Earliest Start Date/Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Earliest Start Date/Time.';
                }
                field("Last Ready State"; Rec."Last Ready State")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Ready State.';
                    Visible = false;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Priority.';
                    Visible = false;
                }
                field("Start Job after Error"; Rec."Start Job after Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will perform a restart after an error.';
                }
                field("Starting Time"; Rec."Starting Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Time.';
                }
                field("Ending Time"; Rec."Ending Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Time.';
                }
                field("Error Notification"; Rec."Error Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Notification Code.';
                }
                field("Notify On Success"; Rec."Notify On Success")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a notification will be created after a sucessfully run.';
                    Visible = false;
                }
                field("Success Notification"; Rec."Success Notification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Success Notification Code.';
                    Visible = false;
                }
                field("Recurring Job"; Rec."Recurring Job")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the job queue is an recurring job.';
                    Visible = false;
                }
                field("No. of Minutes between Runs"; Rec."No. of Minutes between Runs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Minutes between Runs.';
                }
                field("No. of Seconds between Runs"; Rec."No. of Seconds between Runs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Seconds between Runs.';
                }
                field("Run on Mondays"; Rec."Run on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Mondays.';
                }
                field("Run on Tuesdays"; Rec."Run on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Tuesdays.';
                }
                field("Run on Wednesdays"; Rec."Run on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Wednesdays.';
                }
                field("Run on Thursdays"; Rec."Run on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Thursdays.';
                }
                field("Run on Fridays"; Rec."Run on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Fridays.';
                }
                field("Run on Saturdays"; Rec."Run on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Saturdays.';
                }
                field("Run on Sundays"; Rec."Run on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue will run on Sundays.';
                }
                field("Delete Date Formular Job Q. L."; Rec."Delete Date Formular Job Q. L.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the date formula that defines the log entries that will be deleted.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            // action("List calculate")
            // {
            //    ApplicationArea = All;
            //     Caption = 'List calculate';
            //     Tooltip = 'List calculate';
            //     Image = Calculate;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         // MasterDataMgtMR_LC: Codeunit "Job Queue Entry Cockpit Mgt.";
            //     begin
            //         // Clear(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpitMgt_GC.CalculateCockpitList(Rec,GUIDFilter_G);
            //     end;
            // }
            // action(ResetStatus)
            // {
            // ApplicationArea = All;
            //     Caption = 'Set Status to Ready';
            // Tooltip = 'Set Status to Ready';
            //     Image = ResetStatus;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         // JobQueueEntryCockpit_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntryCockpit2_LTT: Record "Job Queue Entry Cockpit" temporary;
            //     begin
            //         // Clear(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpit_LTT.Copy(Rec,true);
            //         // CurrPage.SetSelectionFilter(JobQueueEntryCockpit_LTT);
            //         // JobQueueEntryCockpit2_LTT.CopyFilters(Rec);
            //         // JobQueueEntryCockpitMgt_GC.StartSetStatus(JobQueueEntryCockpit_LTT,JobQueueEntryCockpit2_LTT,JobQueueEntryCockpit_LTT.Status::Ready,GUIDFilter_G);
            //     end;
            // }
            // action(Suspend)
            // {
            // ApplicationArea = All;
            //     Caption = 'Set On Hold';
            //     Tooltip = 'Set On Hold';
            //     Image = Pause;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         // JobQueueEntryCockpit_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntryCockpit2_LTT: Record "Job Queue Entry Cockpit" temporary;
            //     begin
            //         // Clear(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpit_LTT.Copy(Rec,true);
            //         // CurrPage.SetSelectionFilter(JobQueueEntryCockpit_LTT);
            //         // JobQueueEntryCockpit2_LTT.CopyFilters(Rec);
            //         // JobQueueEntryCockpitMgt_GC.StartSetStatus(JobQueueEntryCockpit_LTT,JobQueueEntryCockpit2_LTT,JobQueueEntryCockpit_LTT.Status::"On Hold",GUIDFilter_G);
            //     end;
            // }
            // action("Blank the startdate")
            // {
            //ApplicationArea = All;
            //     Caption = 'Blank the startdate ';
            //     Tooltip = 'Blank the startdate ';
            //     Image = Delete;

            //     trigger OnAction()
            //     var
            //         // JobQueueEntryCockpit_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntryCockpit2_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntry_LT: Record "Job Queue Entry";
            //     begin
            //         // JobQueueEntryCockpit_LTT.Reset();
            //         // JobQueueEntryCockpit_LTT.Copy(Rec,true);
            //         // CurrPage.SetSelectionFilter(JobQueueEntryCockpit_LTT);
            //         // JobQueueEntryCockpit2_LTT.CopyFilters(Rec);
            //         //
            //         // if not JobQueueEntryCockpit_LTT.FindSet() then
            //         //  exit;
            //         //
            //         // repeat
            //         //  JobQueueEntry_LT.ChangeCompany(JobQueueEntryCockpit_LTT.Company);
            //         //  JobQueueEntry_LT.Get(JobQueueEntryCockpit_LTT.ID);
            //         //  JobQueueEntry_LT."Earliest Start Date/Time" := 0DT;
            //         //  JobQueueEntry_LT.Modify();
            //         // until JobQueueEntryCockpit_LTT.Next() = 0;
            //         //
            //         // Clear(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpitMgt_GC.CalculateCockpitList(JobQueueEntryCockpit_LTT,GUIDFilter_G);
            //         // JobQueueEntryCockpit_LTT.COPYFILTERS(JobQueueEntryCockpit2_LTT);
            //     end;
            // }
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

