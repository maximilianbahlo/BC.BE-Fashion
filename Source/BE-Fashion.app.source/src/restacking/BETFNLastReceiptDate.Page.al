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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No..';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Receipt Date.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Receipt Quantity.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Origin Purch. Order No."; Rec."Origin Purch. Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Origin Purch. Order No.';
                }
            }
        }
    }
}