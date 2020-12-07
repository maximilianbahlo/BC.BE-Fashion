/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
pageextension 5079243 "BET FN Warehouse Shpt Subp Ext" extends "Whse. Shipment Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
                Editable = false;
            }
        }

        addafter(Description)
        {
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Editable = false;
            }
            field("Size Sequence"; Rec."BET FN Size Sequence")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Sequence.';
                Visible = false;
            }
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
                Editable = false;
                Visible = false;
            }
        }

        addafter("Bin Code")
        {
            field("Zone for Picking"; Rec."BET FN Zone For Picking")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Zone for Picking.';
                Editable = false;
                Visible = false;
            }
        }

        addafter("Shelf No.")
        {
            field("Sales Order Outst. Qty."; Rec."BET FN Sales Order Outstd Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the outstanding quantity of the sales order.';
                Visible = false;
            }
        }

        addafter("Qty. Picked (Base)")
        {
            field("Quantity for manual Package"; Rec."BET FN Quantity For Manual Pkg")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity for a manually created package.';
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Quantity in Package"; Rec."BET FN Quantity In Package")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity that is already in a package.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Unit Price"; Rec."BET FN Unit Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Price.';
            }
            field("Line Discount %"; Rec."BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field("Inv. Discount Amount"; Rec."BET FN Invoice Discount Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Inv. Discount Amount.';
            }
            field(Amount; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("Amount (LCY)"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("Amount Qty. to Ship"; Rec."BET FN Amount Quantity To Ship")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount of the quantity that will be shipped.';
            }
            field("Amount (LCY) Qty. to Ship"; Rec."BET FN Amount LCY Qty To Shp")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY) of the quantity that will be shipped.';
            }
            field("Line Discount Amount"; Rec."BET FN Line Discount Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount Amount.';
            }
            field("Line Amount"; Rec."BET FN Line Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Amount.';
            }
            field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
            }
            field("VAT Clause Code"; Rec."BET FN VAT Clause Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the VAT Clause Code.';
            }
            field("Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
            field("Currency Code Sug. Ret. Price"; Rec."BET FN Curr Code Sugd Ret Pr")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code of the Suggested Retail Price.';
            }
            field("Customer Price Group"; Rec."BET FN Customer Price Group")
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
            action("BET FN &Bin Content List Picking Zone")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Bin Content" = R;
                Caption = '&Bin Contents List Picking Zone';
                Tooltip = '&Bin Contents List Picking Zone';
                Image = BinContent;

                trigger OnAction()
                var
                    BinContentFunctions_LC: Codeunit "BET FN Bin Content Functions";
                begin
                    BinContentFunctions_LC.ShowBinContentsForZone_FN(Rec."Location Code", Rec."Item No.", Rec."Variant Code");
                end;
            }
        }
    }
}

//#pragma implicitwith restore
