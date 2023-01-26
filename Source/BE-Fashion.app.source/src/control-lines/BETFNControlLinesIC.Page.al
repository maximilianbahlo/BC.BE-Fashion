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
        area(content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("IC Error"; Rec."IC Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies No. of IC Errors.';
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("IC Queue"; Rec."IC Queue")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies No. of IC Queues.';
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("IC Handled Transactions"; Rec."IC Handled Transactions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies No. of Handled IC Transactions.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079206; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079207; Notes)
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
            action("Update View")
            {
                ApplicationArea = All;
                Caption = 'Update View';
                Tooltip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateICControlLines(Rec, true);
                end;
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

