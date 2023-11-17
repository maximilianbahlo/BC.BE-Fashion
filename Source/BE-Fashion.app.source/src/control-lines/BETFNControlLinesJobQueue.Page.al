/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232705 "BET FN Control Lines Job Queue"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    ApplicationArea = All;
    Caption = 'Control Lines Job Queue';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                    ToolTip = 'Specifies the Company.';
                }
                field("JobQueue Total"; Rec."JobQueue Total")
                {
                    ToolTip = 'Specifies the number of total Job Queues.';
                }
                field("JobQueue Ready"; Rec."JobQueue Ready")
                {
                    ToolTip = 'Specifies the number of ready Job Queues.';
                    Style = Favorable;
                    StyleExpr = true;
                }
                field("JobQueue In Process"; Rec."JobQueue In Process")
                {
                    ToolTip = 'Specifies the number of Job Queues In Process.';
                }
                field("JobQueue Error"; Rec."JobQueue Error")
                {
                    ToolTip = 'Specifies No. of Job Queues with error.';
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("JobQueue On Hold"; Rec."JobQueue On Hold")
                {
                    ToolTip = 'Specifies the number of Job Queues on fold.';
                }
                field("JobQueue Finished"; Rec."JobQueue Finished")
                {
                    ToolTip = 'Specifies the number of Job Queues finished.';
                    Style = Favorable;
                    StyleExpr = true;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                ToolTip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateJobQueueControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("Job Queue Entries Cockpit")
            {
                Caption = 'Job Queue Entries Cockpit';
                ToolTip = 'Job Queue Entries Cockpit';
                Image = CollapseDepositLines;
                RunObject = page "BET FN Job Queue Entry Cockpit";
                ObsoleteState = Pending;
                ObsoleteReason = '#27632 - Job Queue Entries Cockpit will be removed.';
                ObsoleteTag = '22.5';
                Visible = false;
                Enabled = false;
            }
        }
        area(Navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                ToolTip = 'Controll Line Company Setup';
                Image = SetupLines;
                RunObject = page "BET FN Control Line Co Setup";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref("Job Queue Entries Cockpit_Promoted"; "Job Queue Entries Cockpit")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'module removed';
                    ObsoleteTag = '23.0';
                }
#pragma warning restore AL0432
                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.CreateJobQueueControlLines(Rec, true);
    end;
}

