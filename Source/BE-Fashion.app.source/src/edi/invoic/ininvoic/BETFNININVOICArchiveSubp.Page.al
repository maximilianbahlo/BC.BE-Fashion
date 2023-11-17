/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079436 "BET FN IN INVOIC Archive Subp"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN INVOIC Line Archive";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Date Archived"; Rec."Date Archived")
                {
                    ToolTip = 'Specifies the Archive Date.';
                }
                field("Time Archived"; Rec."Time Archived")
                {
                    ToolTip = 'Specifies the Archive Time.';
                }
                field("Archived By"; Rec."Archived By")
                {
                    ToolTip = 'Specifies the user that has archived the document.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the Version No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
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
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ToolTip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    ToolTip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    ToolTip = 'Specifies the Product Group Code.';
                    Visible = false;
                }
                field("Invoiced Quantity"; Rec."Invoiced Quantity")
                {
                    ToolTip = 'Specifies the Invoiced Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Not Invoiced Quantity"; Rec."Not Invoiced Quantity")
                {
                    ToolTip = 'Specifies the Not Invoiced Quantity.';
                    Visible = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    ToolTip = 'Specifies the Origin Country Code.';
                    Visible = false;
                }
                field("Tariff Regulation Type"; Rec."Tariff Regulation Type")
                {
                    ToolTip = 'Specifies the Tariff Regulation Type.';
                    Visible = false;
                }
                field("Discount Code"; Rec."Discount Code")
                {
                    ToolTip = 'Specifies the Discount Code.';
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                    ToolTip = 'Specifies the Net Price.';
                }
                field("Gross Price"; Rec."Gross Price")
                {
                    ToolTip = 'Specifies the Gross Price.';
                    Visible = false;
                }
                field("Line Amount excl. Charge"; Rec."Line Amount excl. Charge")
                {
                    ToolTip = 'Specifies the Line Amount excl. Charge.';
                    Visible = false;
                }
                field("Line Amount incl. Charge"; Rec."Line Amount incl. Charge")
                {
                    ToolTip = 'Specifies the Line Amount incl. Charge.';
                    Visible = false;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ToolTip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                    Visible = false;
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ToolTip = 'Specifies the Charge Sign 1.';
                    Visible = false;
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 1.';
                    Visible = false;
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ToolTip = 'Specifies the Charge % 1.';
                    Visible = false;
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    ToolTip = 'Specifies the Charge Amount 1.';
                    Visible = false;
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    ToolTip = 'Specifies the Charge Sign 2.';
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 2.';
                    Visible = false;
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ToolTip = 'Specifies the Charge % 2.';
                    Visible = false;
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ToolTip = 'Specifies the Charge Amount 2.';
                    Visible = false;
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ToolTip = 'Specifies the Charge Sign 3.';
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 3.';
                    Visible = false;
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ToolTip = 'Specifies the Charge % 3.';
                    Visible = false;
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ToolTip = 'Specifies the Charge Amount 3.';
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ToolTip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ToolTip = 'Specifies the Vendor Order No.';
                    Visible = false;
                }
                field("VAT %"; Rec."VAT %")
                {
                    ToolTip = 'Specifies the VAT %.';
                    Visible = false;
                }
                field("Performance Date"; Rec."Performance Date")
                {
                    ToolTip = 'Specifies the Performance Date.';
                    Visible = false;
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ToolTip = 'Specifies the Salesreport No.';
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                    Visible = false;
                }
                field("Purchase Order Date"; Rec."Purchase Order Date")
                {
                    ToolTip = 'Specifies the Purchase Order Date.';
                    Visible = false;
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                    ToolTip = 'Specifies the Order Response Date.';
                    Visible = false;
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    ToolTip = 'Specifies the Delivery Receipt Date.';
                    Visible = false;
                }
                field("Warehouse Receipt Report No."; Rec."Warehouse Receipt Report No.")
                {
                    ToolTip = 'Specifies the Warehouse Receipt Report No.';
                    Visible = false;
                }
                field("Warehouse Receipt Report Date"; Rec."Warehouse Receipt Report Date")
                {
                    ToolTip = 'Specifies the Warehouse Receipt Report Date.';
                    Visible = false;
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ToolTip = 'Specifies the Inventory Report No.';
                    Visible = false;
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ToolTip = 'Specifies the Inventory Report Date.';
                    Visible = false;
                }
                field("Delivery Report No."; Rec."Delivery Report No.")
                {
                    ToolTip = 'Specifies the Delivery Report No.';
                    Visible = false;
                }
                field("Delivery Report Date"; Rec."Delivery Report Date")
                {
                    ToolTip = 'Specifies the Delivery Report Date.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                    ToolTip = 'Specifies the Assortment Classification.';
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                    Visible = false;
                }
                field("Promotion Item"; Rec."Promotion Item")
                {
                    ToolTip = 'Specifies the Promotion Item.';
                    Visible = false;
                }
                field("Sign Invoicing Unit"; Rec."Sign Invoicing Unit")
                {
                    ToolTip = 'Specifies the Sign Invoicing Unit.';
                    Visible = false;
                }
                field("Sign Invoiced Consumer Unit"; Rec."Sign Invoiced Consumer Unit")
                {
                    ToolTip = 'Specifies the Sign Invoiced Consumer Unit.';
                    Visible = false;
                }
                field("Size Description"; Rec."Size Description")
                {
                    ToolTip = 'Specifies the Size Description.';
                    Visible = false;
                }
                field("Delivered Amount"; Rec."Delivered Amount")
                {
                    ToolTip = 'Specifies the Delivered Amount.';
                    Visible = false;
                }
                field("Recommended Retail Price"; Rec."Recommended Retail Price")
                {
                    ToolTip = 'Specifies the Recommended Retail Price.';
                    Visible = false;
                }
                field("Free Text"; Rec."Free Text")
                {
                    ToolTip = 'Specifies the Free Text.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}