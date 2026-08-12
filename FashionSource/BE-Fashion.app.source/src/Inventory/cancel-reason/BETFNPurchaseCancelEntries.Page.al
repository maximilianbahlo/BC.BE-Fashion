page 5407642 "BET FN Purchase Cancel Entries"
{
    AccessByPermission = tabledata "BET FN Purchase Cancel Entry" = R;
    ApplicationArea = All;
    Caption = 'Purchase Cancel Entries';
    PageType = List;
    SourceTable = "BET FN Purchase Cancel Entry";
    SourceTableView = sorting("Entry No.") order(descending);
    Editable = false;
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                }
                field("Cancel Reason Description"; Rec."Cancel Reason Description")
                {
                }
                field("Cancel (User)"; Rec."Cancel (User)")
                {
                }
                field("Cancel (Date)"; Rec."Cancel (Date)")
                {
                }
                field("Cancel (Time)"; Rec."Cancel (Time)")
                {
                }
            }
        }
    }
}
