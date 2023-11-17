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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("REMADV Document Type"; Rec."REMADV Document Type")
                {
                    ToolTip = 'Specifies the REMADV Document Type.';
                }
                field("REMADV Document No."; Rec."REMADV Document No.")
                {
                    ToolTip = 'Specifies the REMADV Document No.';
                }
                field("Amount Due/Amount payable"; Rec."Amount Due/Amount payable")
                {
                    ToolTip = 'Specifies the Amount Due/Amount payable.';
                }
                field("Position Amount"; Rec."Position Amount")
                {
                    ToolTip = 'Specifies the Position Amount.';
                }
                field(Discount; Rec.Discount)
                {
                    ToolTip = 'Specifies the Discount.';
                }
                field(Commission; Rec.Commission)
                {
                    ToolTip = 'Specifies the Commission.';
                }
                field("REMADV Document Date"; Rec."REMADV Document Date")
                {
                    ToolTip = 'Specifies the REMADV Document Date.';
                }
                field("REMADV Valuta Date"; Rec."REMADV Valuta Date")
                {
                    ToolTip = 'Specifies the REMADV Valuta Date.';
                }
                field("Payment Reference"; Rec."Payment Reference")
                {
                    ToolTip = 'Specifies the Payment Reference.';
                }
                field("ILN Customer"; Rec."ILN Customer")
                {
                    ToolTip = 'Specifies the ILN Customer.';
                }
                field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                {
                    ToolTip = 'Specifies the ILN Invoice Recipient.';
                }
                field("Customer No. Vendor"; Rec."Customer No. Vendor")
                {
                    ToolTip = 'Specifies the Customer No. Vendor.';
                }
                field("Customer No. Association"; Rec."Customer No. Association")
                {
                    ToolTip = 'Specifies the Customer No. Association.';
                }
            }
        }
    }

    actions
    {
    }
}