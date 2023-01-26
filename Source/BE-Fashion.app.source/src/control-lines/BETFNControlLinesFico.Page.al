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
        area(content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("Allow Posting From"; Rec."Allow Posting From")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Posting From Date.';
                }
                field("Allow Posting To"; Rec."Allow Posting To")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Posting To Date.';
                }
                field("Last Open Inv. Period Name"; Rec."Last Open Inv. Period Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Open Inv. Period Name.';
                }
                field("Last Open Inv. Period End Date"; Rec."Last Open Inv. Period End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Open Inv. Period End Date.';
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
                    Rec.CreateFICOControlLines(Rec, true);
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
        Rec.CreateFICOControlLines(Rec, true);
    end;
}

