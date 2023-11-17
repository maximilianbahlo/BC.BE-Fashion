/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232709 "BET FN Control Lines IC"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    ApplicationArea = All;
    Caption = 'Control Lines IC';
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
                field("IC Error"; Rec."IC Error")
                {
                    ToolTip = 'Specifies No. of IC Errors.';
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("IC Queue"; Rec."IC Queue")
                {
                    ToolTip = 'Specifies No. of IC Queues.';
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("IC Handled Transactions"; Rec."IC Handled Transactions")
                {
                    ToolTip = 'Specifies No. of Handled IC Transactions.';
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                ToolTip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateICControlLines(Rec, true);
                end;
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

                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.CreateICControlLines(Rec, true);
    end;
}

