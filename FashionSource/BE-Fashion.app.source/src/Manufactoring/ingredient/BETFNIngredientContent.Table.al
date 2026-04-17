/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
table 5138712 "BET FN Ingredient Content"
{
    Caption = 'Ingredient Content';
    DrillDownPageId = "BET FN Ingredient Content";
    LookupPageId = "BET FN Ingredient Content";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Ingredient Content Line" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
            OptimizeForTextSearch = true;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNIngredientContentLine: Record "BET FN Ingredient Content Line";
    begin
        BETFNIngredientContentLine.Reset();
        BETFNIngredientContentLine.SetRange("Ingredient Content", Rec."Code");
        if not BETFNIngredientContentLine.IsEmpty() then
            BETFNIngredientContentLine.DeleteAll();
    end;
}

