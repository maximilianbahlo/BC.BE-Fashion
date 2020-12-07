/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079422 "BET FN OUT INVOIC Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT INVOIC Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Flag Main-/Sub Item.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Tariff No."; "Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                }
                field("Product Group Code"; "Product Group Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code.';
                }
                field("Invoiced Quantity"; "Invoiced Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoiced Quantity.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Not Invoiced Quantity"; "Not Invoiced Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Invoiced Quantity.';
                }
                field("Net Weight"; "Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Country Code.';
                }
                field("Tariff Regulation Type"; "Tariff Regulation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff Regulation Type.';
                }
                field("Discount Code"; "Discount Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Code.';
                }
                field("Net Price"; "Net Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price.';
                }
                field("Gross Price"; "Gross Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Price.';
                }
                field("Line Amount excl. Charge"; "Line Amount excl. Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount excl. Charge.';
                }
                field("Line Amount incl. Charge"; "Line Amount incl. Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount incl. Charge.';
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; "Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Charge Sign 1"; "Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                }
                field("Charge % 1"; "Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 2.';
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 2.';
                }
                field("Charge % 2"; "Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                }
                field("Charge % 3"; "Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                }
                field("Order Response No."; "Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                }
                field("VAT %"; "VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                }
                field("Performance Date"; "Performance Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Performance Date.';
                }
                field("Salesreport No."; "Salesreport No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesreport No.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Answer Date"; "Answer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Answer Date.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("RECADV No."; "RECADV No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RECADV No.';
                }
                field("RECADV Date"; "RECADV Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RECADV Date.';
                }
                field("INVRPT No."; "INVRPT No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT No.';
                }
                field("INVRPT Date"; "INVRPT Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Date.';
                }
                field("DESADV No."; "DESADV No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV No.';
                }
                field("DESADV Date"; "DESADV Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV Date.';
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Assortment Classification"; "Assortment Classification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assortment Classification.';
                }
                field("Charge No."; "Charge No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge No.';
                }
                field("Campaign Item"; "Campaign Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign Item.';
                }
                field("Invoice Unit of Measure"; "Invoice Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice Unit of Measure.';
                }
                field("Consumption Unit of Measure"; "Consumption Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumption Unit of Measure.';
                }
                field("Size Description"; "Size Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Description.';
                }
                field("Quantity Shipped"; "Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipped Quantity.';
                }
                field("Recommended Sales Price"; "Recommended Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recommended Sales Price.';
                }
                field("Free Text"; "Free Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Text.';
                }
                field("Order Position No."; "Order Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Position No.';
                }
            }
        }
    }

    actions
    {
    }
}

