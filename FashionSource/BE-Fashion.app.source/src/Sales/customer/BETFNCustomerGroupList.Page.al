/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5079267 "BET FN Customer Group List"
{
    AccessByPermission = tabledata "BET FN Customer Group" = r;
    ApplicationArea = All;
    Caption = 'Customer Groups';
    PageType = List;
    SourceTable = "BET FN Customer Group";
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
                Visible = true;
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

