/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138723 "BET FN Collection Themes"
{
    ApplicationArea = All;
    Caption = 'Theme';
    PageType = List;
    SourceTable = "BET FN Collection Themes";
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
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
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

