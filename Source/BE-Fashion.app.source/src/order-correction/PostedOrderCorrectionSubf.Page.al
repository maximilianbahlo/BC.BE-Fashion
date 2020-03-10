page 5232571 "Posted Order Correction Subf."
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    AutoSplitKey = true;
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Post. Order Correction Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                }
                field("Substitute Item No."; "Substitute Item No.")
                {
                }
                field("Substitute Variant Code"; "Substitute Variant Code")
                {
                    Visible = false;
                }
                field("Substitute Colour"; "Substitute Colour")
                {
                }
                field("Substitute Colour Description"; "Substitute Colour Description")
                {
                }
                field("Substitute Size Run"; "Substitute Size Run")
                {
                }
                field("Substitute Size"; "Substitute Size")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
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
                Caption = 'Item Text';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    OrderCorrectionMgt_LC.PstCorrLineTextShowItem(Rec);
                end;
            }
            action("Substitute Item Text")
            {
                Caption = 'Substitute Item Text';

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    OrderCorrectionMgt_LC.PstCorrLineTextShowSubs(Rec);
                end;
            }
        }
    }
}

