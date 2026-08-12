/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232641 "BET FN Advanced Text Mgt Cats"
{
    AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management Categories';
    PageType = List;
    SourceTable = "BET FN Advanced Text Mgt Cat";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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
            systempart(Control5079205; Links)
            {
            }
            systempart(Control5079206; Notes)
            {
            }
        }
    }

    actions
    {
    }
}
