/// <summary>
/// [restacking]
/// </summary>
page 5594127 "BET FN Last Receipt Date"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = History;
    SourceTable = "BET FN Last Receipt Date";
    Caption = 'Last Receipt Date';
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Origin Purch. Order No."; Rec."Origin Purch. Order No.")
                {
                }
            }
        }
    }
}