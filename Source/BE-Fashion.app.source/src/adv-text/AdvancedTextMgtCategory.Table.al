/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232603 "Advanced Text Mgt. Category"
{
    // BEDAV FD 26.05.16  - LookupPageID und DrillDownPageID nachgetragen

    Caption = 'Text Management Category';
    DrillDownPageID = "Advanced Text Mgt. Categories";
    LookupPageID = "Advanced Text Mgt. Categories";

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
        AdvTextMgtTableCatAss_LT: Record "Adv. Text Mgt. Table Cat. Ass.";
    begin
        AdvTextMgtTableCatAss_LT.Reset();
        AdvTextMgtTableCatAss_LT.SetRange("Category Code", Code);
        if not AdvTextMgtTableCatAss_LT.IsEmpty() then
            AdvTextMgtTableCatAss_LT.DeleteAll(true);
    end;
}

