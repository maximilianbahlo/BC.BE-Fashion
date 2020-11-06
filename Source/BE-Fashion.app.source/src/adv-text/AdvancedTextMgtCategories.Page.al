/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5232641 "Advanced Text Mgt. Categories"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Text Management Categories';
    PageType = List;
    SourceTable = "Advanced Text Mgt. Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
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
            systempart(Control5079205; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

//#pragma implicitwith restore

