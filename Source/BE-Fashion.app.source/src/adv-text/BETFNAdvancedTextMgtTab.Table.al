/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232602 "BET FN Advanced Text Mgt Tab"
{
    Caption = 'Text Management Table';
    DrillDownPageID = "BET FN Advanced Text Mgt Tabs";
    LookupPageID = "BET FN Advanced Text Mgt Tabs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Table No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Table';
            NotBlank = true;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
        }
        field(2; Sale; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sale';

            trigger OnValidate()
            begin
                if not Sale then
                    AdvancedTextMgt_GC.CheckSelectedFields("Table No.", FieldNo(Sale));
            end;
        }
        field(3; Purchase; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase';

            trigger OnValidate()
            begin
                if not Purchase then
                    AdvancedTextMgt_GC.CheckSelectedFields("Table No.", FieldNo(Purchase));
            end;
        }
        field(4; Service; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service';

            trigger OnValidate()
            begin
                if not Service then
                    AdvancedTextMgt_GC.CheckSelectedFields("Table No.", FieldNo(Service));
            end;
        }
    }

    keys
    {
        key(Key1; "Table No.")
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
        AdvTextMgtTableCatAss_LT.SetRange("Source Table", "Table No.");
        if not AdvTextMgtTableCatAss_LT.IsEmpty() then
            AdvTextMgtTableCatAss_LT.DeleteAll(true);
    end;

    var
        AdvancedTextMgt_GC: Codeunit "BET FN Advanced Text Mgt";
}

