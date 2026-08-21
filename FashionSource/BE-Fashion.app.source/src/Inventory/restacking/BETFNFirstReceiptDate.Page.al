/// <summary>
/// [restacking]
/// </summary>
page 5594126 "BET FN First Receipt Date"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = History;
    SourceTable = "BET FN First Receipt Date";
    Caption = 'First Receipt Date';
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
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Swimming Goods Whse."; Rec."Swimming Goods Whse.")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
            }
        }
    }
}