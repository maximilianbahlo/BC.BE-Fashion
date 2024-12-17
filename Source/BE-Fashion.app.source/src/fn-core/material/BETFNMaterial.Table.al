/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138681 "BET FN Material"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV USC 27.05.2014 Feld Picture und Funktion GetAttachment eingebaut
    // BEDAV USC 22.07.15 Description: Text30 => Text50
    // BEDAV USC 14.09.16 Fkt. GetAttachment enfernt, stattdessen ist zentrale Fkt. GetPictureForRecord in CU Fashion Document Mgt. zu verwenden
    // BEDAV FD 01.02.17 Löschen der Beschreibungszeilen

    Caption = 'Material';
    LookupPageId = "BET FN Material List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank YES';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Function; Text[80])
        {
            Caption = 'Function';
            ToolTip = 'Specifies the Function.';
        }
        field(4; "Date of Change"; Date)
        {
            Caption = 'Date of Change';
        }
        field(5; "Class of Material"; Code[10])
        {
            Caption = 'Class of Material';
            TableRelation = "BET FN Material Classification";
            ToolTip = 'Specifies the Class of Material.';
        }
        field(12; "Ingredient Content"; Code[10])
        {
            Caption = 'Ingredient Content';
            TableRelation = "BET FN Ingredient Content";
            ToolTip = 'Specifies the Ingredient Content.';
        }
        field(13; "Nos. Description Lines"; Integer)
        {

            CalcFormula = count("BET FN Material Description" where("Source Code" = field(Code),
                                                              Type = const(Material)));
            Caption = 'Nos. Description Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No of Description Lines.';
        }
        field(20; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
        }
        field(21; "Ingredient Content Description"; Text[250])
        {
            Caption = 'Ingredient Content Description';
            ToolTip = 'Specifies the Ingredient Content Description.';
            Fieldclass = FlowField;
            CalcFormula = lookup("BET FN Ingredient Content".Description where("Code" = field("Ingredient Content")));
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Class of Material")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        MaterialDescription_LT: Record "BET FN Material Description";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        // PDM
        // [fashion-documents] ...
        RecRef_LRR.GetTable(Rec);
        FashionDocumentMgt_LC.RemoveDocumentsEx(RecRef_LRR, false);
        // ...[fashion-documents]

        //BEDAV FD 01.02.17...
        MaterialDescription_LT.Reset();
        MaterialDescription_LT.SetRange("Source Code", Code);
        MaterialDescription_LT.SetRange(Type, MaterialDescription_LT.Type::Material);
        MaterialDescription_LT.DeleteAll();
        //...BEDAV FD 01.02.17
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

