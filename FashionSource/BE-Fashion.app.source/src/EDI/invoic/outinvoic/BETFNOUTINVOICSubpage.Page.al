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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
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
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("Answer Date"; Rec."Answer Date")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("RECADV No."; Rec."RECADV No.")
                {
                }
                field("RECADV Date"; Rec."RECADV Date")
                {
                }
                field("INVRPT No."; Rec."INVRPT No.")
                {
                }
                field("INVRPT Date"; Rec."INVRPT Date")
                {
                }
                field("DESADV No."; Rec."DESADV No.")
                {
                }
                field("DESADV Date"; Rec."DESADV Date")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                }
                field("Charge No."; Rec."Charge No.")
                {
                }
                field("Campaign Item"; Rec."Campaign Item")
                {
                }
                field("Invoice Unit of Measure"; Rec."Invoice Unit of Measure")
                {
                }
                field("Consumption Unit of Measure"; Rec."Consumption Unit of Measure")
                {
                }
                field("Size Description"; Rec."Size Description")
                {
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                }
                field("Recommended Sales Price"; Rec."Recommended Sales Price")
                {
                }
                field("Free Text"; Rec."Free Text")
                {
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}