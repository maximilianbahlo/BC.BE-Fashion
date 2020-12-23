/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5138701 "BET FN Accessory"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV USC 22.07.15 Description: Text30 => Text50
    //                    Description 2: Text30 => Text50
    // BEDAV FD 30.05.16 Feldlänge Producer (10 => 20) und "Producer Name" (30 => 50)

    Caption = 'Accessories';
    DrillDownPageID = "BET FN Accessory";
    LookupPageID = "BET FN Accessory";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(3; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(4; Producer; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Producer';
            Description = 'BEDAV FD 30.05.16 Code10 -> Code20';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5; "Producer Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD(Producer)));
            Caption = 'Producer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; Class; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Class';
            TableRelation = "BET FN Accessory Class";
        }
        field(8; "Producer Comment"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Producer Comment';
        }
        field(9; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season';
            TableRelation = "BET FN Season";
        }
        field(13; "Nos. Description Lines"; Integer)
        {

            CalcFormula = Count("BET FN Material Description" WHERE("Source Code" = FIELD(Code),
                                                              Type = CONST(Accessoire)));
            Caption = 'Nos. Description Lines';
            Editable = false;
            FieldClass = FlowField;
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
        MatDescrip_LT: Record "BET FN Material Description";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        MatDescrip_LT.Reset();
        MatDescrip_LT.SetRange(Type, MatDescrip_LT.Type::Accessoire);
        MatDescrip_LT.SetRange("Source Code", Code);
        MatDescrip_LT.DeleteAll();

        // PDM
        RecRef_LRR.GetTable(Rec);
        FashionDocumentMgt_LC.RemoveDocumentsforRec(RecRef_LRR, false);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

//#pragma implicitwith restore

