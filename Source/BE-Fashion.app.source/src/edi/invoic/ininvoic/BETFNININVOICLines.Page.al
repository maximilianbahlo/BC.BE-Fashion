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
                    BlankZero = true;
                }
                field("Amount Difference"; Rec."Amount Difference")
                {
                    BlankZero = true;
                }
                field("Invoiced Quantity (internal)"; Rec."Invoiced Quantity (internal)")
                {
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                }
                field("Gross Price (internal)"; Rec."Gross Price (internal)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                }
                field("Invoiced Quantity"; Rec."Invoiced Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Not Invoiced Quantity"; Rec."Not Invoiced Quantity")
                {
                }
                field("Net Weight"; Rec."Net Weight")
                {
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                }
                field("Tariff Regulation Type"; Rec."Tariff Regulation Type")
                {
                }
                field("Discount Code"; Rec."Discount Code")
                {
                }
                field("Net Price"; Rec."Net Price")
                {
                }
                field("Gross Price"; Rec."Gross Price")
                {
                }
                field("Line Amount excl. Charge"; Rec."Line Amount excl. Charge")
                {
                }
                field("Line Amount incl. Charge"; Rec."Line Amount incl. Charge")
                {
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                }
                field("VAT %"; Rec."VAT %")
                {
                }
                field("Performance Date"; Rec."Performance Date")
                {
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("Purchase Order Date"; Rec."Purchase Order Date")
                {
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                }
                field("Warehouse Receipt Report No."; Rec."Warehouse Receipt Report No.")
                {
                }
                field("Warehouse Receipt Report Date"; Rec."Warehouse Receipt Report Date")
                {
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                }
                field("Delivery Report No."; Rec."Delivery Report No.")
                {
                }
                field("Delivery Report Date"; Rec."Delivery Report Date")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                }
                field("Lot No."; Rec."Lot No.")
                {
                }
                field("Promotion Item"; Rec."Promotion Item")
                {
                }
                field("Sign Invoicing Unit"; Rec."Sign Invoicing Unit")
                {
                }
                field("Sign Invoiced Consumer Unit"; Rec."Sign Invoiced Consumer Unit")
                {
                }
                field("Size Description"; Rec."Size Description")
                {
                }
                field("Delivered Amount"; Rec."Delivered Amount")
                {
                }
                field("Recommended Retail Price"; Rec."Recommended Retail Price")
                {
                }
                field("Free Text"; Rec."Free Text")
                {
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