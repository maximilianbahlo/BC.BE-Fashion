/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232603 "BET FN Advanced Text Mgt Cat"
{

    Caption = 'Text Management Category';
    DrillDownPageId = "BET FN Advanced Text Mgt Cats";
    LookupPageId = "BET FN Advanced Text Mgt Cats";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Adv Txt Mgt Tab Cat" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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
        BETFNAdvTxtMgtTabCat: Record "BET FN Adv Txt Mgt Tab Cat";
    begin
        BETFNAdvTxtMgtTabCat.Reset();
        BETFNAdvTxtMgtTabCat.SetRange("Category Code", Code);
        if not BETFNAdvTxtMgtTabCat.IsEmpty() then
            BETFNAdvTxtMgtTabCat.DeleteAll(true);
    end;
}

