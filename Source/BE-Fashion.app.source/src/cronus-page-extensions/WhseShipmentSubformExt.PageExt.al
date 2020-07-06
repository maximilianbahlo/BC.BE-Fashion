pageextension 5079243 "Whse. Shipment Subform Ext" extends "Whse. Shipment Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
                Editable = false;
            }
        }

        addafter(Description)
        {
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Editable = false;
            }
            field("Size Sequence"; "Size Sequence")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Sequence.';
                Visible = false;
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
                Editable = false;
                Visible = false;
            }
        }

        addafter("Bin Code")
        {
            field("Zone for Picking"; "Zone for Picking")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone for Picking.';
                Editable = false;
                Visible = false;
            }
        }

        addafter("Shelf No.")
        {
            field("Sales Order Outst. Qty."; "Sales Order Outst. Qty.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the outstanding quantity of the sales order.';
                Visible = false;
            }
        }

        addafter("Qty. Picked (Base)")
        {
            field("Quantity for manual Package"; "Quantity for manual Package")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity for a manually created package.';
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Quantity in Package"; "Quantity in Package")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity that is already in a package.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Unit Price"; "Unit Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Price.';
            }
            field("Line Discount %"; "Line Discount %")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field("Inv. Discount Amount"; "Inv. Discount Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Inv. Discount Amount.';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("Amount Qty. to Ship"; "Amount Qty. to Ship")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount of the quantity that will be shipped.';
            }
            field("Amount (LCY) Qty. to Ship"; "Amount (LCY) Qty. to Ship")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY) of the quantity that will be shipped.';
            }
            field("Line Discount Amount"; "Line Discount Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount Amount.';
            }
            field("Line Amount"; "Line Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Amount.';
            }
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
            }
            field("VAT Clause Code"; "VAT Clause Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the VAT Clause Code.';
            }
            field("Suggested Retail Price"; "Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
            field("Currency Code Sug. Ret. Price"; "Currency Code Sug. Ret. Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code of the Suggested Retail Price.';
            }
            field("Customer Price Group"; "Customer Price Group")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Price Group.';
            }
        }
    }

    actions
    {
        addafter("&Bin Contents List")
        {
            action("&Bin Contents List Picking Zone")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Bin Content" = R;
                Caption = '&Bin Contents List Picking Zone';
                Tooltip = '&Bin Contents List Picking Zone';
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
