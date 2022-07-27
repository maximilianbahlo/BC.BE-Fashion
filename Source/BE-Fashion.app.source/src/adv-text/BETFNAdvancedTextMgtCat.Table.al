/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232603 "BET FN Advanced Text Mgt Cat"
{
    // BEDAV FD 26.05.16  - LookupPageID und DrillDownPageID nachgetragen

    Caption = 'Text Management Category';
    DrillDownPageID = "BET FN Advanced Text Mgt Cats";
    LookupPageID = "BET FN Advanced Text Mgt Cats";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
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

