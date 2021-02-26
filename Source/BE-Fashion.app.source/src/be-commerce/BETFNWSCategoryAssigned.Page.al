/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407603 "BET FN WS Category Assigned"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Webshop Category Assigned';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN WS Category Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Webshop Category Code"; Rec."Webshop Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Category Code.';
                }
                field("Main Category"; Rec."Main Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Category.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Webshop Category Path"; Rec."Webshop Category Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Category Path.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

