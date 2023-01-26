/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232630 "BET FN Document Commission Lns"
{
    // BEDAV SF 04.05.15 manuell Prov Zeilen
    // BEDAV DP 30.05.16 manuelle Prov. Felder nicht editierbar (erstellt von etc.)

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Document Commission Lines';
    PageType = List;
    SourceTable = "BET FN Document Commission Ln";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Editable = false;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                }
                field("Main Agent"; Rec."Main Agent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Agent.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                    Editable = Editable_G;
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission.';
                    Editable = Editable_G;
                }
                field("Calculated Commission %"; Rec."Calculated Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Commission.';
                    Editable = false;
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                    Editable = false;
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission.';
                    Editable = Editable_G;
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                    Editable = false;
                }
                field("Changed by"; Rec."Changed by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing user.';
                    Editable = false;
                }
                field("Changing Date"; Rec."Changing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Changing Date.';
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                    Editable = false;
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount.';
                    Editable = false;
                }
                field("Base Amount"; Rec."Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Amount.';
                    Editable = false;
                }
                field("Commission Amount"; Rec."Commission Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Amount.';
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Manually Created Line"; Rec."Manually Created Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the if line is manually created.';
                    Editable = false;
                }
                field("Manually Created Line by"; Rec."Manually Created Line by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation user.';
                    Editable = false;
                }
                field("Manually Created Line at"; Rec."Manually Created Line at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Manually Create Line")
            {
                ApplicationArea = All;
                Caption = 'Manually Create Line';
                Tooltip = 'Manually Create Line';
                Image = CreateDocument;

                trigger OnAction()
                var
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    //BEDAV SF 04.05.15
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CreateManuallyDocumentCommissionLine(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("Manually Create Line_Promoted"; "Manually Create Line")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Editable_G := Rec.Status = Rec.Status::Open;
    end;

    var
        Editable_G: Boolean;
}

