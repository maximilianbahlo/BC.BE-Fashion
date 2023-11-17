/// <summary>
/// [restacking]
/// </summary>
page 5594127 "BET FN Last Receipt Date"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "BET FN Last Receipt Date";
    Caption = 'Last Receipt Date';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                    ToolTip = 'Specifies the Last Receipt Date.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                    ToolTip = 'Specifies the Last Receipt Quantity.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Origin Purch. Order No."; Rec."Origin Purch. Order No.")
                {
                    ToolTip = 'Specifies the Origin Purch. Order No.';
                }
            }
        }
    }
}