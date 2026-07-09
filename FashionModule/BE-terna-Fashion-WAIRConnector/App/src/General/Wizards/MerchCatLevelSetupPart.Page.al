namespace BeTerna.Fashion.WAIRConnector;

page 5241099 "Merch Cat. Level Setup Part"
{
    Caption = 'Merchandise Category Level Setup';
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "WAIR Merch. Category Level";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(MerchCategoryLevels)
            {
                field("Level No."; Rec."Level No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Fashion Item Hierarchy"; Rec."Fashion Item Hierarchy")
                {
                }
            }
        }
    }
}