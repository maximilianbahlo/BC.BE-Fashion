page 5407643 "BET FN Purch Canc. Entries Ar."
{
    AccessByPermission = tabledata "BET FN Cancel Reason" = R;
    ApplicationArea = All;
    Caption = 'Purchase Cancel Entries Archive';
    PageType = List;
    SourceTable = "BET FN Purch. Canc. Entry Ar.";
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
                field("Version No."; Rec."Version No.")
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
                field("Cancel (Date)"; Rec."Cancel (Date)")
                {
                }
                field("Cancel (Time)"; Rec."Cancel (Time)")
                {
                }
                field("Cancel (User)"; Rec."Cancel (User)")
                {
                }
            }
        }
    }
}
