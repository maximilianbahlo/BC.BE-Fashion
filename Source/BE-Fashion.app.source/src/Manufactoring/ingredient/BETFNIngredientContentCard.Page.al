/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
page 5079401 "BET FN Ingredient Content Card"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Ingredient Content Card';
    PageType = Card;
    SourceTable = "BET FN Ingredient Content";
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
                    MultiLine = true;
                    Visible = InformationVisible;
                }
            }
            part(Control5079380; "BET FN Ingredient Content Sub")
            {
                SubPageLink = "Ingredient Content" = field(Code);
                Visible = FibreAssignementActive;
                Enabled = FibreAssignementActive;
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079378; Links)
            {
            }
            systempart(Control5079379; Notes)
            {
            }
        }
    }

    var
        BETFNIngredientMgt: Codeunit "BET FN Ingredient Mgt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        InformationVisible: Boolean;
        FibreAssignementActive: Boolean;

    trigger OnOpenPage()
    begin
        InformationVisible := BETFNFeatureKeyMgt.IsIngredientContentFibreEnabled();
        FibreAssignementActive := BETFNFeatureKeyMgt.IsIngredientContentFibreEnabled();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        BETFNIngredientMgt.CheckPercentageOfAssignedFibres(Rec);
        BETFNIngredientMgt.GenerateIngredientContentDescription(Rec);
    end;

}