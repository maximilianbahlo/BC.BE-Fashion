/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
table 5407680 "BET FN Scan Check Source Table"
{
    Caption = 'Scan Check Source Table';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Scan Check Source Tabs";
    DrillDownPageId = "BET FN Scan Check Source Tabs";

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Specifies the value of the Source Table No. field.';
            trigger OnValidate()
            begin
                case "Source Table No." of
                    Database::"Warehouse Receipt Header":
                        begin
                            Validate("Info Field No. 1", 5079312);
                            Validate("Info Field No. 2", 5079313);
                            Validate("Info Field No. 3", 5079314);
                            Validate("Info Field No. 4", 13);
                        end;
                    Database::"Transfer Header":
                        begin
                            Validate("Info Field No. 1", 11);
                            Validate("Info Field No. 2", 12);
                            Validate("Info Field No. 3", 33);
                            Validate("Info Field No. 4", 0);
                        end;
                    Database::"Transfer Receipt Header":
                        begin
                            Validate("Info Field No. 1", 2);
                            Validate("Info Field No. 2", 3);
                            Validate("Info Field No. 3", 32);
                            Validate("Info Field No. 4", 0);
                        end;
                    Database::"Purchase Header":
                        begin
                            Validate("Info Field No. 1", 1);
                            Validate("Info Field No. 2", 2);
                            Validate("Info Field No. 3", 4);
                            Validate("Info Field No. 4", 0);
                        end;
                    else begin
                        Validate("Info Field No. 1", 0);
                        Validate("Info Field No. 2", 0);
                        Validate("Info Field No. 3", 0);
                        Validate("Info Field No. 4", 0);
                    end;
                end;
            end;
        }
        field(10; "Scan Check Sum Item"; Boolean)
        {
            Caption = 'Sum Item';
            Description = 'Summenzeile je Artikel automatisch anlegen';
            ToolTip = 'Specifies the value of the Sum Item field.';
            trigger OnValidate()
            begin
                TestField("Allow to change Variant", false);
            end;
        }
        field(11; "Scan Check Sum Item Colour"; Boolean)
        {
            Caption = 'Sum Colour';
            Description = 'Summenzeile je Artikelfarbe automatisch anlegen';
            ToolTip = 'Specifies the value of the Sum Colour field.';
            trigger OnValidate()
            begin
                TestField("Allow to change Variant", false);
            end;
        }
        field(12; "Scan Check Sum Item Variant"; Boolean)
        {
            Caption = 'Sum Item Variant';
            Description = 'Summenzeile je Artikelvariante automatisch anlegen (sinnvoll bei Seriennummern)';
            ToolTip = 'Specifies the value of the Sum Item Variant field.';
            trigger OnValidate()
            begin
                TestField("Allow to change Variant", false);
            end;
        }
        field(13; "Default View"; Option)
        {
            Caption = 'Default View';
            Description = 'Standardansicht beim Öffnen der Scanpage';
            OptionCaption = 'Tree,Item,Colour,Variant,SKU';
            OptionMembers = Tree,Item,Colour,Variant,SKU;
            ToolTip = 'Specifies the value of the Default View field.';
        }
        field(14; "Create also for empty document"; Boolean)
        {
            Caption = 'Create also for empty document';
            Description = 'Scanbeleg auch anlegen, wenn keine Zeilen vorhanden (z.B. für Anlage einer Filialumlagerung)';
            ToolTip = 'Specifies the value of the Create also for empty document field.';
        }
        field(20; "Allow complete confirmation"; Boolean)
        {
            Caption = 'Allow complete confirmation';
            Description = 'Funktion Komplettbestätigung anzeigen';
            ToolTip = 'Specifies the value of the Allow complete confirmation field.';
        }
        field(21; "Allow unknown SKU"; Option)
        {
            Caption = 'Allow unknown SKU';
            Description = 'Erfassung von SKU die nicht im Beleg ist';
            OptionCaption = 'Yes,No,Optional (Default Yes),Optional (Default No)';
            OptionMembers = Yes,No,OptionalYes,OptionalNo;
            ToolTip = 'Specifies the value of the Allow unknown SKU field.';
        }
        field(22; "Allow to change Variant"; Boolean)
        {
            Caption = 'Allow to change Variant';
            Description = 'Variantenänderung im Beleg ermöglichen';
            ToolTip = 'Specifies the value of the Allow to change Variant field.';
            trigger OnValidate()
            begin
                if "Allow to change Variant" then begin
                    "Scan Check Sum Item" := false;
                    "Scan Check Sum Item Colour" := false;
                    "Scan Check Sum Item Variant" := false;
                end;
            end;
        }
        field(23; "Allow manual quantity input"; Boolean)
        {
            Caption = 'Allow manual quantity input';
            Description = 'Feld erfasste Menge editierbar';
            ToolTip = 'Specifies the value of the Allow manual quantity input field.';
        }
        field(24; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            ToolTip = 'Specifies if overshipping should be allowed.';
        }
        field(30; "Info Field No. 1"; Integer)
        {
            Caption = 'Infofeldnr. 1';
            Description = 'Infofeld';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            ToolTip = 'Specifies the value of the information field.';
            trigger OnValidate()
            begin
                "Info Field Name 1" := CopyStr(GetFieldname("Info Field No. 1"), 1, 50);
            end;
        }
        field(31; "Info Field Name 1"; Text[50])
        {
            Caption = 'Infofeldname 1';
            Description = 'Caption Infofeld';
            Editable = false;
            ToolTip = 'Specifies the value of the information field.';
        }
        field(32; "Info Field No. 2"; Integer)
        {
            Caption = 'Infofeldnr. 2';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            ToolTip = 'Specifies the value of the information field.';
            trigger OnValidate()
            begin
                "Info Field Name 2" := CopyStr(GetFieldname("Info Field No. 2"), 1, 50);
            end;
        }
        field(33; "Info Field Name 2"; Text[50])
        {
            Caption = 'Infofeldname 2';
            Editable = false;
            ToolTip = 'Specifies the value of the information field.';
        }
        field(34; "Info Field No. 3"; Integer)
        {
            Caption = 'Infofeldnr. 3';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            ToolTip = 'Specifies the value of the information field.';
            trigger OnValidate()
            begin
                "Info Field Name 3" := CopyStr(GetFieldname("Info Field No. 3"), 1, 50);
            end;
        }
        field(35; "Info Field Name 3"; Text[50])
        {
            Caption = 'Infofeldname 3';
            Editable = false;
            ToolTip = 'Specifies the value of the information field.';
        }
        field(36; "Info Field No. 4"; Integer)
        {
            Caption = 'Infofeldnr. 4';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            ToolTip = 'Specifies the value of the information field.';
            trigger OnValidate()
            begin
                "Info Field Name 4" := CopyStr(GetFieldname("Info Field No. 4"), 1, 50);
            end;
        }
        field(37; "Info Field Name 4"; Text[50])
        {
            Caption = 'Infofeldname 4';
            Editable = false;
            ToolTip = 'Specifies the value of the information field.';
        }
        field(40; "Correction Journal Template"; Code[10])
        {
            Caption = 'Correction Journal Template';
            Description = 'Vorgabe Korrekturbuchblatt (u.a. Abschlussfunktion Umlagerungseingang)';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the value of the Correction Journal Template field.';
        }
        field(41; "Correction Journal Batch"; Code[10])
        {
            Caption = 'Correction Journal Batch';
            Description = 'Vorgabe Korrekturbuchblatt (u.a. Abschlussfunktion Umlagerungseingang)';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Correction Journal Template"));
            ToolTip = 'Specifies the value of the Correction Journal Batch field.';
        }
        field(2; "Auto. Print after Posting"; Boolean)
        {
            Caption = 'Auto. Print after Posting';
            ToolTip = 'Specifies if the posted lines from the source document will be printed automatically.';
        }
    }

    keys
    {
        key(Key1; "Source Table No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    local procedure GetFieldname(FieldNo_P: Integer): Text
    var
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        Caption_L: Text;
    begin
        if (FieldNo_P = 0) or ("Source Table No." = 0) then
            exit('');

        RecordRef_LRR.Open("Source Table No.");
        FieldRef_LFR := RecordRef_LRR.Field(FieldNo_P);
        Caption_L := FieldRef_LFR.Caption;
        if Caption_L <> '' then
            exit(CopyStr(Caption_L, 1, MaxStrLen("Info Field Name 1")));
    end;
}

