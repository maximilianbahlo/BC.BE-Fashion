page 5079479 "IN ORDRSP Subform"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout / Aktionen SetIgnoreLine

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "IN ORDRSP Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; "Ignore Line")
                {
                }
                field("Has Error"; "Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; "Error Text")
                {
                    Editable = false;
                }
                field("EAN (internal)"; "EAN (internal)")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Order Quantity (internal)"; "Order Quantity (internal)")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Location Name (int.)"; "Location Name (int.)")
                {
                }
                field("Shipment Date from (internal)"; "Shipment Date from (internal)")
                {
                }
                field("Shipment Date to (internal)"; "Shipment Date to (internal)")
                {
                }
                field("Net Price (internal)"; "Net Price (internal)")
                {
                }
                field("Net Price (LCY) (internal)"; "Net Price (LCY) (internal)")
                {
                }
                field("Gr. Sales Price (internal)"; "Gr. Sales Price (internal)")
                {
                }
                field("Suggested Retail Price (int.)"; "Suggested Retail Price (int.)")
                {
                }
                field("Purchase Order No."; "Purchase Order No.")
                {
                }
                field("Purchase Order Line No."; "Purchase Order Line No.")
                {
                }
                field("Customer Order No. (int.)"; "Customer Order No. (int.)")
                {
                }
                field("Record Key"; "Record Key")
                {
                    Editable = false;
                }
                field("Order Response No."; "Order Response No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; "Message Function Code")
                {
                    Visible = false;
                }
                field("Order Response Date"; "Order Response Date")
                {
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("Mobi Order No."; "Mobi Order No.")
                {
                    Visible = false;
                }
                field("Customer Order No."; "Customer Order No.")
                {
                }
                field("Shipment Date from"; "Shipment Date from")
                {
                }
                field("Shipment Date to"; "Shipment Date to")
                {
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                    Caption = 'GLN Customer';
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                    Visible = false;
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                    Visible = false;
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Price Catalog Code"; "Price Catalog Code")
                {
                    Visible = false;
                }
                field("Position No."; "Position No.")
                {
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
                {
                    Visible = false;
                }
                field("Activity Type"; "Activity Type")
                {
                    Visible = false;
                }
                field(EAN; EAN)
                {
                }
                field("Origin EAN"; "Origin EAN")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    Visible = false;
                }
                field("Order Quantity"; "Order Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Quantity Difference"; "Quantity Difference")
                {
                    Visible = false;
                }
                field("Qty. Difference Reason Code"; "Qty. Difference Reason Code")
                {
                    Visible = false;
                }
                field("Changing Reason Code"; "Changing Reason Code")
                {
                    Visible = false;
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                }
                field("Cancelling Reason Code"; "Cancelling Reason Code")
                {
                    Visible = false;
                }
                field("GLN Branch"; "GLN Branch")
                {
                }
                field("Miscellaneous Text"; "Miscellaneous Text")
                {
                    Visible = false;
                }
                field("Price Base"; "Price Base")
                {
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
                    Caption = 'Set ignore Line (Selection)';
                    Image = Approve;

                    trigger OnAction()
                    var
                        INORDRSPLine_LT: Record "IN ORDRSP Line";
                        INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
                    begin
                        // beterna BL 30.07.2018
                        CurrPage.SetSelectionFilter(INORDRSPLine_LT);
                        INORDRSPMgt_LC.SetIgnoreLine(INORDRSPLine_LT, true);
                        CurrPage.Update(false);
                    end;
                }
                action(ResetIgnoreLine)
                {
                    Caption = 'Reset ignore Line (Selection)';
                    Image = UnApply;

                    trigger OnAction()
                    var
                        INORDRSPLine_LT: Record "IN ORDRSP Line";
                        INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
                    begin
                        // beterna BL 30.07.2018
                        CurrPage.SetSelectionFilter(INORDRSPLine_LT);
                        INORDRSPMgt_LC.SetIgnoreLine(INORDRSPLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    Caption = 'EANs';
                    Image = ListPage;
                    RunObject = Page "EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
            }
        }
    }
}

