/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
page 5138716 "BET FN Ingredient Content"
{
    AccessByPermission = tabledata "BET FN PDM Setup" = r;
    ApplicationArea = All;
    Caption = 'Ingredient Content';
    PageType = List;
    SourceTable = "BET FN Ingredient Content";
    UsageCategory = Lists;
    CardPageId = "BET FN Ingredient Content Card";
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
                field("Information Text"; BETFNIngredientMgt.CheckIngredientContentExist(Rec))
                {
                    ToolTip = 'Specifies the Information Text.';
                    Caption = 'Information';
                    Editable = false;
                    Visible = InformationVisible;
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

    var
        BETFNIngredientMgt: Codeunit "BET FN Ingredient Mgt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        InformationVisible: Boolean;

    trigger OnOpenPage()
    begin
        if BETFNFeatureKeyMgt.IsIngredientContentFibreEnabled() then begin
            CurrPage.Editable(false);
            InformationVisible := true;
        end else
            CurrPage.Editable(not CurrPage.LookupMode());

    end;
}

