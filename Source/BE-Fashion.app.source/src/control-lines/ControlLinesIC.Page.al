page 5232709 "Control Lines IC"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    Caption = 'Control Lines IC';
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
                field("IC Error"; "IC Error")
                {
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("IC Queue"; "IC Queue")
                {
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("IC Handled Transactions"; "IC Handled Transactions")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
                Visible = false;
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
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CreateICControlLines(Rec, true);
                end;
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
        CreateICControlLines(Rec, true);
    end;
}

