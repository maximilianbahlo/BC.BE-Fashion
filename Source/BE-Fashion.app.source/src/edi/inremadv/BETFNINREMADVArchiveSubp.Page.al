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
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("REMADV Document Type"; Rec."REMADV Document Type")
                {
                }
                field("REMADV Document No."; Rec."REMADV Document No.")
                {
                }
                field("Amount Due/Amount payable"; Rec."Amount Due/Amount payable")
                {
                }
                field("Position Amount"; Rec."Position Amount")
                {
                }
                field(Discount; Rec.Discount)
                {
                }
                field(Commission; Rec.Commission)
                {
                }
                field("REMADV Document Date"; Rec."REMADV Document Date")
                {
                }
                field("REMADV Valuta Date"; Rec."REMADV Valuta Date")
                {
                }
                field("Payment Reference"; Rec."Payment Reference")
                {
                }
                field("ILN Customer"; Rec."ILN Customer")
                {
                }
                field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                {
                }
                field("Customer No. Vendor"; Rec."Customer No. Vendor")
                {
                }
                field("Customer No. Association"; Rec."Customer No. Association")
                {
                }
            }
        }
    }

    actions
    {
    }
}