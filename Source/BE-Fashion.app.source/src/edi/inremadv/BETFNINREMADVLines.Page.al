/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232595 "BET FN IN REMADV Lines"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'IN REMADV Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN REMADV Line";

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
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                action("Show Document")
                {
                    Caption = 'Show Document';
                    ToolTip = 'Show Document';
                    Image = Document;
                    RunObject = page "BET FN IN REMADV";
                    RunPageLink = "No." = field("Document No.");
                    ShortcutKey = 'Shift+F7';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show Document_Promoted"; "Show Document")
                {
                }
            }
        }
    }
}