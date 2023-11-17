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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    ToolTip = 'Specifies the New Shipment Date.';
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                    ToolTip = 'Specifies the Substitute Item No.';
                }
                field("Substitute Variant Code"; Rec."Substitute Variant Code")
                {
                    ToolTip = 'Specifies the Substitute Variant Code.';
                    Visible = false;
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                    ToolTip = 'Specifies the Substitute Colour.';
                }
                field("Substitute Colour Description"; Rec."Substitute Colour Description")
                {
                    ToolTip = 'Specifies the Substitute Colour Description.';
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                    ToolTip = 'Specifies the Substitute Size Run.';
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
                    ToolTip = 'Specifies the Substitute Size.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Item Text")
            {
                Caption = 'Item Text';
                ToolTip = 'Item Text';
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
                Caption = 'Substitute Item Text';
                ToolTip = 'Substitute Item Text';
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

