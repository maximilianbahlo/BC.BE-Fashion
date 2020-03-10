page 5232705 "Control Lines Job Queue"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    Caption = 'Control Lines Job Queue';
    Editable = false;
    PageType = List;
    SourceTable = "Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Company; Company)
                {
                }
                field("JobQueue Total"; "JobQueue Total")
                {
                }
                field("JobQueue Ready"; "JobQueue Ready")
                {
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
                field("JobQueue In Process"; "JobQueue In Process")
                {
                }
                field("JobQueue Error"; "JobQueue Error")
                {
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("JobQueue On Hold"; "JobQueue On Hold")
                {
                }
                field("JobQueue Finished"; "JobQueue Finished")
                {
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CreateJobQueueControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action("Job Queue Entries Cockpit")
            {
                Caption = 'Job Queue Entries Cockpit';
                Image = CollapseDepositLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Job Queue Entry Cockpit";
            }
        }
        area(navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                Image = SetupLines;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "Control Line Company Setup";
            }
        }
    }

    trigger OnOpenPage()
    begin
        CreateJobQueueControlLines(Rec, true);
    end;
}

