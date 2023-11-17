/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138711 "BET FN Property Groups"
{
    ApplicationArea = All;
    Caption = 'Property Groups';
    PageType = List;
    SourceTable = "BET FN Property Groups";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

