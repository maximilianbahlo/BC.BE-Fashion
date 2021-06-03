#if ONPREM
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
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Flag Main-/Sub Item.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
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
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code.';
                }
                field("Invoiced Quantity"; Rec."Invoiced Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoiced Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Not Invoiced Quantity"; Rec."Not Invoiced Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Invoiced Quantity.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Country Code.';
                }
                field("Tariff Regulation Type"; Rec."Tariff Regulation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff Regulation Type.';
                }
                field("Discount Code"; Rec."Discount Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Code.';
                }
                field("Net Price"; Rec."Net Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price.';
                }
                field("Gross Price"; Rec."Gross Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Price.';
                }
                field("Line Amount excl. Charge"; Rec."Line Amount excl. Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount excl. Charge.';
                }
                field("Line Amount incl. Charge"; Rec."Line Amount incl. Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount incl. Charge.';
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 2.';
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 2.';
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                }
                field("Performance Date"; Rec."Performance Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Performance Date.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesreport No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Answer Date"; Rec."Answer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Answer Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("RECADV No."; Rec."RECADV No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RECADV No.';
                }
                field("RECADV Date"; Rec."RECADV Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RECADV Date.';
                }
                field("INVRPT No."; Rec."INVRPT No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT No.';
                }
                field("INVRPT Date"; Rec."INVRPT Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVRPT Date.';
                }
                field("DESADV No."; Rec."DESADV No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV No.';
                }
                field("DESADV Date"; Rec."DESADV Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DESADV Date.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assortment Classification.';
                }
                field("Charge No."; Rec."Charge No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge No.';
                }
                field("Campaign Item"; Rec."Campaign Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign Item.';
                }
                field("Invoice Unit of Measure"; Rec."Invoice Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice Unit of Measure.';
                }
                field("Consumption Unit of Measure"; Rec."Consumption Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumption Unit of Measure.';
                }
                field("Size Description"; Rec."Size Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Description.';
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipped Quantity.';
                }
                field("Recommended Sales Price"; Rec."Recommended Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recommended Sales Price.';
                }
                field("Free Text"; Rec."Free Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Text.';
                }
                field("Order Position No."; Rec."Order Position No.")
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
#endif