/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079490 "BET FN IN INVOIC Subpage"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062
    // beterna BL 10.05.2017 : Page nicht editierbar
    // beterna BL 30.07.2018 : Aktionen "Zeile ignorieren"

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN INVOIC Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Purch. Rcpt. No. (int.)"; "Purch. Rcpt. No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Rcpt. No. (internal).';
                    Editable = false;
                }
                field("Purch. Rcpt. Line No. (int.)"; "Purch. Rcpt. Line No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Rcpt. Line No. (internal).';
                    Editable = false;
                }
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
                    Visible = false;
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
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff No.';
                    Visible = false;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Group Code.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Not Invoiced Quantity"; "Not Invoiced Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Invoiced Quantity.';
                    Visible = false;
                }
                field("Net Weight"; "Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Country Code.';
                    Visible = false;
                }
                field("Tariff Regulation Type"; "Tariff Regulation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tariff Regulation Type.';
                    Visible = false;
                }
                field("Discount Code"; "Discount Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Code.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Line Amount excl. Charge"; "Line Amount excl. Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount excl. Charge.';
                    Visible = false;
                }
                field("Line Amount incl. Charge"; "Line Amount incl. Charge")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount incl. Charge.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Charge Sign 1"; "Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                    Visible = false;
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                    Visible = false;
                }
                field("Charge % 1"; "Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                    Visible = false;
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 1.';
                    Visible = false;
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 2.';
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 2.';
                    Visible = false;
                }
                field("Charge % 2"; "Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                    Visible = false;
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                    Visible = false;
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                    Visible = false;
                }
                field("Charge % 3"; "Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                    Visible = false;
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                    Visible = false;
                }
                field("Order Response No."; "Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                    Visible = false;
                }
                field("VAT %"; "VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                    Visible = false;
                }
                field("Performance Date"; "Performance Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Performance Date.';
                    Visible = false;
                }
                field("Salesreport No."; "Salesreport No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesreport No.';
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Visible = false;
                }
                field("Purchase Order Date"; "Purchase Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order Date.';
                    Visible = false;
                }
                field("Order Response Date"; "Order Response Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response Date.';
                    Visible = false;
                }
                field("Delivery Receipt Date"; "Delivery Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date.';
                    Visible = false;
                }
                field("Warehouse Receipt Report No."; "Warehouse Receipt Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Receipt Report No.';
                    Visible = false;
                }
                field("Warehouse Receipt Report Date"; "Warehouse Receipt Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Receipt Report Date.';
                    Visible = false;
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                    Visible = false;
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                    Visible = false;
                }
                field("Delivery Report No."; "Delivery Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Report No.';
                    Visible = false;
                }
                field("Delivery Report Date"; "Delivery Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Report Date.';
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Assortment Classification"; "Assortment Classification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assortment Classification.';
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot No.';
                    Visible = false;
                }
                field("Promotion Item"; "Promotion Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Promotion Item.';
                    Visible = false;
                }
                field("Sign Invoicing Unit"; "Sign Invoicing Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sign Invoicing Unit.';
                    Visible = false;
                }
                field("Sign Invoiced Consumer Unit"; "Sign Invoiced Consumer Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sign Invoiced Consumer Unit.';
                    Visible = false;
                }
                field("Size Description"; "Size Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Description.';
                    Visible = false;
                }
                field("Delivered Amount"; "Delivered Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivered Amount.';
                    Visible = false;
                }
                field("Recommended Retail Price"; "Recommended Retail Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recommended Retail Price.';
                    Visible = false;
                }
                field("Free Text"; "Free Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Text.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Fun&ction")
            {
                Caption = 'Fun&ction';
                action(SetIgnoreLine)
                {
                    ApplicationArea = All;
                    Caption = 'Set ignore Line (Selection)';
                    Tooltip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
                        ININVOICMgt_LT: Codeunit "BET FN IN INVOIC Mgt";
                    begin
                        // beterna BL 30.07.2018
                        CurrPage.SetSelectionFilter(ININVOICLine_LT);
                        ININVOICMgt_LT.SetIgnoreLine(ININVOICLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action(ResetIgnoreLine)
                {
                    ApplicationArea = All;
                    Caption = 'Reset ignore Line (Selection)';
                    Tooltip = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
                        ININVOICMgt_LT: Codeunit "BET FN IN INVOIC Mgt";
                    begin
                        // beterna BL 30.07.2018
                        CurrPage.SetSelectionFilter(ININVOICLine_LT);
                        ININVOICMgt_LT.SetIgnoreLine(ININVOICLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    ApplicationArea = All;
                    Caption = 'EANs';
                    Tooltip = 'EANs';
                    Image = ListPage;
                    RunObject = Page "BET FN EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    Tooltip = 'Posted Purchase Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "Vendor Shipment No." = FIELD("Delivery Receipt No.");
                }
            }
        }
    }
}

