#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079479 "BET FN IN ORDRSP Subpage"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout / Aktionen SetIgnoreLine

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN ORDRSP Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                    Editable = false;
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN (internal).';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code (internal).';
                }
                field("Order Quantity (internal)"; Rec."Order Quantity (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity (internal).';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name (internal).';
                }
                field("Shipment Date from (internal)"; Rec."Shipment Date from (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date from (internal).';
                }
                field("Shipment Date to (internal)"; Rec."Shipment Date to (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date to (internal).';
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price (internal).';
                }
                field("Net Price (LCY) (internal)"; Rec."Net Price (LCY) (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price (LCY) (internal).';
                }
                field("Gr. Sales Price (internal)"; Rec."Gr. Sales Price (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gr. Sales Price (internal).';
                }
                field("Suggested Retail Price (int.)"; Rec."Suggested Retail Price (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price (internal).';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order No.';
                }
                field("Purchase Order Line No."; Rec."Purchase Order Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order Line No.';
                }
                field("Customer Order No. (int.)"; Rec."Customer Order No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No. (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                    Editable = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                    Visible = false;
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response Date.';
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                }
                field("Mobi Order No."; Rec."Mobi Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mobi Order No.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Shipment Date from"; Rec."Shipment Date from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date from.';
                }
                field("Shipment Date to"; Rec."Shipment Date to")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date to.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                    Caption = 'GLN Customer';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                    Visible = false;
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoice recipient.';
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Catalog Code.';
                    Visible = false;
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Flag Main-/Sub Item.';
                    Visible = false;
                }
                field("Activity Type"; Rec."Activity Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activity Type.';
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Origin EAN"; Rec."Origin EAN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Visible = false;
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Difference.';
                    Visible = false;
                }
                field("Qty. Difference Reason Code"; Rec."Qty. Difference Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Difference Reason Code.';
                    Visible = false;
                }
                field("Changing Reason Code"; Rec."Changing Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Changing Reason Code.';
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Price.';
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested Retail Price.';
                }
                field("Cancelling Reason Code"; Rec."Cancelling Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancelling Reason Code.';
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Branch.';
                }
                field("Miscellaneous Text"; Rec."Miscellaneous Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Miscellaneous Text.';
                    Visible = false;
                }
                field("Price Base"; Rec."Price Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Base.';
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
                        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    begin
                        // beterna BL 30.07.2018
                        CurrPage.SetSelectionFilter(INORDRSPLine_LT);
                        INORDRSPMgt_LC.SetIgnoreLine(INORDRSPLine_LT, true);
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
                        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    begin
                        // beterna BL 30.07.2018
                        CurrPage.SetSelectionFilter(INORDRSPLine_LT);
                        INORDRSPMgt_LC.SetIgnoreLine(INORDRSPLine_LT, false);
                        CurrPage.Update(false);
                    end;
                }
                action(EANs)
                {
                    ApplicationArea = All;
                    Caption = 'EAN Codes';
                    Tooltip = 'Open the list of EAN Codes.';
                    Image = ListPage;
                    RunObject = Page "BET FN EAN List";
                    RunPageLink = "Item No." = FIELD("Item No. (internal)"),
                                  "Variant Code" = FIELD("Variant Code (internal)");
                }
            }
        }
    }
}
#endif