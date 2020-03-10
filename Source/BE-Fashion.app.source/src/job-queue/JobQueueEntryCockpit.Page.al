page 5079442 "Job Queue Entry Cockpit"
{
    Caption = 'Job Queue Entry Cockpit';
    Editable = false;
    PageType = List;
    SourceTable = "Job Queue Entry Cockpit";
    UsageCategory = Lists;
    SourceTableTemporary = true;
    SourceTableView = SORTING("Job Queue Category Code");

    layout
    {
        area(content)
        {
            repeater(Control5079229)
            {
                Editable = false;
                IndentationColumn = Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Description)
                {
                }
                field(Company; Company)
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Job Queue Category Code"; "Job Queue Category Code")
                {
                }
                field("User Session Started"; "User Session Started")
                {
                }
                field("Parameter String"; "Parameter String")
                {
                    Visible = false;
                }
                field("Earliest Start Date/Time"; "Earliest Start Date/Time")
                {
                }
                field("Last Ready State"; "Last Ready State")
                {
                    Visible = false;
                }
                field(Priority; Priority)
                {
                    Visible = false;
                }
                field("Start Job after Error"; "Start Job after Error")
                {
                }
                field("Starting Time"; "Starting Time")
                {
                }
                field("Ending Time"; "Ending Time")
                {
                }
                field("Error Notification"; "Error Notification")
                {
                }
                field("Notify On Success"; "Notify On Success")
                {
                    Visible = false;
                }
                field("Success Notification"; "Success Notification")
                {
                    Visible = false;
                }
                field("Recurring Job"; "Recurring Job")
                {
                    Visible = false;
                }
                field("No. of Minutes between Runs"; "No. of Minutes between Runs")
                {
                }
                field("No. of Seconds between Runs"; "No. of Seconds between Runs")
                {
                }
                field("Run on Mondays"; "Run on Mondays")
                {
                }
                field("Run on Tuesdays"; "Run on Tuesdays")
                {
                }
                field("Run on Wednesdays"; "Run on Wednesdays")
                {
                }
                field("Run on Thursdays"; "Run on Thursdays")
                {
                }
                field("Run on Fridays"; "Run on Fridays")
                {
                }
                field("Run on Saturdays"; "Run on Saturdays")
                {
                }
                field("Run on Sundays"; "Run on Sundays")
                {
                }
                field("Delete Date Formular Job Q. L."; "Delete Date Formular Job Q. L.")
                {
                }
            }
        }
        area(factboxes)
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

    actions
    {
        area(processing)
        {
            // action("List calculate")
            // {
            //     Caption = 'List calculate';
            //     Image = Calculate;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;

            //     trigger OnAction()
            //     var
            //         // MasterDataMgtMR_LC: Codeunit "Job Queue Entry Cockpit Mgt.";
            //     begin
            //         // CLEAR(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpitMgt_GC.CalculateCockpitList(Rec,GUIDFilter_G);
            //     end;
            // }
            // action(ResetStatus)
            // {
            //     Caption = 'Set Status to Ready';
            //     Image = ResetStatus;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         // JobQueueEntryCockpit_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntryCockpit2_LTT: Record "Job Queue Entry Cockpit" temporary;
            //     begin
            //         // CLEAR(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpit_LTT.COPY(Rec,TRUE);
            //         // CurrPage.SETSELECTIONFILTER(JobQueueEntryCockpit_LTT);
            //         // JobQueueEntryCockpit2_LTT.COPYFILTERS(Rec);
            //         // JobQueueEntryCockpitMgt_GC.StartSetStatus(JobQueueEntryCockpit_LTT,JobQueueEntryCockpit2_LTT,JobQueueEntryCockpit_LTT.Status::Ready,GUIDFilter_G);
            //     end;
            // }
            // action(Suspend)
            // {
            //     Caption = 'Set On Hold';
            //     Image = Pause;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         // JobQueueEntryCockpit_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntryCockpit2_LTT: Record "Job Queue Entry Cockpit" temporary;
            //     begin
            //         // CLEAR(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpit_LTT.COPY(Rec,TRUE);
            //         // CurrPage.SETSELECTIONFILTER(JobQueueEntryCockpit_LTT);
            //         // JobQueueEntryCockpit2_LTT.COPYFILTERS(Rec);
            //         // JobQueueEntryCockpitMgt_GC.StartSetStatus(JobQueueEntryCockpit_LTT,JobQueueEntryCockpit2_LTT,JobQueueEntryCockpit_LTT.Status::"On Hold",GUIDFilter_G);
            //     end;
            // }
            // action("Blank the startdate")
            // {
            //     Caption = 'Blank the startdate ';
            //     Image = Delete;

            //     trigger OnAction()
            //     var
            //         // JobQueueEntryCockpit_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntryCockpit2_LTT: Record "Job Queue Entry Cockpit" temporary;
            //         // JobQueueEntry_LT: Record "Job Queue Entry";
            //     begin
            //         // JobQueueEntryCockpit_LTT.RESET;
            //         // JobQueueEntryCockpit_LTT.COPY(Rec,TRUE);
            //         // CurrPage.SETSELECTIONFILTER(JobQueueEntryCockpit_LTT);
            //         // JobQueueEntryCockpit2_LTT.COPYFILTERS(Rec);
            //         //
            //         // IF NOT JobQueueEntryCockpit_LTT.FINDSET THEN
            //         //  EXIT;
            //         //
            //         // REPEAT
            //         //  JobQueueEntry_LT.CHANGECOMPANY(JobQueueEntryCockpit_LTT.Company);
            //         //  JobQueueEntry_LT.GET(JobQueueEntryCockpit_LTT.ID);
            //         //  JobQueueEntry_LT."Earliest Start Date/Time" := 0DT;
            //         //  JobQueueEntry_LT.MODIFY;
            //         // UNTIL JobQueueEntryCockpit_LTT.Next() = 0;
            //         //
            //         // CLEAR(JobQueueEntryCockpitMgt_GC);
            //         // JobQueueEntryCockpitMgt_GC.CalculateCockpitList(JobQueueEntryCockpit_LTT,GUIDFilter_G);
            //         // JobQueueEntryCockpit_LTT.COPYFILTERS(JobQueueEntryCockpit2_LTT);
            //     end;
            // }
        }
    }

    var
        // JobQueueEntryCockpitMgt_GC: Codeunit "Job Queue Entry Cockpit Mgt.";
        GUIDFilter_G: Text;

    [Scope('OnPrem')]
    procedure SetGUIDFilter(GUIDFilter_P: Text)
    begin
        GUIDFilter_G := GUIDFilter_P;
    end;
}

