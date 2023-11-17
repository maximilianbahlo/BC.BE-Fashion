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

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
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
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("Answer Date"; Rec."Answer Date")
                {
                    ToolTip = 'Specifies the Answer Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("RECADV No."; Rec."RECADV No.")
                {
                    ToolTip = 'Specifies the RECADV No.';
                }
                field("RECADV Date"; Rec."RECADV Date")
                {
                    ToolTip = 'Specifies the RECADV Date.';
                }
                field("INVRPT No."; Rec."INVRPT No.")
                {
                    ToolTip = 'Specifies the INVRPT No.';
                }
                field("INVRPT Date"; Rec."INVRPT Date")
                {
                    ToolTip = 'Specifies the INVRPT Date.';
                }
                field("DESADV No."; Rec."DESADV No.")
                {
                    ToolTip = 'Specifies the DESADV No.';
                }
                field("DESADV Date"; Rec."DESADV Date")
                {
                    ToolTip = 'Specifies the DESADV Date.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                    ToolTip = 'Specifies the Assortment Classification.';
                }
                field("Charge No."; Rec."Charge No.")
                {
                    ToolTip = 'Specifies the Charge No.';
                }
                field("Campaign Item"; Rec."Campaign Item")
                {
                    ToolTip = 'Specifies the Campaign Item.';
                }
                field("Invoice Unit of Measure"; Rec."Invoice Unit of Measure")
                {
                    ToolTip = 'Specifies the Invoice Unit of Measure.';
                }
                field("Consumption Unit of Measure"; Rec."Consumption Unit of Measure")
                {
                    ToolTip = 'Specifies the Consumption Unit of Measure.';
                }
                field("Size Description"; Rec."Size Description")
                {
                    ToolTip = 'Specifies the Size Description.';
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ToolTip = 'Specifies the Shipped Quantity.';
                }
                field("Recommended Sales Price"; Rec."Recommended Sales Price")
                {
                    ToolTip = 'Specifies the Recommended Sales Price.';
                }
                field("Free Text"; Rec."Free Text")
                {
                    ToolTip = 'Specifies the Free Text.';
                }
                field("Order Position No."; Rec."Order Position No.")
                {
                    ToolTip = 'Specifies the Order Position No.';
                }
            }
        }
    }

    actions
    {
    }
}