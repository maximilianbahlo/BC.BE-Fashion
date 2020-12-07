/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232597 "BET FN IN REMADV Archive Subp"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    Caption = 'IN REMADV Archive Subform';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN IN REMADV Line Archive";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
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
    }
}

