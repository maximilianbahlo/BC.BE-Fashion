/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138723 "BET FN Collection Themes"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
    ObsoleteTag = '28.1';
    ApplicationArea = All;
    Caption = 'Theme';
    PageType = List;
    SourceTable = "BET FN Collection Themes";
    UsageCategory = None;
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

