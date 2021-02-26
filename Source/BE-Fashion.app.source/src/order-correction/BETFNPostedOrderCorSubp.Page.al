/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232571 "BET FN Posted Order Cor Subp"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    AutoSplitKey = true;
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Posting Order Cor Ln";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Shipment Date.';
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Item No.';
                }
                field("Substitute Variant Code"; Rec."Substitute Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Variant Code.';
                    Visible = false;
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Colour.';
                }
                field("Substitute Colour Description"; Rec."Substitute Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Colour Description.';
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Size Run.';
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Size.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Item Text")
            {
                ApplicationArea = All;
                Caption = 'Item Text';
                Tooltip = 'Item Text';
                Image = Text;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.PstCorrLineTextShowItem(Rec);
                end;
            }
            action("Substitute Item Text")
            {
                ApplicationArea = All;
                Caption = 'Substitute Item Text';
                Tooltip = 'Substitute Item Text';
                Image = Text;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    OrderCorrectionMgt_LC.PstCorrLineTextShowSubs(Rec);
                end;
            }
        }
    }
}

