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
                field("Order Response No."; Rec."Order Response No.")
                {
                    ToolTip = 'Specifies the Order Response No.';
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ToolTip = 'Specifies the Message Function Code.';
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
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ToolTip = 'Specifies the GLN of the consignee.';
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ToolTip = 'Specifies the GLN of the invoice recipient.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ToolTip = 'Specifies the GLN of the invoicing party.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ToolTip = 'Specifies the Sales Campaign Code.';
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ToolTip = 'Specifies the Price Catalog Code.';
                }
                field("Position No."; Rec."Position No.")
                {
                    ToolTip = 'Specifies the Position No.';
                }
                field("Flag Main-/Sub Item"; Rec."Flag Main-/Sub Item")
                {
                    ToolTip = 'Specifies the Flag Main-/Sub Item.';
                }
                field("Activity Type"; Rec."Activity Type")
                {
                    ToolTip = 'Specifies the Activity Type.';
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
                    ObsoleteReason = '#29640 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Colour Descr."; Rec."Colour Descr.")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ObsoleteReason = '#29640 Deprecated because of field lenght';
                    ObsoleteState = Pending;
                    ObsoleteTag = '23.3';
                    Visible = false;
                    Enabled = false;
                }
                field("Item Descr."; Rec."Item Descr.")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Order Quantity"; Rec."Order Quantity")
                {
                    ToolTip = 'Specifies the Order Quantity.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure.';
                }
                field("Quantity Difference"; Rec."Quantity Difference")
                {
                    ToolTip = 'Specifies the Quantity Difference.';
                }
                field("Qty. Difference Reason Code"; Rec."Qty. Difference Reason Code")
                {
                    ToolTip = 'Specifies the Quantity Difference Reason Code.';
                }
                field("Changing Reason Code"; Rec."Changing Reason Code")
                {
                    ToolTip = 'Specifies the Changing Reason Code.';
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
                }
                field("GLN Branch"; Rec."GLN Branch")
                {
                    ToolTip = 'Specifies the GLN Branch.';
                }
                field("Miscellaneous Text"; Rec."Miscellaneous Text")
                {
                    ToolTip = 'Specifies the Miscellaneous Text.';
                }
            }
        }
    }

    actions
    {
    }
}