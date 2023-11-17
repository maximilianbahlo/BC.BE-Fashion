/// <summary>
/// [restacking]
/// </summary>
page 5594126 "BET FN First Receipt Date"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "BET FN First Receipt Date";
    Caption = 'First Receipt Date';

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
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                    ToolTip = 'Specifies the First Receipt Date.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Swimming Goods Whse."; Rec."Swimming Goods Whse.")
                {
                    ToolTip = 'Specifies the Swimming Goods Whse.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
            }
        }
    }
}