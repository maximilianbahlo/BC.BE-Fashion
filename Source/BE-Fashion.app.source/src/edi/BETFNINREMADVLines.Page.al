/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232595 "BET FN IN REMADV Lines"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'IN REMADV Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN REMADV Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("REMADV Document Type"; "REMADV Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the REMADV Document Type.';
                }
                field("REMADV Document No."; "REMADV Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the REMADV Document No.';
                }
                field("Amount Due/Amount payable"; "Amount Due/Amount payable")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Due/Amount payable.';
                }
                field("Position Amount"; "Position Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position Amount.';
                }
                field(Discount; Discount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount.';
                }
                field(Commission; Commission)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission.';
                }
                field("REMADV Document Date"; "REMADV Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the REMADV Document Date.';
                }
                field("REMADV Valuta Date"; "REMADV Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the REMADV Valuta Date.';
                }
                field("Payment Reference"; "Payment Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Reference.';
                }
                field("ILN Customer"; "ILN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Customer.';
                }
                field("ILN Invoice Recipient"; "ILN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Invoice Recipient.';
                }
                field("Customer No. Vendor"; "Customer No. Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No. Vendor.';
                }
                field("Customer No. Association"; "Customer No. Association")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No. Association.';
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
                    ApplicationArea = All;
                    Caption = 'Show Document';
                    Tooltip = 'Show Document';
                    Image = Document;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN IN REMADV";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

