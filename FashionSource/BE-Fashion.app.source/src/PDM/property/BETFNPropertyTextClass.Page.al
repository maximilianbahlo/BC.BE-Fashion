/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138713 "BET FN Property Text Class"
{
    AccessByPermission = tabledata "BET FN Property Definition" = R;
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Property Text Class';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Text Class";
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

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

