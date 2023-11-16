/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
table 5407680 "BET FN Scan Check Source Table"
{
    Caption = 'Scan Check Source Table';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TestField("Allow to change Variant", false);
            end;
        }
        field(11; "Scan Check Sum Item Colour"; Boolean)
        {
            Caption = 'Sum Colour';
            Description = 'Summenzeile je Artikelfarbe automatisch anlegen';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TestField("Allow to change Variant", false);
            end;
        }
        field(12; "Scan Check Sum Item Variant"; Boolean)
        {
            Caption = 'Sum Item Variant';
            Description = 'Summenzeile je Artikelvariante automatisch anlegen (sinnvoll bei Seriennummern)';
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
        field(14; "Create also for empty document"; Boolean)
        {
            Caption = 'Create also for empty document';
            Description = 'Scanbeleg auch anlegen, wenn keine Zeilen vorhanden (z.B. für Anlage einer Filialumlagerung)';
            DataClassification = CustomerContent;
        }
        field(20; "Allow complete confirmation"; Boolean)
        {
            Caption = 'Allow complete confirmation';
            Description = 'Funktion Komplettbestätigung anzeigen';
            DataClassification = CustomerContent;
        }
        field(21; "Allow unknown SKU"; Option)
        {
            Caption = 'Allow unknown SKU';
            Description = 'Erfassung von SKU die nicht im Beleg ist';
            OptionCaption = 'Yes,No,Optional (Default Yes),Optional (Default No)';
            OptionMembers = Yes,No,OptionalYes,OptionalNo;
            DataClassification = CustomerContent;
        }
        field(22; "Allow to change Variant"; Boolean)
        {
            Caption = 'Allow to change Variant';
            Description = 'Variantenänderung im Beleg ermöglichen';
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
        field(24; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            DataClassification = CustomerContent;
        }
        field(30; "Info Field No. 1"; Integer)
        {
            Caption = 'Infofeldnr. 1';
            Description = 'Infofeld';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Info Field Name 1" := GetFieldname("Info Field No. 1");
            end;
        }
        field(31; "Info Field Name 1"; Text[50])
        {
            Caption = 'Infofeldname 1';
            Description = 'Caption Infofeld';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(32; "Info Field No. 2"; Integer)
        {
            Caption = 'Infofeldnr. 2';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Info Field Name 2" := GetFieldname("Info Field No. 2");
            end;
        }
        field(33; "Info Field Name 2"; Text[50])
        {
            Caption = 'Infofeldname 2';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(34; "Info Field No. 3"; Integer)
        {
            Caption = 'Infofeldnr. 3';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Info Field Name 3" := GetFieldname("Info Field No. 3");
            end;
        }
        field(35; "Info Field Name 3"; Text[50])
        {
            Caption = 'Infofeldname 3';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(36; "Info Field No. 4"; Integer)
        {
            Caption = 'Infofeldnr. 4';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Info Field Name 4" := GetFieldname("Info Field No. 4");
            end;
        }
        field(37; "Info Field Name 4"; Text[50])
        {
            Caption = 'Infofeldname 4';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(40; "Correction Journal Template"; Code[10])
        {
            Caption = 'Correction Journal Template';
            Description = 'Vorgabe Korrekturbuchblatt (u.a. Abschlussfunktion Umlagerungseingang)';
            TableRelation = "Item Journal Template";
            DataClassification = CustomerContent;
        }
        field(41; "Correction Journal Batch"; Code[10])
        {
            Caption = 'Correction Journal Batch';
            Description = 'Vorgabe Korrekturbuchblatt (u.a. Abschlussfunktion Umlagerungseingang)';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Correction Journal Template"));
            DataClassification = CustomerContent;
        }
        field(2; "Auto. Print after Posting"; Boolean)
        {
            Caption = 'Auto. Print after Posting';
            DataClassification = CustomerContent;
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

