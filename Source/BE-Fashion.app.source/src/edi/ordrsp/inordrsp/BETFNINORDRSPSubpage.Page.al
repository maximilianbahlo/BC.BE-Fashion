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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; Rec."Ignore Line")
                {
                    ToolTip = 'Specifies if line is ignored.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                    Editable = false;
                }
                field("EAN (internal)"; Rec."EAN (internal)")
                {
                    ToolTip = 'Specifies the EAN (internal).';
                }
                field("Item No. (internal)"; Rec."Item No. (internal)")
                {
                    ToolTip = 'Specifies the Item No. (internal).';
                }
                field("Variant Code (internal)"; Rec."Variant Code (internal)")
                {
                    ToolTip = 'Specifies the Variant Code (internal).';
                }
                field("Order Quantity (internal)"; Rec."Order Quantity (internal)")
                {
                    ToolTip = 'Specifies the Order Quantity (internal).';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Location Name (int.)"; Rec."Location Name (int.)")
                {
                    ToolTip = 'Specifies the Location Name (internal).';
                }
                field("Shipment Date from (internal)"; Rec."Shipment Date from (internal)")
                {
                    ToolTip = 'Specifies the Shipment Date from (internal).';
                }
                field("Shipment Date to (internal)"; Rec."Shipment Date to (internal)")
                {
                    ToolTip = 'Specifies the Shipment Date to (internal).';
                }
                field("Net Price (internal)"; Rec."Net Price (internal)")
                {
                    ToolTip = 'Specifies the Net Price (internal).';
                }
                field("Net Price (LCY) (internal)"; Rec."Net Price (LCY) (internal)")
                {
                    ToolTip = 'Specifies the Net Price (LCY) (internal).';
                }
                field("Gr. Sales Price (internal)"; Rec."Gr. Sales Price (internal)")
                {
                    ToolTip = 'Specifies the Gr. Sales Price (internal).';
                }
                field("Suggested Retail Price (int.)"; Rec."Suggested Retail Price (int.)")
                {
                    ToolTip = 'Specifies the Suggested Retail Price (internal).';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies the Purchase Order No.';
                }
                field("Purchase Order Line No."; Rec."Purchase Order Line No.")
                {
                    ToolTip = 'Specifies the Purchase Order Line No.';
                }
                field("Customer Order No. (int.)"; Rec."Customer Order No. (int.)")
                {
                    ToolTip = 'Specifies the Customer Order No. (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                    Editable = false;
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ToolTip = 'Specifies the Order Response No.';
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ToolTip = 'Specifies the Message Function Code.';
                    Visible = false;
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                    ToolTip = 'Specifies the Order Response Date.';
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ToolTip = 'Specifies the Vendor Order No.';
                }
                field("Mobi Order No."; Rec."Mobi Order No.")
                {
                    ToolTip = 'Specifies the Mobi Order No.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                }
                field("Shipment Date from"; Rec."Shipment Date from")
                {
                    ToolTip = 'Specifies the Shipment Date from.';
                }
                field("Shipment Date to"; Rec."Shipment Date to")
                {
                    ToolTip = 'Specifies the Shipment Date to.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                    Caption = 'GLN Customer';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ToolTip = 'Specifies the GLN of the consignee.';
                    Visible = false;
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ToolTip = 'Specifies the GLN of the invoice recipient.';
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ToolTip = 'Specifies the GLN of the invoicing party.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ToolTip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ToolTip = 'Specifies the Price Catalog Code.';
                    Visible = false;
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ToolTip = 'Specifies the Flag Main-/Sub Item.';
                    Visible = false;
                }
                field("Activity Type"; Rec."Activity Type")
                {
                    ToolTip = 'Specifies the Activity Type.';
                    Visible = false;
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN.';
                }
                field("Origin EAN"; Rec."Origin EAN")
                {
                    ToolTip = 'Specifies the Origin EAN.';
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
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ToolTip = 'Specifies the Order Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                    Visible = false;
                }
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                    ToolTip = 'Specifies the Quantity Difference.';
                    Visible = false;
                }
                field("Qty. Difference Reason Code"; Rec."Qty. Difference Reason Code")
                {
                    ToolTip = 'Specifies the Quantity Difference Reason Code.';
                    Visible = false;
                }
                field("Changing Reason Code"; Rec."Changing Reason Code")
                {
                    ToolTip = 'Specifies the Changing Reason Code.';
                    Visible = false;
                }
                field("Net Price"; Rec."Net Price")
                {
                    ToolTip = 'Specifies the Net Price.';
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                    ToolTip = 'Specifies the Suggested Retail Price.';
                }
                field("Cancelling Reason Code"; Rec."Cancelling Reason Code")
                {
                    ToolTip = 'Specifies the Cancelling Reason Code.';
                    Visible = false;
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ToolTip = 'Specifies the GLN Branch.';
                }
                field("Miscellaneous Text"; Rec."Miscellaneous Text")
                {
                    ToolTip = 'Specifies the Miscellaneous Text.';
                    Visible = false;
                }
                field("Price Base"; Rec."Price Base")
                {
                    ToolTip = 'Specifies the Price Base.';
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
                        // beterna BL 30.07.2018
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
                        // beterna BL 30.07.2018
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
                }
            }
        }
    }
}