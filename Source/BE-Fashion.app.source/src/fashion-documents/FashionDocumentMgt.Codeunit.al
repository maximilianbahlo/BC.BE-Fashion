codeunit 5232724 "Fashion Document Mgt."
{
    // BEDAV DAN 15.04.2014 Neu erstellt für FDOC
    // FN TB 12.08.14 neue Funktion GetPictureForRecord um Artikelbilder für Reports zu holen
    // BEDAV THK 29.01.16 - Ticket 598: Fkt. ImportFolderFromDocumentPage() -> DotNet-Vars mit Eigenschaft RunOnClient = Yes belegt
    // BEDAV SF 19.02.16 new fkt MultiImportNewFileWithSourceArray
    // BEDAV SF 09.03.16 new fkt. CopyFashionDocuments
    // BEDAV HW 12.09.16 new fkt. GetPictureFromItem + Aufruf in GetPictureForRecord
    // BEDAV DAN 08.11.16 Erweiterung Fashion Documents um MediaSet/Kamera + Löschen der Serverdatei
    // BEDAV DAN 17.11.16 Funktionen für Artikelbild
    // BEDAV DAN 18.11.16 #772 Anpassung Kopieren Fashion Documents, Datei immer einfügen, ohne Pfadprüfung
    // BEDAV DAN 06.12.16 Löschen von Dokumenten beim Löschen des Artikels darf nicht auf den Artikel schreiben
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung
    // beterna KWE 16.08.17 Funktionen GetBase64StringFromFashionDocument, ConvertFashionDocImageToBase64BigText und ConvertFashionDocPDFToBase64BigText aus ZN uebernommen
    // beterna DAN 29.03.18 http-Links
    // beterna DAN 05.04.18 Beachten der Felder Use Media on Source Table und Delete Tenant Media Blob der Tabelle Fashion Document Source Tables
    // beterna KWE 12.06.18 #Dateiupload, ImportBlob hinzugefügt
    // beterna CLI 05.11.2018 #1062 Key changed CheckHasDocument, GetNoOfDocuments, GetShowOnCardDocument, RemoveDocumentsforRec
    // beterna KWE 31.01.19 FileDrop Fehler bei großen Dateien behoben
    // beterna CLI 06.03.19 Code-Isolierung: Aufruf in Fkt. "OpenDocument" angepasst
    // beterna KWE 23.04.19 - Code-Isolierung: File-Methoden entfernt und auf Streams umgestellt


    trigger OnRun()
    begin
    end;

    var
        CalledFromItemDelete_G: Boolean;

    [Scope('OnPrem')]
    procedure EditFashionDocuments(RecRef_PRR: RecordRef)
    var
        FashionDocuments_LP: Page "Fashion Documents";
    begin
        //Aufruffunktion zur Anzeige der Fashion Documents
        FashionDocuments_LP.EditFashionDocuments(RecRef_PRR);
        FashionDocuments_LP.ManageColumns(RecRef_PRR);
        FashionDocuments_LP.Run();
    end;

    [Scope('OnPrem')]
    procedure FillFashionDocumentsArray(RecRef_PRR: RecordRef; var FashionDocumentsArray_P: array[4, 3] of Text; var OptionValueCaption_P: array[4] of Text)
    var
        ConfigValidateManagement_LC: Codeunit "Config. Validate Management";
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        i: Integer;
        OptionValue_L: Integer;
        OnlyDesignedForKeyFieldsErr: Label 'Fashion Extended Text is currently designed only for %1 key fields.', Comment = '%1';
    begin
        //Text-Array befüllen inkl. Feld-Name und Caption
        Clear(FashionDocumentsArray_P);
        Clear(OptionValueCaption_P);

        KeyRef_LKR := RecRef_PRR.KeyIndex(1);
        if ArrayLen(FashionDocumentsArray_P) < KeyRef_LKR.FieldCount() then
            Error(OnlyDesignedForKeyFieldsErr, ArrayLen(FashionDocumentsArray_P));

        for i := 1 to KeyRef_LKR.FieldCount() do begin
            FieldRef_LFR := KeyRef_LKR.FieldIndex(i);
            FashionDocumentsArray_P[i] [1] := FieldRef_LFR.Name();
            FashionDocumentsArray_P[i] [2] := FieldRef_LFR.Caption();
            case Format(FieldRef_LFR.Type()) of
                'Option':
                    begin
                        OptionValue_L := ConfigValidateManagement_LC.GetOptionNo(Format(FieldRef_LFR.Value()), FieldRef_LFR);
                        FashionDocumentsArray_P[i] [3] := Format(OptionValue_L);
                    end
                else
                    FashionDocumentsArray_P[i] [3] := Format(FieldRef_LFR.Value());
            end;
            OptionValueCaption_P[i] := Format(FieldRef_LFR.Value());
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFashionDocumentsArrayPK(RecRef_PRR: RecordRef; var PK_P: array[4] of Text)
    var
        ConfigValidateManagement_LC: Codeunit "Config. Validate Management";
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        i: Integer;
        OptionValue_L: Integer;
        OnlyDesignedForKeyFieldsErr: Label 'Fashion Extended Text is currently designed only for %1 key fields.', Comment = '%1';
    begin
        //Text-Array befüllen - nur PK-Felder
        Clear(PK_P);

        KeyRef_LKR := RecRef_PRR.KeyIndex(1);
        if ArrayLen(PK_P) < KeyRef_LKR.FieldCount() then
            Error(OnlyDesignedForKeyFieldsErr, ArrayLen(PK_P));

        for i := 1 to KeyRef_LKR.FieldCount() do begin
            FieldRef_LFR := KeyRef_LKR.FieldIndex(i);
            case Format(FieldRef_LFR.Type()) of
                'Option':
                    begin
                        OptionValue_L := ConfigValidateManagement_LC.GetOptionNo(Format(FieldRef_LFR.Value()), FieldRef_LFR);
                        PK_P[i] := Format(OptionValue_L);
                    end
                else
                    PK_P[i] := Format(FieldRef_LFR.Value());
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckHasDocument(RecRef_PRR: RecordRef): Boolean
    var
        FashionDocument_LT: Record "Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
    begin
        //Prüfe, ob Dokumente existieren
        FashionDocument_LT.Reset();
        // beterna CLI 05.11.2018 #1062...
        //FashionDocument_LT.SETCURRENTKEY("Source Table","Source Field 1","Source Field 2","Source Field 3","Source Field 4");
        FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");
        // ...beterna CLI 05.11.2018
        FashionDocument_LT.SetRange("Source Table", RecRef_PRR.Number());

        FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);

        for i := 1 to ArrayLen(PK_L) do
            case i of
                1:
                    FashionDocument_LT.SetRange("Source Field 1", PK_L[i]);
                2:
                    FashionDocument_LT.SetRange("Source Field 2", PK_L[i]);
                3:
                    FashionDocument_LT.SetRange("Source Field 3", PK_L[i]);
                4:
                    FashionDocument_LT.SetRange("Source Field 4", PK_L[i]);
            end;

        exit(not FashionDocument_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure GetShowOnCardDocument(RecRef_PRR: RecordRef; var FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        i: Integer;
        PK_L: array[4] of Text;
    begin
        //Hole Dokument zur Anzeige
        FashionDocument_PT.Reset();
        // beterna CLI 05.11.2018 #1062...
        //FashionDocument_PT.SETCURRENTKEY("Source Table","Source Field 1","Source Field 2","Source Field 3","Source Field 4");
        FashionDocument_PT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");
        // ...beterna CLI 05.11.2018
        FashionDocument_PT.SetRange("Source Table", RecRef_PRR.Number());
        FashionDocument_PT.SetRange("Show on Card", true);

        FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);

        for i := 1 to ArrayLen(PK_L) do
            case i of
                1:
                    FashionDocument_PT.SetRange("Source Field 1", PK_L[i]);
                2:
                    FashionDocument_PT.SetRange("Source Field 2", PK_L[i]);
                3:
                    FashionDocument_PT.SetRange("Source Field 3", PK_L[i]);
                4:
                    FashionDocument_PT.SetRange("Source Field 4", PK_L[i]);
            end;

        if FashionDocument_PT.FindFirst() then begin
            FashionDocument_PT.SetRecFilter();
            exit(true);
        end else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetNoOfDocuments(RecRef_PRR: RecordRef): Integer
    var
        FashionDocument_LT: Record "Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
    begin
        //Hole Anzahl Dokumente
        FashionDocument_LT.Reset();
        // beterna CLI 05.11.2018 #1062...
        //FashionDocument_LT.SETCURRENTKEY("Source Table","Source Field 1","Source Field 2","Source Field 3","Source Field 4");
        FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");
        // ...beterna CLI 05.11.2018
        FashionDocument_LT.SetRange("Source Table", RecRef_PRR.Number());

        FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);

        for i := 1 to ArrayLen(PK_L) do
            case i of
                1:
                    FashionDocument_LT.SetRange("Source Field 1", PK_L[i]);
                2:
                    FashionDocument_LT.SetRange("Source Field 2", PK_L[i]);
                3:
                    FashionDocument_LT.SetRange("Source Field 3", PK_L[i]);
                4:
                    FashionDocument_LT.SetRange("Source Field 4", PK_L[i]);
            end;

        if not FashionDocument_LT.IsEmpty() then
            exit(FashionDocument_LT.Count());
    end;

    [Scope('OnPrem')]
    procedure GetNoOfScrollDocuments(RecRef_PRR: RecordRef): Integer
    var
        FashionDocument_LT: Record "Fashion Document";
        FashionDocument2_LT: Record "Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
        ShowOnCardCount_L: Integer;
    begin
        //beterna DAN 27.07.17 Holt Anzahl der zug. Bilder für einen RecRef

        //Hole Anzahl Dokumente
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");

        //Abweichende Verarbeitung, wenn RecRef = Fashion Document Record
        if RecRef_PRR.Number() = Database::"Fashion Document" then begin
            RecRef_PRR.SetTable(FashionDocument2_LT);
            FashionDocument_LT.SetRange("Source Table", FashionDocument2_LT."Source Table");
            FashionDocument_LT.SetRange("Show on Card", true);
            FashionDocument_LT.SetRange("Source Field 1", FashionDocument2_LT."Source Field 1");
            FashionDocument_LT.SetRange("Source Field 2", FashionDocument2_LT."Source Field 2");
            FashionDocument_LT.SetRange("Source Field 3", FashionDocument2_LT."Source Field 3");
            FashionDocument_LT.SetRange("Source Field 4", FashionDocument2_LT."Source Field 4");
        end else begin
            FashionDocument_LT.SetRange("Source Table", RecRef_PRR.Number());
            FashionDocument_LT.SetRange("Show on Card", true);

            FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);

            for i := 1 to ArrayLen(PK_L) do
                case i of
                    1:
                        FashionDocument_LT.SetRange("Source Field 1", PK_L[i]);
                    2:
                        FashionDocument_LT.SetRange("Source Field 2", PK_L[i]);
                    3:
                        FashionDocument_LT.SetRange("Source Field 3", PK_L[i]);
                    4:
                        FashionDocument_LT.SetRange("Source Field 4", PK_L[i]);
                end;
        end;

        //Holt zuerst den Anhang mit "Auf Karte anzeigen"
        if FashionDocument_LT.FindFirst() then begin
            ShowOnCardCount_L := 1;
            FashionDocument_LT.SetFilter("Entry No.", '<>%1', FashionDocument_LT."Entry No.");
        end;

        FashionDocument_LT.SetRange("Show on Card");
        FashionDocument_LT.SetRange("Use for Scrolling", true);

        //Holt dann die restlichen zum Blättern markierten Anhänge
        if not FashionDocument_LT.IsEmpty() then
            exit(FashionDocument_LT.Count() + ShowOnCardCount_L)
        else
            exit(ShowOnCardCount_L);
    end;

    [Scope('OnPrem')]
    procedure GetTempScrollDocuments(RecRef_PRR: RecordRef; var FashionDocuments_PTT: Record "Fashion Document")
    var
        FashionDocument_LT: Record "Fashion Document";
        FashionDocument2_LT: Record "Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
        ShowOnCardCount_L: Integer;
        Sequence_L: Integer;
    begin
        //beterna DAN 27.07.17 Überführt Anzahl der zug. Bilder in temp. Tabelle
        if not FashionDocuments_PTT.IsTemporary() then
            exit;

        FashionDocuments_PTT.Reset();
        FashionDocuments_PTT.DeleteAll();

        //Hole Anzahl Dokumente
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");

        //Unterschiedlicher Filter, wenn RecRef = Fashion Document
        if RecRef_PRR.Number() = Database::"Fashion Document" then begin
            RecRef_PRR.SetTable(FashionDocument2_LT);
            FashionDocument_LT.SetRange("Source Table", FashionDocument2_LT."Source Table");
            FashionDocument_LT.SetRange("Show on Card", true);
            FashionDocument_LT.SetRange("Source Field 1", FashionDocument2_LT."Source Field 1");
            FashionDocument_LT.SetRange("Source Field 2", FashionDocument2_LT."Source Field 2");
            FashionDocument_LT.SetRange("Source Field 3", FashionDocument2_LT."Source Field 3");
            FashionDocument_LT.SetRange("Source Field 4", FashionDocument2_LT."Source Field 4");
        end else begin
            FashionDocument_LT.SetRange("Source Table", RecRef_PRR.Number());
            FashionDocument_LT.SetRange("Show on Card", true);

            FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);

            for i := 1 to ArrayLen(PK_L) do
                case i of
                    1:
                        FashionDocument_LT.SetRange("Source Field 1", PK_L[i]);
                    2:
                        FashionDocument_LT.SetRange("Source Field 2", PK_L[i]);
                    3:
                        FashionDocument_LT.SetRange("Source Field 3", PK_L[i]);
                    4:
                        FashionDocument_LT.SetRange("Source Field 4", PK_L[i]);
                end;
        end;

        //Holt zuerst den Anhang mit "Auf Karte anzeigen"
        if FashionDocument_LT.FindFirst() then begin
            ShowOnCardCount_L := 1;
            FashionDocuments_PTT.Init();
            FashionDocuments_PTT.TransferFields(FashionDocument_LT);
            Sequence_L := 1;
            FashionDocuments_PTT."Output Sequence" := Sequence_L;
            FashionDocuments_PTT.Insert();
            FashionDocument_LT.SetFilter("Entry No.", '<>%1', FashionDocument_LT."Entry No.");
        end;

        FashionDocument_LT.SetRange("Show on Card");
        FashionDocument_LT.SetRange("Use for Scrolling", true);

        //Holt dann die restlichen zum Blättern markierten Anhänge
        if FashionDocument_LT.FindSet() then
            repeat
                FashionDocuments_PTT.Init();
                FashionDocuments_PTT.TransferFields(FashionDocument_LT);
                Sequence_L += 1;
                FashionDocuments_PTT."Output Sequence" := Sequence_L;
                FashionDocuments_PTT.Insert();
            until FashionDocument_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetTempScrollDocItemColour(ItemNo_P: Code[20]; ColourCode_P: Code[10]; var FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        FashionDocument_LT: Record "Fashion Document";
        RecRef_LRR: RecordRef;
    begin
        if not FashionDocument_PT.IsTemporary() then
            exit;

        FashionDocument_PT.Reset();
        FashionDocument_PT.DeleteAll();

        GetColourPicture(ItemNo_P, ColourCode_P, FashionDocument_LT);
        RecRef_LRR.GetTable(FashionDocument_LT);
        if RecRef_LRR.Number() <> 0 then begin
            GetTempScrollDocuments(RecRef_LRR, FashionDocument_PT);
            FashionDocument_PT.SetRange("Show on Card", true);
            if FashionDocument_PT.FindFirst() then;
            FashionDocument_PT.SetRange("Show on Card");
        end;

        exit(not FashionDocument_PT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure IsFlowFilterMode(var FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        IsFlowfiltermode_L: Boolean;
    begin
        with FashionDocument_PT do begin
            FilterGroup(4);
            IsFlowfiltermode_L := GetFilter("Item Filter") <> '';
            FilterGroup(0);
            exit(IsFlowfiltermode_L);
        end;
    end;

    [Scope('OnPrem')]
    procedure IsFromExternalDocuments(var FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        IsExternalDocumentMode_L: Boolean;
    begin
        with FashionDocument_PT do begin
            FilterGroup(4);
            IsExternalDocumentMode_L := GetFilter("Entry No.") <> '';
            FilterGroup(0);
            exit(IsExternalDocumentMode_L);
        end;
    end;

    [Scope('OnPrem')]
    procedure ImportNewFileWithSourceArray(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer; Filename_P: Text)
    var
        FashionDocument_LT: Record "Fashion Document";
        i: Integer;
        CreatingNewDocumentErr: Label 'Error creating new document.';
    begin
        //Anlage neues Dokument und Aufruf der Upload-Funktion
        FashionDocument_LT.Init();
        FashionDocument_LT."Entry No." := 0;

        FashionDocument_LT."Source Table" := TableNo_P;
        for i := 1 to ArrayLen(SourceArray_P) do
            case i of
                1:
                    FashionDocument_LT."Source Field 1" := SourceArray_P[i] [3];
                2:
                    FashionDocument_LT."Source Field 2" := SourceArray_P[i] [3];
                3:
                    FashionDocument_LT."Source Field 3" := SourceArray_P[i] [3];
                4:
                    FashionDocument_LT."Source Field 4" := SourceArray_P[i] [3];
            end;

        FashionDocument_LT.Insert(true);
        if not ImportNewFile(FashionDocument_LT, false, '', false) then
            Error(CreatingNewDocumentErr);
    end;

    local procedure ImportNewFile(var FashionDocument_PT: Record "Fashion Document"; Overwrite_P: Boolean; PictureName_P: Text; FromCamera_P: Boolean): Boolean
    var
        FashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";
        FileManagement_LC: Codeunit "File Management";
        TempBlob_LC: Codeunit "Temp Blob";
        InStream_L: InStream;
        OutStream_L: OutStream;
        FileName_L: Text;
        FileuploadSupportBlobOnlyErr: Label 'Fileupload only supported as BLOB import.';
    begin
        FashionDocument_PT.TestField("Read Only", false);

        //Hole Steuertabelle
        FashionDocumentSourceTables_LT.Get(FashionDocument_PT."Source Table");

        //Anhangsart
        FashionDocument_PT."Storage Type" := FashionDocumentSourceTables_LT."Document Storage Type";

        // Nur embedded storage erlaubt
        if FashionDocument_PT."Storage Type" <> FashionDocument_PT."Storage Type"::Embedded then
            Error(FileuploadSupportBlobOnlyErr);

        FileName_L := FileManagement_LC.BLOBImportWithFilter(TempBlob_LC, '', '', 'All Files (*.*)|*.*', '*.*');
        if FileName_L <> '' then begin
            LastIndexOf(FileName_L, '\');
            FashionDocument_PT."File Name" := FileName_L;
            FashionDocument_PT."Original File Name" := FileName_L;
            if FashionDocument_PT.Description = '' then
                FashionDocument_PT.Description := FileName_L;
            LastIndexOf(FileName_L, '.');
            FashionDocument_PT."File Extension" := FileName_L;
            FashionDocument_PT."Storage Pointer" := '';

            TempBlob_LC.CreateInStream(InStream_L);
            FashionDocument_PT.Attachment.CreateOutStream(OutStream_L);
            CopyStream(OutStream_L, InStream_L);
            FashionDocument_PT.Modify(true);
            exit(true);
        end;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure CreateNewFashionDocFromRecRef(RecRef_PRR: RecordRef; var FashionDocument_PT: Record "Fashion Document")
    var
        PK_L: array[4] of Text;
        i: Integer;
    begin
        //Anlage neues Dokument aus RecRef
        FashionDocument_PT.Init();
        FashionDocument_PT."Entry No." := 0;

        FashionDocument_PT."Source Table" := RecRef_PRR.Number();

        FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);
        for i := 1 to ArrayLen(PK_L) do
            case i of
                1:
                    FashionDocument_PT."Source Field 1" := PK_L[i];
                2:
                    FashionDocument_PT."Source Field 2" := PK_L[i];
                3:
                    FashionDocument_PT."Source Field 3" := PK_L[i];
                4:
                    FashionDocument_PT."Source Field 4" := PK_L[i];
            end;

        FashionDocument_PT.Insert(true);
    end;

    [Scope('OnPrem')]
    procedure CreateNewDocWithSourceArrayForHyperlink(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer; Hyperlink_P: Text)
    var
        FashionDocument_LT: Record "Fashion Document";
        i: Integer;
        CreatingNewDocumentErr: Label 'Error creating new document.';
    begin
        //Anlage neues Dokument und Aufruf der Upload-Funktion
        FashionDocument_LT.Init();
        FashionDocument_LT."Entry No." := 0;

        FashionDocument_LT."Source Table" := TableNo_P;
        for i := 1 to ArrayLen(SourceArray_P) do
            case i of
                1:
                    FashionDocument_LT."Source Field 1" := SourceArray_P[i] [3];
                2:
                    FashionDocument_LT."Source Field 2" := SourceArray_P[i] [3];
                3:
                    FashionDocument_LT."Source Field 3" := SourceArray_P[i] [3];
                4:
                    FashionDocument_LT."Source Field 4" := SourceArray_P[i] [3];
            end;

        FashionDocument_LT.Insert(true);
        if not AddHyperlink(FashionDocument_LT, Hyperlink_P) then
            Error(CreatingNewDocumentErr);
    end;

    [Scope('OnPrem')]
    procedure AddHyperlink(var FashionDocument_PT: Record "Fashion Document"; Hyperlink_P: Text): Boolean
    begin
        FashionDocument_PT."Storage Type" := FashionDocument_PT."Storage Type"::Hyperlink;
        FashionDocument_PT."Storage Pointer" := Hyperlink_P;
        FashionDocument_PT.Modify();
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportDocumentToClientFile(FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        InStream_L: InStream;
        ExportAttachmentLbl: Label 'Export Attachment';
    begin
        //Dokument exportieren
        if FashionDocument_PT.Attachment.HasValue() then begin
            FashionDocument_PT.Attachment.CreateInStream(InStream_L);
            exit(DownloadFromStream(InStream_L, ExportAttachmentLbl, '', '', FashionDocument_PT."Original File Name")); // BlobExport funktioniert nicht (.NET Fehler)
        end;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure RemoveDocument(var FashionDocument_PT: Record "Fashion Document"; Prompt_P: Boolean) DeleteOK_R: Boolean
    var
        DeleteYesNo_L: Boolean;
        RemoveQst: Label 'Do you want to remove %1?', Comment = '%1';
    begin
        //Entfernen der Datei und des Fashion Documents
        FashionDocument_PT.TestField("Delete Not Allowed", false);

        DeleteOK_R := false;
        DeleteYesNo_L := true;
        if Prompt_P then
            if not Confirm(
                 RemoveQst, false, FashionDocument_PT.TableCaption())
            then
                DeleteYesNo_L := false;

        if DeleteYesNo_L then begin
            // BEDAV DAN 17.11.16..
            // BEDAV DAN 06.12.16..
            //IF FashionDocument_PT."Show on Card" THEN
            if FashionDocument_PT."Show on Card" and not CalledFromItemDelete_G then
                // ..BEDAV DAN 06.12.16
                DeleteMediaOnSourceTable(FashionDocument_PT);
            // ..BEDAV DAN 17.11.16

            FashionDocument_PT.Delete(true);
            DeleteOK_R := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure RemoveDocumentsforRec(RecRef_PRR: RecordRef; ShowWarning_P: Boolean)
    var
        FashionDocument_LT: Record "Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
        DeleteRecordAndAttachmentsQst: Label 'Fashion Document found. Delete Record and Attachments?';
        ExistingDocumentsErr: Label 'Cancelled due to existing documents.';
        DocumentDeletionErr: Label 'Error while deleting document.';
    begin
        //Entfernen aller Dateien und Fashion Dokumente
        FashionDocument_LT.Reset();
        // beterna CLI 05.11.2018 #1062...
        //FashionDocument_LT.SETCURRENTKEY("Source Table","Source Field 1","Source Field 2","Source Field 3","Source Field 4");
        FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");
        // ...beterna CLI 05.11.2018
        FashionDocument_LT.SetRange("Source Table", RecRef_PRR.Number());

        FillFashionDocumentsArrayPK(RecRef_PRR, PK_L);

        for i := 1 to ArrayLen(PK_L) do
            case i of
                1:
                    FashionDocument_LT.SetRange("Source Field 1", PK_L[i]);
                2:
                    FashionDocument_LT.SetRange("Source Field 2", PK_L[i]);
                3:
                    FashionDocument_LT.SetRange("Source Field 3", PK_L[i]);
                4:
                    FashionDocument_LT.SetRange("Source Field 4", PK_L[i]);
            end;

        if not FashionDocument_LT.IsEmpty() then begin
            if ShowWarning_P then
                if not Confirm(DeleteRecordAndAttachmentsQst, false) then
                    Error(ExistingDocumentsErr);

            FashionDocument_LT.FindSet(true, false);
            repeat
                if not RemoveDocument(FashionDocument_LT, false) then
                    Error(DocumentDeletionErr);
            until FashionDocument_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetCalledFromItemDelete(CalledFromItemDelete_P: Boolean)
    begin
        //BEDAV DAN 06.12.16 erstellt
        CalledFromItemDelete_G := CalledFromItemDelete_P;
    end;

    [Scope('OnPrem')]
    procedure GetPictureForRecord(var TempBlob_PT: Record TempBlob; SourceRecRef_PTR: RecordRef): Boolean
    var
        FashionDocument_LT: Record "Fashion Document";
    begin
        // FN TB 12.08.14 ...
        // gleiches Bild andrucken, das auf der Karte angezeigt wird
        if not GetShowOnCardDocument(SourceRecRef_PTR, FashionDocument_LT) then
            // BEDAV USC 14.09.16 Artikelbild prüfen
            if SourceRecRef_PTR.Number() = Database::Item then begin
                GetPictureFromItem(SourceRecRef_PTR, TempBlob_PT);
                exit(TempBlob_PT.Blob.HasValue());
            end else
                // ...BEDAV USC 14.09.16
                exit(false);

        GetPictureFromFDocInBlob(FashionDocument_LT, TempBlob_PT);   //BEDAV DAN 08.11.16 eine Standardfunktion verwenden

        exit(TempBlob_PT.Blob.HasValue());
        // ... FN TB 12.08.14
    end;

    [Scope('OnPrem')]
    procedure CopyFashionDocuments(SourceTable_P: Integer; SourceField1_P: Text[30]; SourceField2_P: Text[30]; SourceField3_P: Text[30]; SourceField4_P: Text[30]; DestinationTable_P: Integer; DestinationField1_P: Text[30]; DestinationField2_P: Text[30]; DestinationField3_P: Text[30]; DestinationField4_P: Text[30]; DeleteSourceDocuments_P: Boolean; Overwrite_P: Boolean)
    var
        FashionDocument_LT: Record "Fashion Document";
        InsertFashionDocument_LT: Record "Fashion Document";
        InsertFashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";
        NextEntryNo_L: Integer;
    begin
        //BEDAV SF 09.03.16
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
        FashionDocument_LT.SetRange("Source Table", SourceTable_P);
        FashionDocument_LT.SetRange("Source Field 1", SourceField1_P);
        FashionDocument_LT.SetRange("Source Field 2", SourceField2_P);
        FashionDocument_LT.SetRange("Source Field 3", SourceField3_P);
        FashionDocument_LT.SetRange("Source Field 4", SourceField4_P);
        if FashionDocument_LT.FindSet() then
            repeat
                //Prüfung ob Datei schon vorhanden!?
                InsertFashionDocument_LT.Reset();
                InsertFashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                InsertFashionDocument_LT.SetRange("Source Table", DestinationTable_P);
                InsertFashionDocument_LT.SetRange("Source Field 1", DestinationField1_P);
                InsertFashionDocument_LT.SetRange("Source Field 2", DestinationField2_P);
                InsertFashionDocument_LT.SetRange("Source Field 3", DestinationField3_P);
                InsertFashionDocument_LT.SetRange("Source Field 4", DestinationField4_P);
                InsertFashionDocument_LT.SetRange("File Name", FashionDocument_LT."File Name");
                if InsertFashionDocument_LT.IsEmpty() then begin

                    InsertFashionDocument_LT.Reset();
                    if InsertFashionDocument_LT.FindLast() then
                        NextEntryNo_L := InsertFashionDocument_LT."Entry No." + 1
                    else
                        NextEntryNo_L := 1;

                    InsertFashionDocument_LT.Init();
                    InsertFashionDocument_LT.TransferFields(FashionDocument_LT);
                    InsertFashionDocument_LT."Entry No." := NextEntryNo_L;
                    InsertFashionDocument_LT."Source Table" := DestinationTable_P;
                    InsertFashionDocument_LT."Source Field 1" := DestinationField1_P;
                    InsertFashionDocument_LT."Source Field 2" := DestinationField2_P;
                    InsertFashionDocument_LT."Source Field 3" := DestinationField3_P;
                    InsertFashionDocument_LT."Source Field 4" := DestinationField4_P;
                    InsertFashionDocument_LT.Insert();

                    //BEDAV DAN 18.11.16 Kopieren abhängig der Speicherart (Blob/Blob, Blob/File, File/Blob, File/File)
                    InsertFashionDocumentSourceTables_LT.Get(DestinationTable_P);
                    //Blob auf Blob
                    if (FashionDocument_LT."Storage Type" = FashionDocument_LT."Storage Type"::Embedded) and
                       (InsertFashionDocumentSourceTables_LT."Document Storage Type" = InsertFashionDocumentSourceTables_LT."Document Storage Type"::Embedded) then
                        if FashionDocument_LT.Attachment.HasValue() then begin
                            FashionDocument_LT.CalcFields(Attachment);
                            InsertFashionDocument_LT.Attachment := FashionDocument_LT.Attachment;
                            InsertFashionDocument_LT.Modify();
                        end;

                    //statt:
                    /*
                    //Vergleichen ob Speicherverweise verschieden sind!
                    SourceFashionDocumentSourceTables_LT.GET(SourceTable_P);
                    InsertFashionDocumentSourceTables_LT.GET(DestinationTable_P);
                    IF SourceFashionDocumentSourceTables_LT."Path for Attachments" <> InsertFashionDocumentSourceTables_LT."Path for Attachments" THEN
                      ImportNewFile(InsertFashionDocument_LT,FashionDocument_LT."Storage Pointer"+FashionDocument_LT."Original File Name",Overwrite_P,'',''); //BEDAV DAN 08.11.16 2 neue Parameter am Ende ergänzt
                    */

                    if DeleteSourceDocuments_P then
                        RemoveDocument(FashionDocument_LT, false);
                        //FashionDocument_LT.DELETE(TRUE);
                end;
            until FashionDocument_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure GetPictureFromItem(RecRef_PTR: RecordRef; var TempBlob_PTT: Record TempBlob temporary): Boolean
    var
        TenantMediaSet_LT: Record "Tenant Media Set";
        TenantMedia_LT: Record "Tenant Media";
        Item_LT: Record Item;
    begin
        //BEDAV HW 12.09.16
        RecRef_PTR.SetTable(Item_LT);
        if Item_LT.Picture.Count() <> 0 then begin
            //BEDAV DAN 08.11.16..
            /*statt
            GUID_L := Item_LT.Picture.MEDIAID;
            IF TenantMedia_LT.GET(GUID_L) THEN BEGIN
              TemBlob_PTT.Blob := TenantMedia_LT.Content;
              EXIT(TRUE);
            END;
            */
            TenantMediaSet_LT.SetRange(ID, Item_LT.Picture.MediaId());
            if TenantMediaSet_LT.FindFirst() then
                if TenantMedia_LT.Get(TenantMediaSet_LT."Media ID".MediaId()) then begin
                    TenantMedia_LT.CalcFields(Content);
                    if not TenantMedia_LT.Content.HasValue() then
                        exit(false);
                    TempBlob_PTT.Blob := TenantMedia_LT.Content;
                    exit(true);
                end;
            //..BEDAV DAN 08.11.16
        end;

    end;

    [Scope('OnPrem')]
    procedure GetPictureFromFDocInBlob(FashionDocument_PT: Record "Fashion Document"; var TempBlob_PT: Record TempBlob)
    begin
        //BEDAV DAN 08.11.16 Kopiert aus P5232588 ergänzt um MediaSet
        Clear(TempBlob_PT);

        case FashionDocument_PT."Storage Type" of
            FashionDocument_PT."Storage Type"::Embedded:
                begin
                    FashionDocument_PT.CalcFields(Attachment);
                    if not FashionDocument_PT.Attachment.HasValue() then
                        exit;
                    TempBlob_PT.Blob := FashionDocument_PT.Attachment;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetNextPicture(var TempBlob_PT: Record TempBlob; SourceRecRef_PTR: RecordRef; var EntryNo_P: Integer; PrevPic_P: Boolean)
    var
        FashionDocument_LT: Record "Fashion Document";
        FashionDocument_LTT: Record "Fashion Document" temporary;
    begin
        //beterna DAN 27.07.17 Sucht das vorherige oder nächste Bild, wenn geblättert werden kann, füllt TempBlob
        //EntryNo_P wird ausgetauscht, damit die aufrufende Page das aktuelle Bild kennt

        //Holen der möglichen Bilder in Temp. Record
        GetTempScrollDocuments(SourceRecRef_PTR, FashionDocument_LTT);
        if FashionDocument_LTT.Count() <= 1 then
            exit;

        if EntryNo_P = 0 then begin
            //Noch nicht geblättert, holt Vorgänger oder Nachfolger des Anhangs mit "Auf Karte anzeigen"
            FashionDocument_LTT.SetRange("Show on Card", true);
            FashionDocument_LTT.FindFirst();
            FashionDocument_LTT.SetRange("Show on Card");
            if not PrevPic_P then
                if FashionDocument_LTT.Next() = 0 then
                    FashionDocument_LTT.FindFirst()
                else
                    if FashionDocument_LTT.Next(-1) = 0 then
                        FashionDocument_LTT.FindLast();
        end else
            //wurde bereits geblättert, wird der Vorgänger oder Nachfolger des übergebenen Anhangs gesucht
            if not FashionDocument_LTT.Get(EntryNo_P) then
                FashionDocument_LTT.FindFirst()
            else
                if not PrevPic_P then
                    if FashionDocument_LTT.Next() = 0 then
                        FashionDocument_LTT.FindFirst()
                    else
                        if FashionDocument_LTT.Next(-1) = 0 then
                            FashionDocument_LTT.FindLast();

        //Schreiben des Bildes in den TempBlob und Rückgabe der neuen lfd. Nr.
        FashionDocument_LT.Get(FashionDocument_LTT."Entry No.");
        GetPictureFromFDocInBlob(FashionDocument_LT, TempBlob_PT);
        EntryNo_P := FashionDocument_LT."Entry No.";
    end;

    [Scope('OnPrem')]
    procedure GetColourPicture(ItemNo_P: Code[20]; ColourCode_P: Code[10]; var FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        FashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";
    begin
        //beterna DAN 27.07.17 Sucht bestes Bild für Artikelfarbe und gibt die Lfd. Nr. zurück

        if (ItemNo_P = '') and (ColourCode_P = '') then
            exit(false);

        if ColourCode_P = '' then
            exit(GetItemPicture(ItemNo_P, FashionDocument_PT));

        //Prüft, ob Bilder an der Zug. Farbtabelle erfasst werden
        if FashionDocumentSourceTables_LT.Get(Database::"Colours Assigned") then begin
            FashionDocument_PT.Reset();
            FashionDocument_PT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            FashionDocument_PT.SetRange("Source Table", Database::"Colours Assigned");
            FashionDocument_PT.SetRange("Source Field 1", ItemNo_P);
            FashionDocument_PT.SetRange("Source Field 2", ColourCode_P);
            FashionDocument_PT.SetRange("Show on Card", true);
            if FashionDocument_PT.FindFirst() then
                exit(true);
        end;

        //Prüft dann, ob Bilder an der Artikeltabelle mit Farbcode erfasst werden, wenn nicht, wird das Artikelbild geholt
        FashionDocument_PT.Reset();
        FashionDocument_PT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
        FashionDocument_PT.SetRange("Source Table", Database::Item);
        FashionDocument_PT.SetRange("Source Field 1", ItemNo_P);
        FashionDocument_PT.SetRange("Colour Code", ColourCode_P);
        FashionDocument_PT.SetRange("Show in Colours Assigned", true);
        if FashionDocument_PT.FindFirst() then
            exit(true)
        else
            exit(GetItemPicture(ItemNo_P, FashionDocument_PT));
    end;

    [Scope('OnPrem')]
    procedure GetItemPicture(ItemNo_P: Code[20]; var FashionDocument_PT: Record "Fashion Document"): Boolean
    begin
        //beterna DAN 27.07.17 Sucht bestes Bild für Artikel und gibt die Lfd. Nr. zurück
        if (ItemNo_P = '') then
            exit(false);

        FashionDocument_PT.Reset();
        FashionDocument_PT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
        FashionDocument_PT.SetRange("Source Table", Database::Item);
        FashionDocument_PT.SetRange("Source Field 1", ItemNo_P);
        FashionDocument_PT.SetRange("Show on Card", true);
        if FashionDocument_PT.FindFirst() then
            exit(true)
        else begin
            Clear(FashionDocument_PT);
            exit(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure TakeNewPictureWithSourceArray(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer; PictureName_P: Text; PictureFilePath_P: Text)
    var
        FashionDocument_LT: Record "Fashion Document";
        i: Integer;
        CreatingNewDocumentErr: Label 'Error creating new document.';
    begin
        //BEDAV DAN 08.11.16 angelegt
        //Anlage neues Dokument und Aufruf der Upload-Funktion
        FashionDocument_LT.Init();
        FashionDocument_LT."Entry No." := 0;

        FashionDocument_LT."Source Table" := TableNo_P;
        for i := 1 to ArrayLen(SourceArray_P) do
            case i of
                1:
                    FashionDocument_LT."Source Field 1" := SourceArray_P[i] [3];
                2:
                    FashionDocument_LT."Source Field 2" := SourceArray_P[i] [3];
                3:
                    FashionDocument_LT."Source Field 3" := SourceArray_P[i] [3];
                4:
                    FashionDocument_LT."Source Field 4" := SourceArray_P[i] [3];
            end;

        FashionDocument_LT.Insert(true);
        if not ImportNewFile(FashionDocument_LT, false, PictureName_P, true) then
            Error(CreatingNewDocumentErr);
    end;

    [Scope('OnPrem')]
    procedure CreateFromNewTakenPicture(RecRef_PRR: RecordRef; var FashionDocument_PT: Record "Fashion Document"; PictureName_P: Text; PictureFilePath_P: Text)
    begin
        //BEDAV DAN 08.11.16 angelegt
        CreateNewFashionDocFromRecRef(RecRef_PRR, FashionDocument_PT);
        ImportNewFile(FashionDocument_PT, false, PictureName_P, true);
    end;

    [Scope('OnPrem')]
    procedure UpdateMediaOnSourceTable(FashionDocument_PT: Record "Fashion Document")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "Colours Assigned";
        TempBlob_LTT: Record TempBlob temporary;
        FashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";
        InStream_L: InStream;
    begin
        // beterna DAN 05.04.18 Nur, wenn eingerichtet..
        FashionDocumentSourceTables_LT.Get(FashionDocument_PT."Source Table");
        if not FashionDocumentSourceTables_LT."Use Media on Source Table" then
            exit;
        // ..beterna DAN 05.04.18

        // beterna DAN 18.05.17..
        //IF FashionDocument_PT."Source Table" <> 27 THEN
        if not (FashionDocument_PT."Source Table" in [Database::Item, Database::"Colours Assigned"]) then
            // ..beterna DAN 18.05.17
            exit;

        GetPictureFromFDocInBlob(FashionDocument_PT, TempBlob_LTT);
        TempBlob_LTT.Blob.CreateInStream(InStream_L);

        case FashionDocument_PT."Source Table" of
            Database::Item:
                begin
                    Item_LT.Get(FashionDocument_PT."Source Field 1");
                    // beterna DAN 18.05.17..
                    if not IsNullGuid(Item_LT.Picture.MediaId()) then
                        DeleteTenantMediaSet(Item_LT.Picture.MediaId());
                    // ..beterna DAN 18.05.17
                    Clear(Item_LT.Picture);
                    if FashionDocument_PT."Show on Card" then
                        Item_LT.Picture.ImportStream(InStream_L, FashionDocument_PT."Original File Name");
                    Item_LT.Modify();
                    //  beterna DAN 05.04.18..
                    if FashionDocumentSourceTables_LT."Delete Tenant Media Blob" and FashionDocument_PT."Show on Card" then
                        ShrinkTenantMedia(Item_LT.Picture.MediaId());
                    //  ..beterna DAN 05.04.18
                end;
            // beterna DAN 18.05.17..
            Database::"Colours Assigned":
                begin
                    ColoursAssigned_LT.Get(FashionDocument_PT."Source Field 1", FashionDocument_PT."Source Field 2");
                    if not IsNullGuid(ColoursAssigned_LT."Picture (Media)".MediaId()) then
                        DeleteTenantMediaSet(ColoursAssigned_LT."Picture (Media)".MediaId());
                    Clear(ColoursAssigned_LT."Picture (Media)");
                    if FashionDocument_PT."Show on Card" then
                        ColoursAssigned_LT."Picture (Media)".ImportStream(InStream_L, FashionDocument_PT."Original File Name");
                    ColoursAssigned_LT.Modify();
                    //  beterna DAN 05.04.18..
                    if FashionDocumentSourceTables_LT."Delete Tenant Media Blob" and FashionDocument_PT."Show on Card" then
                        ShrinkTenantMedia(ColoursAssigned_LT."Picture (Media)".MediaId());
                    //  ..beterna DAN 05.04.18
                end;      //  beterna DAN 05.04.2018..
                          // ..beterna DAN 18.05.17
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteMediaOnSourceTable(FashionDocument_PT: Record "Fashion Document")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "Colours Assigned";
    begin
        // beterna DAN 18.05.17..
        //IF FashionDocument_PT."Source Table" <> 27 THEN
        if not (FashionDocument_PT."Source Table" in [Database::Item, Database::"Colours Assigned"]) then
            // ..beterna DAN 18.05.17

            case FashionDocument_PT."Source Table" of
                Database::Item:
                    begin
                        Item_LT.Get(FashionDocument_PT."Source Field 1");
                        // beterna DAN 18.05.17..
                        if not IsNullGuid(Item_LT.Picture.MediaId()) then begin
                            DeleteTenantMediaSet(Item_LT.Picture.MediaId());
                            // ..beterna DAN 18.05.17
                            Clear(Item_LT.Picture);
                            Item_LT.Modify();
                        end;  // beterna DAN 18.05.17
                    end;
                Database::"Colours Assigned":
                    begin
                        ColoursAssigned_LT.Get(FashionDocument_PT."Source Field 1", FashionDocument_PT."Source Field 2");
                        if not IsNullGuid(ColoursAssigned_LT."Picture (Media)".MediaId()) then begin
                            DeleteTenantMediaSet(ColoursAssigned_LT."Picture (Media)".MediaId());
                            Clear(ColoursAssigned_LT."Picture (Media)");
                            ColoursAssigned_LT.Modify();
                        end;
                    end;
            end;
    end;

    local procedure DeleteTenantMediaSet(MediaSetID_P: Guid)
    var
        TenantMediaSet_LT: Record "Tenant Media Set";
    begin
        TenantMediaSet_LT.Reset();
        TenantMediaSet_LT.SetRange(ID, MediaSetID_P);
        if TenantMediaSet_LT.FindSet(true, false) then
            repeat
                DeleteTenantMedia(TenantMediaSet_LT."Media ID".MediaId());
                TenantMediaSet_LT.Delete();
            until TenantMediaSet_LT.Next() = 0;
    end;

    local procedure DeleteTenantMedia(MediaID_P: Guid)
    var
        TenantMedia_LT: Record "Tenant Media";
        TenantMediaThumbnails_LT: Record "Tenant Media Thumbnails";
    begin
        TenantMediaThumbnails_LT.Reset();
        TenantMediaThumbnails_LT.SetCurrentKey("Media ID");
        TenantMediaThumbnails_LT.SetRange("Media ID", MediaID_P);
        if not TenantMediaThumbnails_LT.IsEmpty() then
            TenantMediaThumbnails_LT.DeleteAll();

        if TenantMedia_LT.Get(MediaID_P) then
            TenantMedia_LT.Delete();
    end;

    [Scope('OnPrem')]
    procedure UpdateMediaItemColour(FashionDocument_PT: Record "Fashion Document")
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        TempBlob_LTT: Record TempBlob temporary;
        InStream_L: InStream;
    begin
        // beterna DAN 18.05.17
        if not (FashionDocument_PT."Source Table" = Database::Item) or (FashionDocument_PT."Colour Code" = '') then
            exit;

        GetPictureFromFDocInBlob(FashionDocument_PT, TempBlob_LTT);
        TempBlob_LTT.Blob.CreateInStream(InStream_L);

        ColoursAssigned_LT.Get(FashionDocument_PT."Source Field 1", FashionDocument_PT."Colour Code");
        if not IsNullGuid(ColoursAssigned_LT."Picture (Media)".MediaId()) then
            DeleteTenantMediaSet(ColoursAssigned_LT."Picture (Media)".MediaId());
        Clear(ColoursAssigned_LT."Picture (Media)");
        if FashionDocument_PT."Show in Colours Assigned" then
            ColoursAssigned_LT."Picture (Media)".ImportStream(InStream_L, FashionDocument_PT."Original File Name");
        ColoursAssigned_LT.Modify();
    end;

    local procedure ShrinkTenantMedia(GUID_P: Guid)
    var
        TenantMediaSet_LT: Record "Tenant Media Set";
        TenantMedia_LT: Record "Tenant Media";
        TenantMediaThumbnails_LT: Record "Tenant Media Thumbnails";
    begin
        TenantMediaSet_LT.Reset();
        TenantMediaSet_LT.SetRange(ID, GUID_P);
        if TenantMediaSet_LT.FindSet() then
            repeat
                if TenantMedia_LT.Get(TenantMediaSet_LT."Media ID".MediaId()) then begin
                    TenantMediaThumbnails_LT.Reset();
                    TenantMediaThumbnails_LT.SetCurrentKey("Media ID", Height);
                    TenantMediaThumbnails_LT.SetRange("Media ID", TenantMedia_LT.ID);
                    if TenantMediaThumbnails_LT.FindFirst() then begin
                        TenantMediaThumbnails_LT.CalcFields(Content);
                        TenantMedia_LT.Content := TenantMediaThumbnails_LT.Content;
                        TenantMedia_LT.Modify();
                    end else begin
                        Clear(TenantMedia_LT.Content);
                        TenantMedia_LT.Modify();
                    end;
                end;
            until TenantMediaSet_LT.Next() = 0;
    end;

    local procedure LastIndexOf(var FileName_P: Text; Char_P: Char): Boolean
    var
        i_L: Integer;
    begin
        for i_L := 1 to StrLen(FileName_P) do
            if FileName_P[StrLen(FileName_P) + 1 - i_L] = Char_P then begin
                FileName_P := CopyStr(FileName_P, StrLen(FileName_P) + 2 - i_L);
                exit(true);
            end;
        exit(false);
    end;
}

