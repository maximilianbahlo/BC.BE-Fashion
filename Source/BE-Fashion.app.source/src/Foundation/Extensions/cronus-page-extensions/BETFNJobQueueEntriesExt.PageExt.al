/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079246 "BET FN Job Queue Entries Ext" extends "Job Queue Entries"
{
    actions
    {
        addafter(Restart)
        {
            action("BET FN Job Queue Entries Cockpit")
            {
                ApplicationArea = All;
                Caption = 'Job Queue Entries Cockpit';
                ToolTip = 'Job Queue Entries Cockpit';
                Image = CollapseDepositLines;
                ObsoleteState = Pending;
                ObsoleteReason = '#27632 - Job Queue Entries Cockpit will be removed.';
                ObsoleteTag = '22.5';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    JobQueueEntryCockpit_LP: Page "BET FN Job Queue Entry Cockpit";
                begin
                    Clear(JobQueueEntryCockpit_LP);
                    JobQueueEntryCockpit_LP.SetGUIDFilter(Rec.ID);
                    JobQueueEntryCockpit_LP.Run();
                end;
            }
        }
        addfirst(Category_Process)
        {
#pragma warning disable AL0432
            actionref("BET FN Job Queue Entries Cockpit_Promoted"; "BET FN Job Queue Entries Cockpit")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#27632 - Job Queue Entries Cockpit will be removed.';
                ObsoleteTag = '22.5';
                Visible = false;
            }
        }
#pragma warning restore AL0432
    }
}
