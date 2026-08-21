/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
page 5138727 "BET FN Target Group"
{
    AccessByPermission = tabledata "BET FN PDM Setup" = R;
    ApplicationArea = All;
    Caption = 'Target Group';
    PageType = List;
    SourceTable = "BET FN Target Group";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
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