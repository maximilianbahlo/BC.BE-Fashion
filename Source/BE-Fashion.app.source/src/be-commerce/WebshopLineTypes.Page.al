/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407581 "Webshop Line Types"
{
    // BE.Commerce

    ApplicationArea = All;
    PageType = List;
    SourceTable = "Webshop Line Type";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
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

