pageextension 5079243 "Whse. Shipment Subform Ext" extends "Whse. Shipment Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                Editable = false;
            }
        }

        addafter(Description)
        {
            field("Size Run"; "Size Run")
            {
                Editable = false;
            }
            field(Size; Size)
            {
                Editable = false;
            }
            field("Size Sequence"; "Size Sequence")
            {
                Visible = false;
            }
            field(Colour; Colour)
            {
                Editable = false;
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
                Editable = false;
                Visible = false;
            }
        }

        addafter("Bin Code")
        {
            field("Zone for Picking"; "Zone for Picking")
            {
                Editable = false;
                Visible = false;
            }
        }

        addafter("Shelf No.")
        {
            field("Sales Order Outst. Qty."; "Sales Order Outst. Qty.")
            {
                Visible = false;
            }
        }

        addafter("Qty. Picked (Base)")
        {
            field("Quantity for manual Package"; "Quantity for manual Package")
            {
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Quantity in Package"; "Quantity in Package")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Unit Price"; "Unit Price")
            {
            }
            field("Line Discount %"; "Line Discount %")
            {
            }
            field("Inv. Discount Amount"; "Inv. Discount Amount")
            {
            }
            field(Amount; Amount)
            {
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
            }
            field("Amount Qty. to Ship"; "Amount Qty. to Ship")
            {
            }
            field("Amount (LCY) Qty. to Ship"; "Amount (LCY) Qty. to Ship")
            {
            }
            field("Line Discount Amount"; "Line Discount Amount")
            {
            }
            field("Line Amount"; "Line Amount")
            {
            }
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
            }
            field("VAT Clause Code"; "VAT Clause Code")
            {
            }
            field("Suggested Retail Price"; "Suggested Retail Price")
            {
            }
            field("Currency Code Sug. Ret. Price"; "Currency Code Sug. Ret. Price")
            {
            }
            field("Customer Price Group"; "Customer Price Group")
            {
            }
        }
    }

    actions
    {
        addafter("&Bin Contents List")
        {
            action("&Bin Contents List Picking Zone")
            {
                AccessByPermission = TableData "Bin Content" = R;
                Caption = '&Bin Contents List Picking Zone';
                Image = BinContent;

                trigger OnAction()
                var
                    BinContentFunctions_LC: Codeunit "Bin Content Functions";
                begin
                    BinContentFunctions_LC.ShowBinContentsForZone_FN("Location Code", "Item No.", "Variant Code");
                end;
            }
        }
    }
}
