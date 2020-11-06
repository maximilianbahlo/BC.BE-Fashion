/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5079437 "Control Lines FICO"
{
    // #807 BE.Terna FL 20.03.17 - Objekt NEU

    ApplicationArea = All;
    Caption = 'Control Lines FICO';
    Editable = false;
    PageType = List;
    SourceTable = "Control Line";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Company; Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("Allow Posting From"; "Allow Posting From")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Posting From Date.';
                }
                field("Allow Posting To"; "Allow Posting To")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Posting To Date.';
                }
                field("Last Open Inv. Period Name"; "Last Open Inv. Period Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Open Inv. Period Name.';
                }
                field("Last Open Inv. Period End Date"; "Last Open Inv. Period End Date")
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CreateFICOControlLines(Rec, true);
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
                RunObject = Page "Control Line Company Setup";
            }
        }
    }

    trigger OnOpenPage()
    begin
        CreateFICOControlLines(Rec, true);
    end;
}

