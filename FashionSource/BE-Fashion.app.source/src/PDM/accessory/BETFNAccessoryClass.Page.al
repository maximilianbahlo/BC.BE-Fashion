/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
page 5138720 "BET FN Accessory Class"
{
    AccessByPermission = tabledata "BET FN PDM Setup" = r;
    ApplicationArea = All;
    Caption = 'Accessory Classe';
    PageType = List;
    SourceTable = "BET FN Accessory Class";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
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