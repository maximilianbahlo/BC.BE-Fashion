namespace BeTerna.Fashion.WAIRConnector;

page 5241091 "WAIR Merch. Category Levels"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "WAIR Merch. Category Level";
    Caption = 'WAIR Merchandise Category Levels';
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Levels)
            {
                field("Level No."; Rec."Level No.")
                {
                    ToolTip = 'Specifies the value of the Level No. field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Fashion Item Hierarchy"; Rec."Fashion Item Hierarchy")
                {
                    ToolTip = 'Specifies the value of the Fashion Item Hierarchy field.', Comment = '%';
                }
            }
        }
    }
}