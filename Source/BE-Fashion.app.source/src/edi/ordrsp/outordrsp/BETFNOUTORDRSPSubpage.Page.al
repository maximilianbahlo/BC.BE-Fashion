/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079487 "BET FN OUT ORDRSP Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN OUT ORDRSP Line";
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
                field("Order Response No."; Rec."Order Response No.")
                {
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                }
                field("Order Response Date"; Rec."Order Response Date")
                {
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                }
                field("Mobi Order No."; Rec."Mobi Order No.")
                {
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                }
                field("Shipment Date from"; Rec."Shipment Date from")
                {
                }
                field("Shipment Date to"; Rec."Shipment Date to")
                {
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                }
                field("Position No."; Rec."Position No.")
                {
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                }
                field("Activity Type"; Rec."Activity Type")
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
                    ObsoleteReason = '#29640 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Colour Descr."; Rec."Colour Descr.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                    ObsoleteReason = '#29640 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Item Descr."; Rec."Item Descr.")
                {
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                }
                field("Qty. Difference Reason Code"; Rec."Qty. Difference Reason Code")
                {
                }
                field("Changing Reason Code"; Rec."Changing Reason Code")
                {
                }
                field("Net Price"; Rec."Net Price")
                {
                }
                field("Suggested Retail Price"; Rec."Suggested Retail Price")
                {
                }
                field("Cancelling Reason Code"; Rec."Cancelling Reason Code")
                {
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                }
                field("Miscellaneous Text"; Rec."Miscellaneous Text")
                {
                }
            }
        }
    }

    actions
    {
    }
}