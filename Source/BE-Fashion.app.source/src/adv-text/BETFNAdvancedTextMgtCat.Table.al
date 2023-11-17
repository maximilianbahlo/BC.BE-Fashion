/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232603 "BET FN Advanced Text Mgt Cat"
{
    // BEDAV FD 26.05.16  - LookupPageID und DrillDownPageID nachgetragen

    Caption = 'Text Management Category';
    DrillDownPageId = "BET FN Advanced Text Mgt Cats";
    LookupPageId = "BET FN Advanced Text Mgt Cats";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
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
        AdvTextMgtTableCatAss_LT: Record "BET FN Adv Txt Mgt Tab Cat";
    begin
        AdvTextMgtTableCatAss_LT.Reset();
        AdvTextMgtTableCatAss_LT.SetRange("Category Code", Code);
        if not AdvTextMgtTableCatAss_LT.IsEmpty() then
            AdvTextMgtTableCatAss_LT.DeleteAll(true);
    end;
}

