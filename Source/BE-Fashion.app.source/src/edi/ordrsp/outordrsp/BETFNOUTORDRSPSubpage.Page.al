#if ONPREM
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

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Order Response No."; Rec."Order Response No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No.';
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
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
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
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
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoice recipient.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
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
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Catalog Code.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Flag Main-/Sub Item.';
                }
                field("Activity Type"; Rec."Activity Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activity Type.';
                }
                field(EAN; Rec.EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; Rec."Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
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
                }
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Difference.';
                }
                field("Qty. Difference Reason Code"; Rec."Qty. Difference Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Difference Reason Code.';
                }
                field("Changing Reason Code"; Rec."Changing Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Changing Reason Code.';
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
                }
            }
        }
    }

    actions
    {
    }
}
#endif