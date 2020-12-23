/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407603 "BET FN WS Category Assigned"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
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
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Webshop Category Code"; "Webshop Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Category Code.';
                }
                field("Main Category"; "Main Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Category.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Webshop Category Path"; "Webshop Category Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Category Path.';
                }
                field(Description; Description)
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

