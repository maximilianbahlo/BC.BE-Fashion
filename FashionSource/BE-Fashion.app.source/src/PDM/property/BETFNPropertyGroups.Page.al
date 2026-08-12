/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138711 "BET FN Property Groups"
{
    AccessByPermission = tabledata "BET FN Property Definition" = R;
    ApplicationArea = All;
    Caption = 'Property Groups';
    PageType = List;
    SourceTable = "BET FN Property Groups";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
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

