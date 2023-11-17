/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5079437 "BET FN Control Lines Fico"
{
    // #807 BE.Terna FL 20.03.17 - Objekt NEU

    ApplicationArea = All;
    Caption = 'Control Lines FICO';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Tasks;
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
                field("Allow Posting From"; Rec."Allow Posting From")
                {
                    ToolTip = 'Specifies the Allow Posting From Date.';
                }
                field("Allow Posting To"; Rec."Allow Posting To")
                {
                    ToolTip = 'Specifies the Allow Posting To Date.';
                }
                field("Last Open Inv. Period Name"; Rec."Last Open Inv. Period Name")
                {
                    ToolTip = 'Specifies the Last Open Inv. Period Name.';
                }
                field("Last Open Inv. Period End Date"; Rec."Last Open Inv. Period End Date")
                {
                    ToolTip = 'Specifies the Last Open Inv. Period End Date.';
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
                    Rec.CreateFICOControlLines(Rec, true);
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
        Rec.CreateFICOControlLines(Rec, true);
    end;
}

