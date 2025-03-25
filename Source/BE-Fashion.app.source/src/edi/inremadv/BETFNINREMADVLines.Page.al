/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232595 "BET FN IN REMADV Lines"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'IN REMADV Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN REMADV Line";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37394 Pending - IN REMADV message will be ommited from the system';
    ObsoleteTag = '25.5';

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