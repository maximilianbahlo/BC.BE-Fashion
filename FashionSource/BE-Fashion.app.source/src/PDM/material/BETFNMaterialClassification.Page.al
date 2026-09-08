/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079340 "BET FN Material Classification"
{
    AccessByPermission = tabledata "BET FN PDM Setup" = r;
    ApplicationArea = All;
    Caption = 'Material Class';
    PageType = List;
    SourceTable = "BET FN Material Classification";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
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

