/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079372 "BET FN Size Run Groups"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Size Run Groups';
    PageType = List;
    SourceTable = "BET FN Size Run Group";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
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
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

