/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079490 "BET FN IN INVOIC Subpage"
{

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN INVOIC Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN IN INVOIC Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Purch. Rcpt. No. (int.)"; Rec."Purch. Rcpt. No. (int.)")
                {
                    Editable = false;
                }
                field("Purch. Rcpt. Line No. (int.)"; Rec."Purch. Rcpt. Line No. (int.)")
                {
                    Editable = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Visible = false;
                }
                field("Tariff No."; Rec."Tariff No.")
                {
                    Visible = false;
                }
                field("Product Group Code"; Rec."Product Group Code")
                {
                    Visible = false;
                }
                field("Invoiced Quantity"; Rec."Invoiced Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Visible = false;
                }
                field("Not Invoiced Quantity"; Rec."Not Invoiced Quantity")
                {
                    Visible = false;
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    Visible = false;
                }
                field("Origin Country Code"; Rec."Origin Country Code")
                {
                    Visible = false;
                }
                field("Tariff Regulation Type"; Rec."Tariff Regulation Type")
                {
                    Visible = false;
                }
                field("Discount Code"; Rec."Discount Code")
                {
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                }
                field("Gross Price"; Rec."Gross Price")
                {
                    Visible = false;
                }
                field("Line Amount excl. Charge"; Rec."Line Amount excl. Charge")
                {
                    Visible = false;
                }
                field("Line Amount incl. Charge"; Rec."Line Amount incl. Charge")
                {
                    Visible = false;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    Visible = false;
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    Visible = false;
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    Visible = false;
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    Visible = false;
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    Visible = false;
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    Visible = false;
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    Visible = false;
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    Visible = false;
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    Visible = false;
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    Visible = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    Visible = false;
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    Visible = false;
                }
                field("VAT %"; Rec."VAT %")
                {
                    Visible = false;
                }
                field("Performance Date"; Rec."Performance Date")
                {
                    Visible = false;
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    Visible = false;
                }
                field("Purchase Order Date"; Rec."Purchase Order Date")
                {
                    Visible = false;
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                    Visible = false;
                }
                field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
                {
                    Visible = false;
                }
                field("Warehouse Receipt Report No."; Rec."Warehouse Receipt Report No.")
                {
                    Visible = false;
                }
                field("Warehouse Receipt Report Date"; Rec."Warehouse Receipt Report Date")
                {
                    Visible = false;
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    Visible = false;
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    Visible = false;
                }
                field("Delivery Report No."; Rec."Delivery Report No.")
                {
                    Visible = false;
                }
                field("Delivery Report Date"; Rec."Delivery Report Date")
                {
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Visible = false;
                }
                field("Assortment Classification"; Rec."Assortment Classification")
                {
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Visible = false;
                }
                field("Promotion Item"; Rec."Promotion Item")
                {
                    Visible = false;
                }
                field("Sign Invoicing Unit"; Rec."Sign Invoicing Unit")
                {
                    Visible = false;
                }
                field("Sign Invoiced Consumer Unit"; Rec."Sign Invoiced Consumer Unit")
                {
                    Visible = false;
                }
                field("Size Description"; Rec."Size Description")
                {
                    Visible = false;
                }
                field("Delivered Amount"; Rec."Delivered Amount")
                {
                    Visible = false;
                }
                field("Recommended Retail Price"; Rec."Recommended Retail Price")
                {
                    Visible = false;
                }
                field("Free Text"; Rec."Free Text")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Fun&ction")
            {
                Caption = 'Function';
                action(SetIgnoreLine)
                {
                    Caption = 'Set ignore Line (Selection)';
                    ToolTip = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
                        ININVOICMgt_LT: Codeunit "BET FN IN INVOIC Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ININVOICLine_LT);
                        ININVOICMgt_LT.SetIgnoreLine(ININVOICLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action(ResetIgnoreLine)
                {
                    Caption = 'Reset ignore Line (Selection)';
                    ToolTip = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
                        ININVOICMgt_LT: Codeunit "BET FN IN INVOIC Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ININVOICLine_LT);
                        ININVOICMgt_LT.SetIgnoreLine(ININVOICLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    Caption = 'EAN Codes';
                    ToolTip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = page "BET FN EAN List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)");
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTINs. Switch to the new action immediately.';
                    ObsoleteTag = '26.3';
                }
                action(GTINs)
                {
                    ApplicationArea = All;
                    Caption = 'GTINs', Locked = true;
                    ToolTip = 'Open the list of GTIN Codes.';
                    Image = ListPage;
                    RunObject = page "Item Reference List";
                    RunPageLink = "Item No." = field("Item No. (internal)"),
                                  "Variant Code" = field("Variant Code (internal)"),
                                  "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN");
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    ToolTip = 'Posted Purchase Receipts';
                    Image = PostedReceipts;
                    RunObject = page "Posted Purchase Receipts";
                    RunPageLink = "Vendor Shipment No." = field("Delivery Receipt No.");
                }
            }
        }
    }
}