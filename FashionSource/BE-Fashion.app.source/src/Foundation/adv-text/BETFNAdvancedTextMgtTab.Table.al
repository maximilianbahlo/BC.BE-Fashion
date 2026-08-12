/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232602 "BET FN Advanced Text Mgt Tab"
{
    Caption = 'Text Management Table';
    DrillDownPageId = "BET FN Advanced Text Mgt Tabs";
    LookupPageId = "BET FN Advanced Text Mgt Tabs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Adv Txt Mgt Tab Cat" = rd;

    fields
    {
        field(1; "Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Table';
            NotBlank = true;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Specifies the Table No.';
        }
        field(2; Sale; Boolean)
        {
            Caption = 'Sale';
            ToolTip = 'Specifies the Sale.';
            trigger OnValidate()
            begin
                if not Sale then
                    BETNAdvancedTextMgt_GC.CheckSelectedFields("Table No.", FieldNo(Sale));
            end;
        }
        field(3; Purchase; Boolean)
        {
            Caption = 'Purchase';
            ToolTip = 'Specifies the Purchase.';
            trigger OnValidate()
            begin
                if not Purchase then
                    BETNAdvancedTextMgt_GC.CheckSelectedFields("Table No.", FieldNo(Purchase));
            end;
        }
        field(4; Service; Boolean)
        {
            Caption = 'Service';
            ToolTip = 'Specifies the Service.';
            trigger OnValidate()
            begin
                if not Service then
                    BETNAdvancedTextMgt_GC.CheckSelectedFields("Table No.", FieldNo(Service));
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
        BETFNAdvTxtMgtTabCat: Record "BET FN Adv Txt Mgt Tab Cat";
    begin
        BETFNAdvTxtMgtTabCat.Reset();
        BETFNAdvTxtMgtTabCat.SetRange("Source Table", "Table No.");
        if not BETFNAdvTxtMgtTabCat.IsEmpty() then
            BETFNAdvTxtMgtTabCat.DeleteAll(true);
    end;

    var
        BETNAdvancedTextMgt_GC: Codeunit "BET FN Advanced Text Mgt";
}

