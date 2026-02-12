/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232571 "BET FN Posted Order Cor Subp"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Posting Order Cor Ln";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                }
                field("Substitute Variant Code"; Rec."Substitute Variant Code")
                {
                    Visible = false;
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                }
                field("Substitute Colour Description"; Rec."Substitute Colour Description")
                {
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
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

