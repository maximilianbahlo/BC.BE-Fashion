page 5232595 "IN REMADV Lines"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    Caption = 'IN REMADV Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN REMADV Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                }
                field("REMADV Document Type"; "REMADV Document Type")
                {
                }
                field("REMADV Document No."; "REMADV Document No.")
                {
                }
                field("Amount Due/Amount payable"; "Amount Due/Amount payable")
                {
                }
                field("Position Amount"; "Position Amount")
                {
                }
                field(Discount; Discount)
                {
                }
                field(Commission; Commission)
                {
                }
                field("REMADV Document Date"; "REMADV Document Date")
                {
                }
                field("REMADV Valuta Date"; "REMADV Valuta Date")
                {
                }
                field("Payment Reference"; "Payment Reference")
                {
                }
                field("ILN Customer"; "ILN Customer")
                {
                }
                field("ILN Invoice Recipient"; "ILN Invoice Recipient")
                {
                }
                field("Customer No. Vendor"; "Customer No. Vendor")
                {
                }
                field("Customer No. Association"; "Customer No. Association")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("Show Document")
                {
                    Caption = 'Show Document';
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "IN REMADV";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

