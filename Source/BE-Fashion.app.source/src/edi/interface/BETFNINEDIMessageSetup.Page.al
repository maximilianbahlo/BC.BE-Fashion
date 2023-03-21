page 5407566 "BET FN IN EDI Message Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN IN EDI Message Setup";

    layout
    {
        area(Content)
        {
            repeater(List)
            {
                field("IN EDI Message Name"; Rec."IN EDI Message Name")
                {
                    ToolTip = 'Specifies the value of the IN EDI Message Name field.';
                }
                field("IN EDI Message Implementation"; Rec."IN EDI Message Implementation")
                {
                    ToolTip = 'Specifies the value of the IN EDI Message Implementation field.';
                }
            }
        }
    }
}