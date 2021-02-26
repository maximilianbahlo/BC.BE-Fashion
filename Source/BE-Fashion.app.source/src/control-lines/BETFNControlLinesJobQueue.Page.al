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
        area(content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("JobQueue Total"; Rec."JobQueue Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of total Job Queues.';
                }
                field("JobQueue Ready"; Rec."JobQueue Ready")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of ready Job Queues.';
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
                field("JobQueue In Process"; Rec."JobQueue In Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Job Queues In Process.';
                }
                field("JobQueue Error"; Rec."JobQueue Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies No. of Job Queues with error.';
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("JobQueue On Hold"; Rec."JobQueue On Hold")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Job Queues on fold.';
                }
                field("JobQueue Finished"; Rec."JobQueue Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Job Queues finished.';
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update View")
            {
                ApplicationArea = All;
                Caption = 'Update View';
                Tooltip = 'Update View';
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.CreateJobQueueControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("Job Queue Entries Cockpit")
            {
                ApplicationArea = All;
                Caption = 'Job Queue Entries Cockpit';
                Tooltip = 'Job Queue Entries Cockpit';
                Image = CollapseDepositLines;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Job Queue Entry Cockpit";
            }
        }
        area(navigation)
        {
            action("Controll Line Company Setup")
            {
                ApplicationArea = All;
                Caption = 'Controll Line Company Setup';
                Tooltip = 'Controll Line Company Setup';
                Image = SetupLines;
                RunObject = Page "BET FN Control Line Co Setup";
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.CreateJobQueueControlLines(Rec, true);
    end;
}

