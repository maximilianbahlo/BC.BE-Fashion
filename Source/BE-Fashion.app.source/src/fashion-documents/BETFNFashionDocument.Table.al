#if ONPREM
/// <summary>
/// [fashion-documents]
/// Modules: [shipping-label]
/// </summary>
table 5232722 "BET FN Fashion Document"
{
    // FN Keys:
    // beterna CLI 05.11.2018 #1062: Source Field 1,Source Field 2,Source Field 3,Source Field 4,Source Table
    // 
    // BEDAV DAN 15.04.2014 Neu erstellt für [fashion-documents]
    // BEDAV SF 17.04.15 BC
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV DAN 11.11.16 MediaSet auf Artikel synchronisieren mit ShowOnCard
    // BEDAV USC 29.12.16 Feld "Attachment Type Description" Text30 => Text50 (#785)
    // beterna DAN 18.05.17 #896 Überarbeitung FN-Dokumentverwaltung neue Felder 25,26 für Blättern und Farbbilder des Artikels
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung neue Felder 100,101 für Filterübergabe
    // beterna OST 12.01.18 [be-commerce]-Umstellung auf Events
    // beterna DAN 29.03.18 Feld 27 Externe Verknüpfunksart
    // beterna CLI 05.11.2018 #1062 Key changed "Show on Card - OnValidate"

    Caption = 'Fashion Document';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            NotBlank = true;
        }
        field(3; Description; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Storage Type"; Enum "BET FN Fashion Doc. Storage Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Type';
        }
        field(5; "Storage Pointer"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Pointer';

            trigger OnValidate()
            var
                FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                StorageTypeErr: Label 'The storage type of this attachment type cannot be embedded.';
                StorageTypeEmptyErr: Label 'The attachment type cannot be empty.';
            begin
                // if (xRec."Storage Pointer" <> Rec."Storage Pointer") and ("Storage Pointer" <> '') then begin
                //FashionDocumentMgt_LC.CheckURL("Storage Pointer");
                // end;
                if Rec."Attachment Type" = '' then
                    Error(StorageTypeEmptyErr);
                if Rec."Storage Type" = Rec."Storage Type"::Embedded then
                    Error(StorageTypeErr);
            end;
        }
        field(6; "File Name"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(8; "Original File Name"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Original File Name';
        }
        field(9; "Read Only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Read Only';
        }
        field(10; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
            Editable = false;
            //TableRelation = Object.ID WHERE(Type = CONST(Table));
            TableRelation = AllObj."Object ID" WHERE("Object Type" = const(Table));
        }
        field(11; "Source Field 1"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(12; "Source Field 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 2';
            Editable = false;
        }
        field(13; "Source Field 3"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 3';
            Editable = false;
        }
        field(14; "Source Field 4"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 4';
            Editable = false;
        }
        field(15; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';

            trigger OnLookup()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                Colour_LT: Record "BET FN Colour";
            begin
                if "Source Table" = Database::Item then begin
                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.FilterGroup(2);
                    ColoursAssigned_LT.SetRange("Item No.", "Source Field 1");
                    ColoursAssigned_LT.FilterGroup(0);
                    if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then
                        Validate("Colour Code", ColoursAssigned_LT."Colour Code");
                end else begin
                    if Page.RunModal(0, Colour_LT) = Action::LookupOK then
                        Validate("Colour Code", Colour_LT.Code);
                end;
            end;

            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                Colour_LT: Record "BET FN Colour";
                FieldMustNotBeSetErr: Label '%1 must not be set if you want to remove the colour code.', Comment = '%1';
                ColourNotFoundErr: Label 'Colour %1 is not assigned to item %2.', Comment = '%1 %2';
            begin
                if "Colour Code" <> '' then begin
                    if "Source Table" = Database::Item then begin
                        ColoursAssigned_LT.Reset();
                        ColoursAssigned_LT.SetRange("Item No.", "Source Field 1");
                        ColoursAssigned_LT.SetRange("Colour Code", "Colour Code");
                        if ColoursAssigned_LT.IsEmpty() then
                            Error(ColourNotFoundErr, "Colour Code", "Source Field 1");
                    end else begin
                        Colour_LT.Get("Colour Code");
                    end;
                end;

                if "Show in Colours Assigned" and ("Colour Code" = '') then
                    Error(FieldMustNotBeSetErr, FieldCaption("Show in Colours Assigned"));
            end;
        }
        field(16; "Output Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Output Sequence';
        }
        field(17; "Delete Not Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Not Allowed';
        }
        field(18; "Default Picture"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Picture';

            trigger OnValidate()
            var
                FashionDocument_LT: Record "BET FN Fashion Document";
                FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
            begin
                if "Default Picture" then begin
                    if not FashionDocumentMgt_LC.IsPicture(Rec) then
                        Error(OptionNotAllowedErr, FieldCaption("Default Picture"));
                end;

                // Picture on Item card must always be used for scroling
                "Use for Factbox Scrolling" := true;

                // Reset "Show in Item Card" for all other pictures
                if "Default Picture" then begin
                    FashionDocument_LT.Reset();
                    FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");
                    FashionDocument_LT.SetFilter("Entry No.", '<>%1', "Entry No.");
                    FashionDocument_LT.SetRange("Source Table", "Source Table");
                    FashionDocument_LT.SetRange("Source Field 1", "Source Field 1");
                    FashionDocument_LT.SetRange("Source Field 2", "Source Field 2");
                    FashionDocument_LT.SetRange("Source Field 3", "Source Field 3");
                    FashionDocument_LT.SetRange("Source Field 4", "Source Field 4");
                    FashionDocument_LT.SetRange("Default Picture", true);
                    FashionDocument_LT.LockTable();
                    if not FashionDocument_LT.IsEmpty() then
                        FashionDocument_LT.ModifyAll("Default Picture", false);
                end;

                // Update media field on source table
                FashionDocumentMgt_LC.UpdateMediaOnSourceTable(Rec);
            end;
        }
        field(19; "Attachment Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" WHERE("Source Table" = FIELD("Source Table"));

            trigger OnValidate()
            var
                FashionDocTypesAssigned_LT: Record "BET FN Fashion Doc Typ Assgd";
                BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
                FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                FileuploadSupportBlobOnlyErr: Label 'The storage type of this attachment type is defined as embedded. It cannot be used because a storage pointer exists.';
                EmbeddedFileExistsErr: Label 'The storage type of this attachment type is defined as external. It cannot be used because an embedded file exists.';
            begin
                if (xRec."Attachment Type" <> Rec."Attachment Type") and ("Attachment Type" <> '') then begin
                    BETFNFashionDocTypAssgd.Get(Rec."Source Table", Rec."Attachment Type");

                    // embedded cannot be used with a storage pointer
                    if (Rec."Storage Pointer" <> '') and (BETFNFashionDocTypAssgd."Storage Type" = BETFNFashionDocTypAssgd."Storage Type"::Embedded) then
                        Error(FileuploadSupportBlobOnlyErr);

                    // external cannot be used with a mediaset
                    if (Rec.Media.Count > 0) and (BETFNFashionDocTypAssgd."Storage Type" <> BETFNFashionDocTypAssgd."Storage Type"::Embedded) then
                        Error(EmbeddedFileExistsErr);

                    Rec."Storage Type" := BETFNFashionDocTypAssgd."Storage Type";
                end;

                "Use for Factbox Scrolling" := false;
                if FashionDocumentMgt_LC.IsPicture(Rec) then
                    if FashionDocTypesAssigned_LT.Get("Source Table", "Attachment Type") then
                        "Use for Factbox Scrolling" := FashionDocTypesAssigned_LT."Set Use for Factbox Scrolling";
            end;
        }
        field(20; "Attachment Type Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Attachment Type".Description WHERE(Code = FIELD("Attachment Type")));
            Caption = 'Attachment Type Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Preview Picture"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(25; "Show in Colours Assigned"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show in Colours Assigned';

            trigger OnValidate()
            var
                FashionDocument_LT: Record "BET FN Fashion Document";
                FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
                FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
                ChooseColourCodeErr: Label 'Please choose a Colour Code first.';
            begin
                // Colours assigned must be used with media fields
                FashionDocumentSourceTables_LT.Get("Source Table");
                FashionDocumentSourceTables_LT.Testfield("Use Media on Source Table", true);

                if "Show in Colours Assigned" then begin
                    if not FashionDocumentMgt_LC.IsPicture(Rec) then
                        Error(OptionNotAllowedErr, FieldCaption("Show in Colours Assigned"));

                    if "Colour Code" = '' then
                        Error(ChooseColourCodeErr);

                    FashionDocument_LT.Reset();
                    FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                    FashionDocument_LT.SetFilter("Entry No.", '<>%1', "Entry No.");
                    FashionDocument_LT.SetRange("Source Table", "Source Table");
                    FashionDocument_LT.SetRange("Source Field 1", "Source Field 1");
                    FashionDocument_LT.SetRange("Source Field 2", "Source Field 2");
                    FashionDocument_LT.SetRange("Source Field 3", "Source Field 3");
                    FashionDocument_LT.SetRange("Source Field 4", "Source Field 4");
                    FashionDocument_LT.SetRange("Colour Code", "Colour Code");
                    FashionDocument_LT.SetRange("Show in Colours Assigned", true);
                    FashionDocument_LT.LockTable();
                    if not FashionDocument_LT.IsEmpty() then
                        FashionDocument_LT.ModifyAll("Show in Colours Assigned", false);

                    // Update media field on colours assigned table with picture from this fashion document
                    FashionDocumentMgt_LC.UpdateMediaOnColoursAssignedFromItem(Rec);
                end else
                    // Delete media field on colours assigned table
                    FashionDocumentMgt_LC.DeleteMediaOnColoursAssigned(Rec);
            end;
        }
        field(26; "Use for Factbox Scrolling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use for Scrolling';
            InitValue = false;

            trigger OnValidate()
            var
                FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                OnlyAllowedForTypeErr: Label 'The option ''%1'' is only allowed for pictures of type *.jpg and *.png.', Comment = '%1';
            begin
                if "Use for Factbox Scrolling" then
                    if not FashionDocumentMgt_LC.IsPicture(Rec) then
                        Error(OnlyAllowedForTypeErr, FieldCaption("Use for Factbox Scrolling"));
            end;
        }
        field(27; Media; MediaSet)
        {
            DataClassification = CustomerContent;
            Caption = 'Media';
        }
        #region [shipping-label]
        field(5032700; "Tracking-ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking-ID';
        }
        #endregion [shipping-label]
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table")
        {
        }
        key(Key3; "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table", "Default Picture", "Show in Colours Assigned", "Output Sequence")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; Media, "Attachment Type", Description, "Colour Code")
        {

        }
    }

    trigger OnDelete()
    begin
        TestField("Delete Not Allowed", false);
    end;

    trigger OnInsert()
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
    begin
        if "Entry No." = 0 then begin
            FashionDocument_LT.LockTable();
            if FashionDocument_LT.FindLast() then
                "Entry No." := FashionDocument_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end;
    end;

    trigger OnModify()
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
    begin
        if (xRec."Storage Pointer" <> Rec."Storage Pointer") and ("Storage Pointer" <> '') then
            FashionDocumentMgt_LC.GetImageFromURLForFashionDocument(Rec);
    end;
}
#endif