/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407544 "BET FN Table Translation"
{
    // [be-commerce]
    // beterna OST 05.01.18 neuer Clustered Index für Perfornamceoptimierung

    Caption = 'Table Translation';
    DrillDownPageID = "BET FN Table Translations";
    LookupPageID = "BET FN Table Translations";

    fields
    {
        field(1; "Table ID"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Table ID';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(2; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(3; "Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code 2';
        }
        field(4; "Code 3"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Code 3';
        }
        field(5; "Language Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Language Code';
            NotBlank = true;
            TableRelation = Language.Code WHERE("BET FN WS Description Language" = CONST(true));
        }
        field(6; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Table ID,Shipment,DDP,Reduction,Handling Fee,Meta Title,Short Description,Long Description';
            OptionMembers = "Table ID",Shipment,DDP,Reduction,"Handling Fee","Meta Title","Short Description","Long Description";

            trigger OnValidate()
            begin
                if "Table ID" = 0 then
                    if "Line Type" = "Line Type"::"Table ID" then
                        FieldError("Line Type")
                    else
                        if not ("Line Type" in ["Line Type"::"Meta Title"]) then
                            TestField("Line Type", "Line Type"::"Table ID");
            end;
        }
        field(7; "Field No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field No.';
        }
        field(100; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(101; "Formatted Text"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Formatted Text';
        }
    }

    keys
    {
        key(Key1; "Table ID", "Code", "Code 2", "Code 3", "Language Code", "Line Type", "Field No.")
        {
        }
        key(Key2; "Code 2", "Code 3", "Table ID", "Code", "Language Code", "Line Type", "Field No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        SetUpdate();
    end;

    trigger OnInsert()
    begin
        if "Table ID" <> 0 then
            if not ("Line Type" in ["Line Type"::"Meta Title"]) then
                "Line Type" := "Line Type"::"Table ID"
            else
                if "Line Type" = "Line Type"::"Table ID" then
                    FieldError("Line Type");

        SetUpdate();
    end;

    trigger OnModify()
    begin
        SetUpdate();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure SetUpdate()
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        case "Table ID" of
            Database::Item:
                WebshopMgt_LC.SetUpdateItem("Code 2", Code);
            Database::"BET FN WS Category":
                WebshopMgt_LC.SetUpdateWebshopCategory(Code, "Code 2");
            Database::"BET FN Dynamic Attribute":
                WebshopMgt_LC.SetUpdateDynamicAttribute(Code);
            Database::"BET FN Dynamic Attribute Value":
                WebshopMgt_LC.SetUpdateDynamicAttribute(Code);
            Database::"BET FN Free Text Attribute":
                WebshopMgt_LC.SetUpdateFreeTextAttribute(Code);
            Database::"BET FN Free Text Attr Assgd":
                WebshopMgt_LC.SetUpdateItem(Code, "Code 2");
        end;
    end;
}

