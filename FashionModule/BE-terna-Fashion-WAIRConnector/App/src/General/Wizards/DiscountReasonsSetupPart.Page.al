namespace BeTerna.Fashion.WAIRConnector;

page 5241097 "Discount Reasons Setup Part"
{
    Caption = 'Discount Reason Setup';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "WAIR Discount Reason";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(DiscountReasons)
            {

                field("Code"; Rec."Code")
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