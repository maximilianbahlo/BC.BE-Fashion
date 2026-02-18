page 5594133 "BET FN Container Types"
{
    ApplicationArea = All;
    Caption = 'Container Types';
    PageType = List;
    SourceTable = "BET FN Container Type";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
    }
}
