/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079492 "BET FN IN INVOIC Lines"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'IN INVOIC Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVOIC Line";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                    ToolTip = 'Specifies the Quantity Difference.';
                    BlankZero = true;
                }
                field("Amount Difference"; Rec."Amount Difference")
                {
                    ToolTip = 'Specifies the Amount Difference.';
                    BlankZero = true;
                }
                field("Invoiced Quantity (internal)"; Rec."Invoiced Quantity (internal)")
                {
                    ToolTip = 'Specifies the Invoiced Quantity (internal).';
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                    ToolTip = 'Specifies the Net Price (internal).';
                }
                field("Gross Price (internal)"; Rec."Gross Price (internal)")
                {
                    ToolTip = 'Specifies the Gross Price (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ToolTip = 'Specifies the Flag Main-/Sub Item.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ToolTip = 'Specifies the Tariff No.';
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ToolTip = 'Specifies the Product Group Code.';
                }
                field("Invoiced Quantity"; Rec."Invoiced Quantity")
                {
                    ToolTip = 'Specifies the Invoiced Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                }
                field("Not Invoiced Quantity"; Rec."Not Invoiced Quantity")
                {
                    ToolTip = 'Specifies the Not Invoiced Quantity.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the Net Weight.';
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    ToolTip = 'Specifies the Origin Country Code.';
                }
                field("Tariff Regulation Type"; Rec."Tariff Regulation Type")
                {
                    ToolTip = 'Specifies the Tariff Regulation Type.';
                }
                field("Discount Code"; Rec."Discount Code")
                {
                    ToolTip = 'Specifies the Discount Code.';
                }
                field("Net Price"; Rec."Net Price")
                {
                    ToolTip = 'Specifies the Net Price.';
                }
                field("Gross Price"; Rec."Gross Price")
                {
                    ToolTip = 'Specifies the Gross Price.';
                }
                field("Line Amount excl. Charge"; Rec."Line Amount excl. Charge")
                {
                    ToolTip = 'Specifies the Line Amount excl. Charge.';
                }
                field("Line Amount incl. Charge"; Rec."Line Amount incl. Charge")
                {
                    ToolTip = 'Specifies the Line Amount incl. Charge.';
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ToolTip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ToolTip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 1.';
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ToolTip = 'Specifies the Charge % 1.';
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    ToolTip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    ToolTip = 'Specifies the Charge Sign 2.';
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 2.';
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ToolTip = 'Specifies the Charge % 2.';
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ToolTip = 'Specifies the Charge Amount 2.';
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ToolTip = 'Specifies the Charge Sign 3.';
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 3.';
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ToolTip = 'Specifies the Charge % 3.';
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ToolTip = 'Specifies the Charge Amount 3.';
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ToolTip = 'Specifies the Order Response No.';
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ToolTip = 'Specifies the Vendor Order No.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    ToolTip = 'Specifies the VAT %.';
                }
                field("Performance Date"; Rec."Performance Date")
                {
                    ToolTip = 'Specifies the Performance Date.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ToolTip = 'Specifies the Salesreport No.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("Purchase Order Date"; Rec."Purchase Order Date")
                {
                    ToolTip = 'Specifies the Purchase Order Date.';
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                    ToolTip = 'Specifies the Order Response Date.';
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    ToolTip = 'Specifies the Delivery Receipt Date.';
                }
                field("Warehouse Receipt Report No."; Rec."Warehouse Receipt Report No.")
                {
                    ToolTip = 'Specifies the Warehouse Receipt Report No.';
                }
                field("Warehouse Receipt Report Date"; Rec."Warehouse Receipt Report Date")
                {
                    ToolTip = 'Specifies the Warehouse Receipt Report Date.';
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ToolTip = 'Specifies the Inventory Report No.';
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ToolTip = 'Specifies the Inventory Report Date.';
                }
                field("Delivery Report No."; Rec."Delivery Report No.")
                {
                    ToolTip = 'Specifies the Delivery Report No.';
                }
                field("Delivery Report Date"; Rec."Delivery Report Date")
                {
                    ToolTip = 'Specifies the Delivery Report Date.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                    ToolTip = 'Specifies the Assortment Classification.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                }
                field("Promotion Item"; Rec."Promotion Item")
                {
                    ToolTip = 'Specifies the Promotion Item.';
                }
                field("Sign Invoicing Unit"; Rec."Sign Invoicing Unit")
                {
                    ToolTip = 'Specifies the Sign Invoicing Unit.';
                }
                field("Sign Invoiced Consumer Unit"; Rec."Sign Invoiced Consumer Unit")
                {
                    ToolTip = 'Specifies the Sign Invoiced Consumer Unit.';
                }
                field("Size Description"; Rec."Size Description")
                {
                    ToolTip = 'Specifies the Size Description.';
                }
                field("Delivered Amount"; Rec."Delivered Amount")
                {
                    ToolTip = 'Specifies the Delivered Amount.';
                }
                field("Recommended Retail Price"; Rec."Recommended Retail Price")
                {
                    ToolTip = 'Specifies the Recommended Retail Price.';
                }
                field("Free Text"; Rec."Free Text")
                {
                    ToolTip = 'Specifies the Free Text.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}