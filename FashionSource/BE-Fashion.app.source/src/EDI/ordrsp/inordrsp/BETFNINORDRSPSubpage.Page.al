/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079479 "BET FN IN ORDRSP Subpage"
{

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN ORDRSP Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN IN ORDRSP Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    Editable = false;
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                }
                field("Order Quantity (internal)"; Rec."Order Quantity (internal)")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                }
                field("Shipment Date from (internal)"; Rec."Shipment Date from (internal)")
                {
                }
                field("Shipment Date to (internal)"; Rec."Shipment Date to (internal)")
                {
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                }
                field("Net Price (LCY) (internal)"; Rec."Net Price (LCY) (internal)")
                {
                }
                field("Gr. Sales Price (internal)"; Rec."Gr. Sales Price (internal)")
                {
                }
                field("Suggested Retail Price (int.)"; Rec."Suggested Retail Price (int.)")
                {
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                }
                field("Purchase Order Line No."; Rec."Purchase Order Line No.")
                {
                }
                field("Customer Order No. (int.)"; Rec."Customer Order No. (int.)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                    Editable = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    Visible = false;
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                }
                field("Mobi Order No."; Rec."Mobi Order No.")
                {
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                }
                field("Shipment Date from"; Rec."Shipment Date from")
                {
                }
                field("Shipment Date to"; Rec."Shipment Date to")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    Caption = 'GLN Customer';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    Visible = false;
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    Visible = false;
                }
                field("Position No."; Rec."Position No.")
                {
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    Visible = false;
                }
                field("Activity Type"; Rec."Activity Type")
                {
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                }
                field("Origin EAN"; Rec."Origin EAN")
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
                field("Order Quantity"; Rec."Order Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Visible = false;
                }
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                    Visible = false;
                }
                field("Qty. Difference Reason Code"; Rec."Qty. Difference Reason Code")
                {
                    Visible = false;
                }
                field("Changing Reason Code"; Rec."Changing Reason Code")
                {
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                }
                field("Cancelling Reason Code"; Rec."Cancelling Reason Code")
                {
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                }
                field("Miscellaneous Text"; Rec."Miscellaneous Text")
                {
                    Visible = false;
                }
                field("Price Base"; Rec."Price Base")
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
                        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INORDRSPLine_LT);
                        INORDRSPMgt_LC.SetIgnoreLine(INORDRSPLine_LT, true);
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
                        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    begin
                        CurrPage.SetSelectionFilter(INORDRSPLine_LT);
                        INORDRSPMgt_LC.SetIgnoreLine(INORDRSPLine_LT, false);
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
            }
        }
    }
}