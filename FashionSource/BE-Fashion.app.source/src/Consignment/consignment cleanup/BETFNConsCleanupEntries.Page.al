page 5407741 "BET FN Cons. Cleanup Entries"
{
    AccessByPermission = tabledata "BET FN Vendor Consgt Condition" = r;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = History;
    SourceTable = "BET FN Cons. Cleanup Entry";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Extensible = true;
    Caption = 'Consignment Cleanup Entries';

    layout
    {
        area(Content)
        {
            repeater(repeater)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                }
                field("Quantity to clean up"; Rec."Quantity to clean up")
                {
                }
                field("Quantity Cleaned up"; Rec."Quantity Cleaned up")
                {
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'The creation timestamp of the entry.';
                }
                field(SystemCreatedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
                {
                    Caption = 'Created by User';
                    ToolTip = 'The user who created the entry.';
                }
            }
        }
    }

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}