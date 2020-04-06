table 5232722 "Fashion Document"
{
    // FN Keys:
    // beterna CLI 05.11.2018 #1062: Source Field 1,Source Field 2,Source Field 3,Source Field 4,Source Table
    // 
    // BEDAV DAN 15.04.2014 Neu erstellt für FDOC
    // BEDAV SF 17.04.15 BC
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV DAN 11.11.16 MediaSet auf Artikel synchronisieren mit ShowOnCard
    // BEDAV USC 29.12.16 Feld "Attachment Type Description" Text30 => Text50 (#785)
    // beterna DAN 18.05.17 #896 Überarbeitung FN-Dokumentverwaltung neue Felder 25,26 für Blättern und Farbbilder des Artikels
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung neue Felder 100,101 für Filterübergabe
    // beterna OST 12.01.18 BE.Commerce-Umstellung auf Events
    // beterna DAN 29.03.18 Feld 27 Externe Verknüpfunksart
    // beterna CLI 05.11.2018 #1062 Key changed "Show on Card - OnValidate"

    Caption = 'Fashion Document';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Attachment; BLOB)
        {
            Caption = 'Attachment';
        }
        field(3; Description; Text[150])
        {
            Caption = 'Description';
        }
        field(4; "Storage Type"; Option)
        {
            Caption = 'Storage Type';
            OptionCaption = 'Embedded,External';
            OptionMembers = Embedded,External;
        }
        field(5; "Storage Pointer"; Text[250])
        {   // #todo rename url
            Caption = 'Storage Pointer';
        }
        field(6; "File Name"; Text[150])
        {
            Caption = 'File Name';
        }
        field(8; "Original File Name"; Text[150])
        {
            Caption = 'Original File Name';
        }
        field(9; "Read Only"; Boolean)
        {
            Caption = 'Read Only';
        }
        field(10; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            Editable = false;
            TableRelation = Object.ID WHERE(Type = CONST(Table));
        }
        field(11; "Source Field 1"; Text[30])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(12; "Source Field 2"; Text[30])
        {
            Caption = 'Source No. 2';
            Editable = false;
        }
        field(13; "Source Field 3"; Text[30])
        {
            Caption = 'Source No. 3';
            Editable = false;
        }
        field(14; "Source Field 4"; Text[30])
        {
            Caption = 'Source No. 4';
            Editable = false;
        }
        field(15; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';

            trigger OnLookup()
            var
                ColoursAssigned_LT: Record "Colours Assigned";
                Colour_LT: Record Colour;
            begin
                if "Source Table" = Database::Item then begin
                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.FilterGroup(2);
                    ColoursAssigned_LT.SetRange("Item No.", "Source Field 1");
                    ColoursAssigned_LT.FilterGroup(0);
                    if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then
                        Validate("Colour Code", ColoursAssigned_LT."Colour Code");
                end else
                    if Page.RunModal(0, Colour_LT) = Action::LookupOK then
                        Validate("Colour Code", Colour_LT.Code);
            end;

            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "Colours Assigned";
                Colour_LT: Record Colour;
                FieldMustNotBeSetErr: Label '%1 must not be set if you want to remove the colour code.', Comment = '%1';
                ColourNotFoundErr: Label 'Colour %1 is not assigned to item %2.', Comment = '%1 %2';
            begin
                if "Colour Code" <> '' then
                    if "Source Table" = Database::Item then begin
                        ColoursAssigned_LT.Reset();
                        ColoursAssigned_LT.SetRange("Item No.", "Source Field 1");
                        ColoursAssigned_LT.SetRange("Colour Code", "Colour Code");
                        if ColoursAssigned_LT.IsEmpty() then
                            Error(ColourNotFoundErr, "Colour Code", "Source Field 1");
                    end else
                        Colour_LT.Get("Colour Code");

                if "Show in Colours Assigned" and ("Colour Code" = '') then
                    Error(FieldMustNotBeSetErr, FieldCaption("Show in Colours Assigned"));
            end;
        }
        field(16; "Output Sequence"; Integer)
        {
            Caption = 'Output Sequence';
        }
        field(17; "Delete Not Allowed"; Boolean)
        {
            Caption = 'Delete Not Allowed';
        }
        field(18; "Default Picture"; Boolean)
        {
            Caption = 'Default Picture';

            trigger OnValidate()
            var
                FashionDocument_LT: Record "Fashion Document";
                FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
            begin
                if "Default Picture" then
                    if not FashionDocumentMgt_LC.IsPicture(Rec) then
                        Error(OptionNotAllowedErr, FieldCaption("Default Picture"));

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
                    if not FashionDocument_LT.IsEmpty() then
                        FashionDocument_LT.ModifyAll("Default Picture", false);
                end;

                // Update media field on source table
                FashionDocumentMgt_LC.UpdateMediaOnSourceTable(Rec);
            end;
        }
        field(19; "Attachment Type"; Code[10])
        {
            Caption = 'Attachment Type';
            TableRelation = "Fashion Doc. Types Assigned"."Attachment Type" WHERE("Source Table" = FIELD("Source Table"));

            trigger OnValidate()
            var
                FashionDocTypesAssigned_LT: Record "Fashion Doc. Types Assigned";
                FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
            begin
                "Use for Factbox Scrolling" := false;
                if FashionDocumentMgt_LC.IsPicture(Rec) then
                    if FashionDocTypesAssigned_LT.Get("Source Table", "Attachment Type") then
                        "Use for Factbox Scrolling" := FashionDocTypesAssigned_LT."Set Use for Factbox Scrolling";
            end;
        }
        field(20; "Attachment Type Description"; Text[50])
        {
            CalcFormula = Lookup ("Attachment Type".Description WHERE(Code = FIELD("Attachment Type")));
            Caption = 'Attachment Type Description';
            Description = 'BEDAV USC 29.12.16 Text30=>Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Preview Picture"; BLOB)
        {
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(22; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(23; "Last Time Modified"; Time)
        {
            Caption = 'Last Time Modified';
            Editable = false;
        }
        field(24; "Last User Modified"; Code[50])
        {
            Caption = 'Last User Modified';
            Editable = false;
        }
        field(25; "Show in Colours Assigned"; Boolean)
        {
            Caption = 'Show in Colours Assigned';

            trigger OnValidate()
            var
                FashionDocument_LT: Record "Fashion Document";
                FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
                ChooseColourCodeErr: Label 'Please choose Colour Code first.';
            begin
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
                    if not FashionDocument_LT.IsEmpty() then
                        FashionDocument_LT.ModifyAll("Default Picture", false);
                end;

                // Update media field on colours assigned table
                FashionDocumentMgt_LC.UpdateMediaOnColoursAssigned(Rec);
            end;
        }
        field(26; "Use for Factbox Scrolling"; Boolean)
        {
            Caption = 'Use for Scrolling';
            InitValue = false;

            trigger OnValidate()
            var
                FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                OnlyAllowedForTypeErr: Label 'The option ''%1'' is only allowed for pictures of type *.jpg and *.png.', Comment = '%1';
            begin
                if "Use for Factbox Scrolling" then
                    if not FashionDocumentMgt_LC.IsPicture(Rec) then
                        Error(OnlyAllowedForTypeErr, FieldCaption("Use for Factbox Scrolling"));
            end;
        }
        field(27; Media; Media)
        {
            Caption = 'Media';
        }
        field(100; "Item Filter"; Code[20])
        {
            Caption = 'Artikelfilter';
            FieldClass = FlowFilter;
        }
        field(101; "Colour Filter"; Code[10])
        {
            Caption = 'Farbfilter';
            FieldClass = FlowFilter;
        }
        field(5032700; "Tracking-ID"; Text[30])
        {
            Caption = 'Tracking-ID';
            Description = 'SAL';
        }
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
    }

    trigger OnDelete()
    begin
        TestField("Delete Not Allowed", false);
    end;

    trigger OnInsert()
    var
        FashionDocument_LT: Record "Fashion Document";
    begin
        if "Entry No." = 0 then begin
            FashionDocument_LT.LockTable();
            if FashionDocument_LT.FindLast() then
                "Entry No." := FashionDocument_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end;

        "Last Date Modified" := Today();
        "Last Time Modified" := Time();
        "Last User Modified" := UserId();
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := Today();
        "Last Time Modified" := Time();
        "Last User Modified" := UserId();
    end;
}

