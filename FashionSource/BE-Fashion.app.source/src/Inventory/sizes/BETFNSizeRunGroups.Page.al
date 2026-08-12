/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079372 "BET FN Size Run Groups"
{
    AccessByPermission = tabledata "BET FN Size Run Group" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Size Run Groups';
    PageType = List;
    SourceTable = "BET FN Size Run Group";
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
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

