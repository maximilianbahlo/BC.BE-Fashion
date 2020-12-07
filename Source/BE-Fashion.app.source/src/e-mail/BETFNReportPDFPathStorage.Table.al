/// <summary>
/// [e-mail]
/// Modules: 
/// </summary>
table 5079421 "BET FN Report PDF Path Storage"
{
    Caption = 'Report PDF Path Storage';
    DrillDownPageID = "BET FN Report PDF Path Stgs";
    LookupPageID = "BET FN Report PDF Path Stgs";

    fields
    {
        field(1; "Report ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Report ID';
            NotBlank = true;
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Report),
                                                      "Object ID" = FIELD("Report ID"));
        }
        field(2; "Report Name"; Text[250])
        {

            CalcFormula = Lookup(AllObj."Object Name" WHERE("Object Type" = CONST(Report),
                                                             "Object ID" = FIELD("Report ID")));
            Caption = 'Report Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Storage Mask"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Mask';

            trigger OnValidate()
            var
                InvalidFirstCharacterErr: Label 'First character must not be "\".';
            begin
                if "Storage Mask" <> '' then begin
                    CheckStr("Storage Mask");

                    if StrPos("Storage Mask", '\') = 1 then
                        Error(InvalidFirstCharacterErr);
                    if CopyStr("Storage Mask", StrLen("Storage Mask")) <> '\' then
                        "Storage Mask" := "Storage Mask" + '\';
                end;
            end;
        }
        field(5; "Filename Mask"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Filename Mask';

            trigger OnValidate()
            begin
                CheckStr("Filename Mask");
            end;
        }
    }

    keys
    {
        key(Key1; "Report ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Report ID");
    end;

    [Scope('OnPrem')]
    procedure CheckStr(StrToCheck_P: Text[250])
    var
        InvalidCharactersErr: Label ' Do not use following characters: "äÄöÖüÜ".';
    begin
        if (StrPos(StrToCheck_P, 'ä') <> 0) or
           (StrPos(StrToCheck_P, 'Ä') <> 0) or
           (StrPos(StrToCheck_P, 'ö') <> 0) or
           (StrPos(StrToCheck_P, 'Ö') <> 0) or
           (StrPos(StrToCheck_P, 'ü') <> 0) or
           (StrPos(StrToCheck_P, 'Ü') <> 0)
        then
            Error(InvalidCharactersErr);
    end;
}

