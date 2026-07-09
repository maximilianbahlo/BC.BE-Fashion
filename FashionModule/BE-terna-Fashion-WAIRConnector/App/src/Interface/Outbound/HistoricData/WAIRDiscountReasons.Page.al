namespace BeTerna.Fashion.WAIRConnector;

page 5241096 "WAIR Discount Reasons"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "WAIR Discount Reason";
    Extensible = true;
    Caption = 'WAIR Discount Reasons';

    layout
    {
        area(Content)
        {
            repeater(DiscountReasons)
            {
                field("Code"; Rec.Code)
                {

                }
                field(Description; Rec.Description)
                {

                }
                field("Default Discount Reason"; Rec."Default Discount Reason")
                {

                }
            }
        }
    }
}