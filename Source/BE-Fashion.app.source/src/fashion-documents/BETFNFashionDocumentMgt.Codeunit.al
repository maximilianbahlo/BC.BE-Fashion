/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
codeunit 5232724 "BET FN Fashion Document Mgt"
{
    trigger OnRun()
    begin
    end;

    var
        CalledFromItemDelete_G: Boolean;

    /// <summary>
    /// Check if fashion document exists.
    /// </summary>
    /// <param name="RecRef_PRR">RecRef of source table that should be checked</param>
    /// <returns>True if fashion documents exists</returns>
    procedure CheckHasDocument(RecRef_PRR: RecordRef): Boolean
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
    begin

        FashionDocument_LT.Reset();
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

    /// <summary>
    /// Copy all fashion documents for a source record to a destination record.
    /// </summary>
    /// <param name="SourceTable_P">The Source table id.</param>
    /// <param name="SourceField1_P">The Source table PK field 1.</param>
    /// <param name="SourceField2_P">The Source table PK field 2.</param>
    /// <param name="SourceField3_P">The Source table PK field 3.</param>
    /// <param name="SourceField4_P">The Source table PK field 4.</param>
    /// <param name="DestinationTable_P">The Target table id.</param>
    /// <param name="DestinationField1_P">The Target table PK field 1.</param>
    /// <param name="DestinationField2_P">The Target table PK field 2.</param>
    /// <param name="DestinationField3_P">The Target table PK field 3.</param>
    /// <param name="DestinationField4_P">The Target table PK field 4.</param>
    /// <param name="DeleteSourceDocuments_P">Delete fashion documents of source table (cut and paste).</param>
    /// <param name="Overwrite_P">Overwrite record if target exists already.</param>
    procedure CopyFashionDocuments(SourceTable_P: Integer; SourceField1_P: Text[30]; SourceField2_P: Text[35]; SourceField3_P: Text[30]; SourceField4_P: Text[30]; DestinationTable_P: Integer; DestinationField1_P: Text[30]; DestinationField2_P: Text[30]; DestinationField3_P: Text[30]; DestinationField4_P: Text[30]; DeleteSourceDocuments_P: Boolean; Overwrite_P: Boolean)
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        InsertFashionDocument_LT: Record "BET FN Fashion Document";
        NextEntryNo_L: Integer;
    begin
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
        FashionDocument_LT.SetRange("Source Table", SourceTable_P);
        FashionDocument_LT.SetRange("Source Field 1", SourceField1_P);
        FashionDocument_LT.SetRange("Source Field 2", SourceField2_P);
        FashionDocument_LT.SetRange("Source Field 3", SourceField3_P);
        FashionDocument_LT.SetRange("Source Field 4", SourceField4_P);
        if FashionDocument_LT.FindSet(true, false) then begin

            // Find last entry no.
            InsertFashionDocument_LT.Reset();
            InsertFashionDocument_LT.LockTable();
            if InsertFashionDocument_LT.FindLast() then
                NextEntryNo_L := InsertFashionDocument_LT."Entry No." + 1
            else
                NextEntryNo_L := 1;

            repeat
                // Check if destination record already exists
                InsertFashionDocument_LT.Reset();
                InsertFashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                InsertFashionDocument_LT.SetRange("Source Table", DestinationTable_P);
                InsertFashionDocument_LT.SetRange("Source Field 1", DestinationField1_P);
                InsertFashionDocument_LT.SetRange("Source Field 2", DestinationField2_P);
                InsertFashionDocument_LT.SetRange("Source Field 3", DestinationField3_P);
                InsertFashionDocument_LT.SetRange("Source Field 4", DestinationField4_P);
                InsertFashionDocument_LT.SetRange("File Name", FashionDocument_LT."File Name");
                if InsertFashionDocument_LT.IsEmpty() then begin

                    InsertFashionDocument_LT.Init();
                    InsertFashionDocument_LT.TransferFields(FashionDocument_LT);
                    InsertFashionDocument_LT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    InsertFashionDocument_LT."Source Table" := DestinationTable_P;
                    InsertFashionDocument_LT."Source Field 1" := DestinationField1_P;
                    InsertFashionDocument_LT."Source Field 2" := DestinationField2_P;
                    InsertFashionDocument_LT."Source Field 3" := DestinationField3_P;
                    InsertFashionDocument_LT."Source Field 4" := DestinationField4_P;
                    InsertFashionDocument_LT.Insert();

                    if DeleteSourceDocuments_P then
                        RemoveDocument(FashionDocument_LT, false);
                end;
            until FashionDocument_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// Create a new fashion document for any source table.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table.</param>
    /// <param name="FashionDocument_PT">The newly created fashion document.</param>
    procedure CreateNewFashionDocFromRecRef(RecRef_PRR: RecordRef; var FashionDocument_PT: Record "BET FN Fashion Document")
    var
        PK_L: array[4] of Text;
        i: Integer;
    begin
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

    /// <summary>
    /// Create new fashion document that is stored external (URL).
    /// </summary>
    /// <param name="SourceArray_P">Table Array set on page where this procedure is called from.</param>
    /// <param name="TableNo_P">Table ID set on page where this procedure is called from.</param>
    /// <param name="URL_P">URL of external file.</param>
    procedure CreateNewFNDocWithSourceArrayForExternalFile(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer; URL_P: Text)
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        i: Integer;
    begin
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

        FashionDocument_LT."Storage Type" := FashionDocument_LT."Storage Type"::External;
        if URL_P <> '' then
            FashionDocument_LT.validate("Storage Pointer", URL_P);
        FashionDocument_LT.Insert(true);
    end;

    /// <summary>
    /// Creates a new fashion document from a camera upload.
    /// </summary>
    /// <param name="SourceArray_P">Table Array set on page where this procedure is called from.</param>
    /// <param name="TableNo_P">Table ID set on page where this procedure is called from.</param>
    procedure CreateNewFNDocFromCameraUpload(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer)
    var
        FashionDocument: Record "BET FN Fashion Document";
        TempBlob: Codeunit "Temp Blob";
        Camera: Codeunit Camera;
        PictureInStream: InStream;
        i: Integer;
        PictureName: Text;
    begin
        TempBlob.CreateInStream(PictureInStream);

        if Camera.GetPicture(PictureInStream, PictureName) then begin
            FashionDocument.Init();
            FashionDocument."Entry No." := 0;
            FashionDocument."Source Table" := TableNo_P;

            for i := 1 to ArrayLen(SourceArray_P) do
                case i of
                    1:
                        FashionDocument."Source Field 1" := SourceArray_P[i] [3];
                    2:
                        FashionDocument."Source Field 2" := SourceArray_P[i] [3];
                    3:
                        FashionDocument."Source Field 3" := SourceArray_P[i] [3];
                    4:
                        FashionDocument."Source Field 4" := SourceArray_P[i] [3];
                end;

            FashionDocument.Media.ImportStream(PictureInStream, PictureName, 'image/jpeg');
            FashionDocument.Description := PictureName;
            FashionDocument."Storage Pointer" := '';
            FashionDocument."File Name" := PictureName;
            FashionDocument."Original File Name" := PictureName;
            FashionDocument."Storage Type" := FashionDocument."Storage Type"::Embedded;
            FashionDocument.Insert(true);
        end;
    end;

    /// <summary>
    /// Deletes media-field on source tables (Item/"Colours Assigned") of the fashion document.
    /// </summary>
    /// <param name="FashionDocument_PT">The fashion document which defines the source tables.</param>
    procedure DeleteMediaOnSourceTable(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        if not (FashionDocument_PT."Source Table" in [Database::Item, Database::"BET FN Colours Assigned"]) then
            case FashionDocument_PT."Source Table" of
                Database::Item:
                    begin
                        Item_LT.Get(FashionDocument_PT."Source Field 1");
                        if not IsNullGuid(Item_LT.Picture.MediaId()) then begin
                            // DeleteTenantMediaSet(Item_LT.Picture.MediaId()); do not delete media set - image is still used in fashion document
                            Clear(Item_LT.Picture);
                            Item_LT.Modify();
                        end;
                    end;
                Database::"BET FN Colours Assigned":
                    DeleteMediaOnColoursAssigned(FashionDocument_PT);
            end;
    end;

    /// <summary>
    /// Deletes media-field on source table "Colours Assigned"
    /// </summary>
    /// <param name="FashionDocument_PT">The fashion document which defines the source table.</param>
    procedure DeleteMediaOnColoursAssigned(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        FashionDocument_PT.TestField("Source Table", Database::Item);
        ColoursAssigned_LT.Get(FashionDocument_PT."Source Field 1", FashionDocument_PT."Colour Code");
        if not IsNullGuid(ColoursAssigned_LT."Picture (Media)".MediaId()) then begin
            Clear(ColoursAssigned_LT."Picture (Media)");
            ColoursAssigned_LT.Modify();
        end;
    end;

    /// <summary>
    /// Call the fashion document page.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the record for which the fashion documents should be edited.</param>
    procedure EditFashionDocuments(RecRef_PRR: RecordRef)
    var
        FashionDocuments_LP: Page "BET FN Fashion Documents";
    begin
        FashionDocuments_LP.EditFashionDocuments(RecRef_PRR);
        FashionDocuments_LP.ManageColumns(RecRef_PRR);
        FashionDocuments_LP.Run();
    end;

    /// <summary>
    /// Export an embedded file.
    /// </summary>
    /// <param name="FashionDocument_PT">The Fashion document that should be exported.</param>
    procedure ExportDocumentToClientFile(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        TenantMedia: Record "Tenant Media";
        DataCompression: Codeunit "Data Compression";
        TempBlob: Codeunit "Temp Blob";
        PicInStream, ZipInStream : InStream;
        ZipOutStream: OutStream;
        ZipFileName: Text;
        Index, PicCount : Integer;
    begin
        ZipFileName := FashionDocument_PT."File Name" + '.zip';
        DataCompression.CreateZipArchive();

        if FashionDocument_PT.Media.Count() > 0 then begin
            for Index := 1 to 1 do begin // Fashion Documents sollten nur 1 Datei beinhalten.
                PicCount := PicCount + 1;
                if TenantMedia.Get(FashionDocument_PT.Media.Item(Index)) then begin
                    TenantMedia.CalcFields(Content);
                    if TenantMedia.Content.HasValue() then begin
                        TenantMedia.Content.CreateInStream(PicInstream);
                        DataCompression.AddEntry(PicInStream, FashionDocument_PT."File Name");
                    end;
                end;
            end;
        end;

        TempBlob.CreateOutStream(ZipOutStream);
        DataCompression.SaveZipArchive(ZipOutStream);
        DataCompression.CloseZipArchive();
        TempBlob.CreateInStream(ZipInStream);
        DownloadFromStream(ZipInStream, 'Download zip file', '', '', ZipFileName);
    end;

    /// <summary>
    /// Fill text-array with fieldnames and captions.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table of the fashion document.</param>
    /// <param name="FashionDocumentsArray_P">This array that will be filled with name and caption.</param>
    /// <param name="OptionValueCaption_P">The caption of an option if fieldref is an option.</param>
    procedure FillFashionDocumentsArray(RecRef_PRR: RecordRef; var FashionDocumentsArray_P: array[4, 3] of Text; var OptionValueCaption_P: array[4] of Text)
    var
        ConfigValidateManagement_LC: Codeunit "Config. Validate Management";
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        i: Integer;
        OptionValue_L: Integer;
        OnlyDesignedForKeyFieldsErr: Label 'Fashion Documents are only designed for %1 primary key fields.', Comment = '%1';
    begin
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

    /// <summary>
    /// Fill text-array with primary key fields.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table of the fashion document.</param>
    /// <param name="PK_P">This array that will be filled with the primary key values.</param>
    procedure FillFashionDocumentsArrayPK(RecRef_PRR: RecordRef; var PK_P: array[4] of Text)
    var
        ConfigValidateManagement_LC: Codeunit "Config. Validate Management";
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        i: Integer;
        OptionValue_L: Integer;
        OnlyDesignedForKeyFieldsErr: Label 'Fashion Extended Text is currently designed only for %1 key fields.', Comment = '%1';
    begin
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

    /// <summary>
    /// Gets "best" picture for an item by searching for assigned pictures for item/assigned colours. 
    /// </summary>
    /// <param name="ItemNo_P">The item no. to find a picture for.</param>
    /// <param name="ColourCode_P">The colour code to find a picture for.</param>
    /// <param name="FashionDocument_PT">The fashion document/picture that might be found.</param>
    /// <returns>True if a picture was found.</returns>
    procedure GetColourPicture(ItemNo_P: Code[20]; ColourCode_P: Code[35]; var FashionDocument_PT: Record "BET FN Fashion Document"): Boolean
    var
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
    begin
        if (ItemNo_P = '') and (ColourCode_P = '') then
            exit(false);

        // Get default picture for item no. if no colour is given
        if ColourCode_P = '' then
            exit(GetDefaultItemPicture(ItemNo_P, FashionDocument_PT));

        // Check if Assigned Colour has a default picture
        if FashionDocumentSourceTables_LT.Get(Database::"BET FN Colours Assigned") then begin
            FashionDocument_PT.Reset();
            FashionDocument_PT.SetRange("Source Table", Database::"BET FN Colours Assigned");
            FashionDocument_PT.SetRange("Source Field 1", ItemNo_P);
            FashionDocument_PT.SetRange("Source Field 2", ColourCode_P);
            FashionDocument_PT.SetRange("Default Picture", true);
            if FashionDocument_PT.FindFirst() then
                exit(true);
        end;

        // Check if item has a picture with an assigned colour code (that is not a default picture)
        FashionDocument_PT.Reset();
        FashionDocument_PT.SetRange("Source Table", Database::Item);
        FashionDocument_PT.SetRange("Source Field 1", ItemNo_P);
        FashionDocument_PT.SetRange("Colour Code", ColourCode_P);
        FashionDocument_PT.SetRange("Show in Colours Assigned", true);
        if FashionDocument_PT.FindFirst() then
            exit(true)
        else
            exit(GetDefaultItemPicture(ItemNo_P, FashionDocument_PT));
    end;

    /// <summary>
    /// Find default picture for an item
    /// </summary>
    /// <param name="ItemNo_P">The item no. to find a picture for.</param>
    /// <param name="FashionDocument_PT">The fashion document/picture that might be found.</param>
    /// <returns>True if a default picture was found.</returns>
    procedure GetDefaultItemPicture(ItemNo_P: Code[20]; var FashionDocument_PT: Record "BET FN Fashion Document"): Boolean
    begin

        if (ItemNo_P = '') then
            exit(false);

        FashionDocument_PT.Reset();
        FashionDocument_PT.SetRange("Source Table", Database::Item);
        FashionDocument_PT.SetRange("Source Field 1", ItemNo_P);
        FashionDocument_PT.SetRange("Default Picture", true);
        if FashionDocument_PT.FindFirst() then
            exit(true)
        else begin
            Clear(FashionDocument_PT);
            exit(false);
        end;
    end;

    /// <summary>
    /// Get default picture for RecRef.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef for the source table</param>
    /// <param name="FashionDocument_PT">The fashion document/picture that might be found.</param>
    /// <returns>True if a default picture was found.</returns>
    procedure GetDefaultPicture(RecRef_PRR: RecordRef; var FashionDocument_PT: Record "BET FN Fashion Document"): Boolean
    var
        i: Integer;
        PK_L: array[4] of Text;
    begin
        FashionDocument_PT.Reset();
        FashionDocument_PT.SetRange("Source Table", RecRef_PRR.Number());
        FashionDocument_PT.SetRange("Default Picture", true);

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

    /// <summary>
    /// Get image from external url and store in media-field of fashion document.
    /// </summary>
    /// <param name="FashionDocument_PTT">The fashion document in which the image will be embedded.</param>
    procedure GetImageFromURLForFashionDocument(var FashionDocument_PT: Record "BET FN Fashion Document")
    var
        FashionDocTypesAssigned_LT: Record "BET FN Fashion Doc Typ Assgd";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        IsHandled_L: Boolean;
        Client_L: HttpClient;
        Response_L: HttpResponseMessage;
        InStream: InStream;
        InStream_L: InStream;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
        HttpRespErr: Label 'Http GET Error.', Comment = '%1';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1';
        OutStream: OutStream;
    begin
        IsHandled_L := false;
        OnBeforeGetImageFromURLForFashionDocument(FashionDocument_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        FashionDocTypesAssigned_LT.get(FashionDocument_PT."Source Table", FashionDocument_PT."Attachment Type");
        if not FashionDocTypesAssigned_LT."Create thumbnail" then
            exit;

        Client_L.Clear();

        if FashionDocTypesAssigned_LT."Basic Auth" then
            if (FashionDocTypesAssigned_LT."HTTP Request User" <> '') and (FashionDocTypesAssigned_LT."HTTP Request Password" <> '') then begin
                TempBlob.CreateInStream(InStream);
                TempBlob.CreateOutStream(OutStream);
                OutStream.WriteText(StrSubstNo(Format1Lbl, FashionDocTypesAssigned_LT."HTTP Request User", FashionDocTypesAssigned_LT."HTTP Request Password"));
                Client_L.DefaultRequestHeaders().Add('Authorization', StrSubstNo(Format2Lbl, Base64Convert.ToBase64(InStream)));
            end;

#if ONPREM
        if FashionDocTypesAssigned_LT."Default Windows Auth" then
            Client_L.UseDefaultNetworkWindowsAuthentication();
#endif

        if FashionDocTypesAssigned_LT.Timeout > 0 then
            Client_L.Timeout(FashionDocTypesAssigned_LT.Timeout);

        if not Client_L.Get(FashionDocument_PT."Storage Pointer", Response_L) then
            Error(HttpRespErr);
        if not Response_L.IsSuccessStatusCode() then
            Error(HttpStatusErr, Response_L.HttpStatusCode);
        Response_L.Content().ReadAs(InStream_L);
        FashionDocument_PT.Media.ImportStream(InStream_L, FashionDocument_PT.Description);
        if isPicture(FashionDocument_PT) then
            ShrinkTenantMediaSet(FashionDocument_PT.Media.MediaId)
        else
            Clear(FashionDocument_PT.Media);
    end;

    /// <summary>
    /// Get no. of documents for RecRef.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table.</param>
    /// <returns></returns>
    procedure GetNoOfDocuments(RecRef_PRR: RecordRef): Integer
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
    begin
        FashionDocument_LT.Reset();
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

        exit(FashionDocument_LT.Count());
    end;


    /// <summary>
    /// Get default picture in temp blob.
    /// </summary>
    /// <param name="TempBlob_PC">The temp blob which will contain the picture.</param>
    /// <param name="SourceRecRef_PTR">The RecRef of the source table.</param>
    /// <returns></returns>
    procedure GetPictureForRecord(var TempBlob_PC: Codeunit "Temp Blob"; SourceRecRef_PTR: RecordRef): Boolean
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
    begin
        if not GetDefaultPicture(SourceRecRef_PTR, FashionDocument_LT) then
            // Check if default picture exists
            if SourceRecRef_PTR.Number() = Database::Item then begin
                GetPictureFromItem(SourceRecRef_PTR, TempBlob_PC);
                exit(TempBlob_PC.HasValue());
            end else
                exit(false);

        GetPictureFromFDocInBlob(FashionDocument_LT, TempBlob_PC);

        exit(TempBlob_PC.HasValue());
    end;

    /// <summary>
    /// Get Picture from Fashion Document in TempBlob.
    /// </summary>
    /// <param name="FashionDocument_PT">The source fashion document that contains a media field.</param>
    /// <param name="TempBlob_PC">The target temp blob in which the media field will be streamed.</param>
    procedure GetPictureFromFDocInBlob(FashionDocument_PT: Record "BET FN Fashion Document"; var TempBlob_PC: Codeunit "Temp Blob")
    var
        TenantMedia_LT: Record "Tenant Media";
        InStream_L: InStream;
        OutStream_L: OutStream;
    begin
        TempBlob_PC.CreateOutStream(OutStream_L);
        if FashionDocument_PT.Media.Count() > 0 then begin
            TenantMedia_LT.get(FashionDocument_PT.Media.ITEM(1));
            TenantMedia_LT.CalcFields(Content);
            TenantMedia_LT.Content.CreateInStream(InStream_L);
            CopyStream(OutStream_L, InStream_L);
        end;
    end;

    /// <summary>
    /// Stream Picture-MedieSet-field from Item in TempBlob.
    /// </summary>
    /// <param name="RecRef_PTR"></param>
    /// <param name="TempBlob_PC">The target temp blob in which the media field will be streamed.</param>
    /// <returns>True if TembBlob contains picture.</returns>
    procedure GetPictureFromItem(RecRef_PTR: RecordRef; var TempBlob_PC: Codeunit "Temp Blob"): Boolean
    var
        TenantMediaSet_LT: Record "Tenant Media Set";
        TenantMedia_LT: Record "Tenant Media";
        Item_LT: Record Item;
        InStream_L: InStream;
        OutStream_L: OutStream;
    begin
        RecRef_PTR.SetTable(Item_LT);
        if Item_LT.Picture.Count() <> 0 then begin
            TenantMediaSet_LT.SetRange(ID, Item_LT.Picture.MediaId());
            if TenantMediaSet_LT.FindFirst() then
                if TenantMedia_LT.Get(TenantMediaSet_LT."Media ID".MediaId()) then begin
                    TenantMedia_LT.CalcFields(Content);
                    if not TenantMedia_LT.Content.HasValue() then
                        exit(false);

                    TenantMedia_LT.Content.CreateInStream(InStream_L);
                    TempBlob_PC.CreateOutStream(OutStream_L);
                    CopyStream(OutStream_L, InStream_L);
                    exit(true);
                end;
        end;

    end;

#if ONPREM
    /// <summary>
    /// Import a new embedded file and create source array for it.
    /// </summary>
    /// <param name="SourceArray_P">Table Array set on page where this procedure is called from.</param>
    /// <param name="TableNo_P">Table ID set on page where this procedure is called from.</param>
    procedure ImportNewFileWithSourceArray(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer)
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        i: Integer;
        CreatingNewDocumentErr: Label 'Error creating new document.';
    begin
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
        if not ImportNewFile(FashionDocument_LT) then
            Error(CreatingNewDocumentErr);
    end;
#endif

    /// <summary>
    /// Check if file is a picture.
    /// </summary>
    /// <param name="FashionDocument_PT">The fashion document that should be checked.</param>
    /// <returns>True if file is a picture.</returns>
    procedure IsPicture(FashionDocument_PT: Record "BET FN Fashion Document"): Boolean
    var
        TenantMedia_LT: Record "Tenant Media";
        TenantMediaSet_LT: Record "Tenant Media Set";
        BETFNMediaMgt: Codeunit "BET FN Media Mgt";
        MimeType_L: Text[100];
    begin
        if IsNullGuid(FashionDocument_PT.Media.MediaId()) then
            exit(false);
        TenantMediaSet_LT.Reset();
        TenantMediaSet_LT.SetRange(ID, FashionDocument_PT.Media.MediaId());
        if TenantMediaSet_LT.FindSet(true, false) then
            repeat
                TenantMedia_LT.get(TenantMediaSet_LT."Media ID".MediaId());
                MimeType_L := TenantMedia_LT."Mime Type";
                if not BETFNMediaMgt.MimeTypeIsImage(MimeType_L) then
                    exit(false);
            until TenantMediaSet_LT.Next() = 0;
        exit(true);
    end;

    procedure MovePictures()
    var
        FashionDocument: Record "BET FN Fashion Document";
        FashionDocumentSourceTables: Record "BET FN Fashion Doc Src Tabs";
        Item: Record Item;
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
    begin
        // TEMPORARY fn upgrade function. delete wenn blob is deleted.
        FashionDocument.SetRange("Source Table", Database::Item);
        //FashionDocument.SetFilter("File Extension", '%1|%2', 'jpg', 'png');
        FashionDocument.SetRange("Storage Type", FashionDocument."Storage Type"::Embedded);
        FashionDocument.FindSet();
        FashionDocumentSourceTables.Get(FashionDocument."Source Table");
        FashionDocumentSourceTables."Use Media on Source Table" := true;
        FashionDocumentSourceTables.Modify();
        repeat
            if Item.Get(FashionDocument."Source Field 1") then begin
                GetPictureFromFDocInBlob(FashionDocument, TempBlob);
                TempBlob.CreateInStream(InStream);
                FashionDocument.Media.ImportStream(InStream, FashionDocument."File Name");
                FashionDocument.Modify();
                if FashionDocument."Default Picture" then begin
                    FashionDocument.Validate("Default Picture", true);
                    FashionDocument.Modify();
                end;
            end;
        until FashionDocument.Next() = 0;
    end;

    /// <summary>
    /// Delete fashion document and media on source tables.
    /// </summary>
    /// <param name="FashionDocument_PT">The fashion document that will be deleted.</param>
    /// <param name="Prompt_P">Asks for confirmation if true.</param>
    procedure RemoveDocument(var FashionDocument_PT: Record "BET FN Fashion Document"; Prompt_P: Boolean) DeleteOK_R: Boolean
    var
        DeleteYesNo_L: Boolean;
        RemoveQst: Label 'Do you want to remove %1?', Comment = '%1';
    begin
        FashionDocument_PT.TestField("Delete Not Allowed", false);

        DeleteOK_R := false;
        DeleteYesNo_L := true;
        if Prompt_P then
            if not Confirm(
                 RemoveQst, false, FashionDocument_PT.TableCaption())
            then
                DeleteYesNo_L := false;

        if DeleteYesNo_L then begin
            if FashionDocument_PT."Default Picture" and not CalledFromItemDelete_G then
                DeleteMediaOnSourceTable(FashionDocument_PT);

            FashionDocument_PT.Delete(true);
            DeleteOK_R := true;
        end;
    end;

    /// <summary>
    /// Delete all fashion documents for a RecRef.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table.</param>
    /// <param name="ShowWarning_P">Asks for confirmation if true.</param>
    procedure RemoveDocumentsforRec(RecRef_PRR: RecordRef; ShowWarning_P: Boolean)
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        i: Integer;
        PK_L: array[4] of Text;
        DeleteRecordAndAttachmentsQst: Label 'Fashion Document found. Delete Record and Attachments?';
        ExistingDocumentsErr: Label 'Cancelled due to existing documents.';
        DocumentDeletionErr: Label 'Error while deleting document.';
    begin

        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");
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


    procedure SetCalledFromItemDelete(CalledFromItemDelete_P: Boolean)
    begin
        CalledFromItemDelete_G := CalledFromItemDelete_P;
    end;

    /// <summary>
    /// Update media field on "Colours Assigned" table using a fashion document for an item as source.
    /// </summary>
    /// <param name="FashionDocument_PT">The media of this fashion document will be transfered to the colours assigned media field.</param>
    procedure UpdateMediaOnColoursAssignedFromItem(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
    begin
        if not (FashionDocument_PT."Source Table" = Database::Item) or (FashionDocument_PT."Colour Code" = '') then
            exit;

        FashionDocumentSourceTables_LT.Get(Database::"BET FN Colours Assigned");

        ColoursAssigned_LT.Get(FashionDocument_PT."Source Field 1", FashionDocument_PT."Colour Code");
        // if not IsNullGuid(ColoursAssigned_LT."Picture (Media)".MediaId()) then
        //   DeleteTenantMediaSet(ColoursAssigned_LT."Picture (Media)".MediaId());
        Clear(ColoursAssigned_LT."Picture (Media)");
        ColoursAssigned_LT."Picture (Media)".Insert(FashionDocument_PT.Media.ITEM(1));
        ColoursAssigned_LT.Modify();
    end;

    /// <summary>
    /// Update media field on "Colours Assigned" table with media field from fashion document.
    /// </summary>
    /// <param name="FashionDocument_PT">The media of this fashion document will be transfered to the colours assigned media field.</param>
    procedure UpdateMediaOnColoursAssigned(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
    begin
        FashionDocumentSourceTables_LT.Get(FashionDocument_PT."Source Table");

        ColoursAssigned_LT.Get(FashionDocument_PT."Source Field 1", FashionDocument_PT."Source Field 2");
        // if not IsNullGuid(ColoursAssigned_LT."Picture (Media)".MediaId()) then
        //     DeleteTenantMediaSet(ColoursAssigned_LT."Picture (Media)".MediaId());
        Clear(ColoursAssigned_LT."Picture (Media)");
        if FashionDocument_PT."Default Picture" then
            ColoursAssigned_LT."Picture (Media)".Insert(FashionDocument_PT.Media.ITEM(1));
        ColoursAssigned_LT.Modify();
    end;

    /// <summary>
    /// Update mediaset-field on item tables with media field from fashion document.
    /// </summary>
    /// <param name="FashionDocument_PT">The source table of this fashion document will be updated.</param>
    procedure UpdateMediaOnItem(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
    begin
        Item_LT.Get(FashionDocument_PT."Source Field 1");
        // if not IsNullGuid(Item_LT.Picture.MediaId()) then
        //     DeleteTenantMediaSet(Item_LT.Picture.MediaId());
        Clear(Item_LT.Picture);
        if FashionDocument_PT."Default Picture" then
            Item_LT.Picture.Insert(FashionDocument_PT.Media.ITEM(1));
        Item_LT.Modify();
    end;

    /// <summary>
    /// Update mediaset-field on source tables with media field from fashion document.
    /// </summary>
    /// <param name="FashionDocument_PT">The source table of this fashion document will be updated.</param>
    procedure UpdateMediaOnSourceTable(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
    begin
        // skip update if source table update is disabled
        FashionDocumentSourceTables_LT.Get(FashionDocument_PT."Source Table");
        if not FashionDocumentSourceTables_LT."Use Media on Source Table" then
            exit;

        // only item and colours assigned have a own media field
        if not (FashionDocument_PT."Source Table" in [Database::Item, Database::"BET FN Colours Assigned"]) then
            exit;

        case FashionDocument_PT."Source Table" of
            Database::Item:
                // Update media field on Item table
                UpdateMediaOnItem(FashionDocument_PT);
            Database::"BET FN Colours Assigned":
                // Update media field on Colours Assigned table
                UpdateMediaOnColoursAssigned(FashionDocument_PT);
        end;
    end;

#if ONPREM
    /// <summary>
    /// Import a new embedded file.
    /// </summary>
    /// <param name="FashionDocument_PT">The fashion document that will be created.</param>
    /// <returns>True if file was imported.</returns>
    local procedure ImportNewFile(var FashionDocument_PT: Record "BET FN Fashion Document"): Boolean
    var
        FileManagement: Codeunit "File Management";
        FileName: Text;
        ClientFileName: Text;
        SelectPictureTxt: Label 'Select a file to upload';
    begin
        FashionDocument_PT.TestField("Read Only", false);
        FashionDocument_PT."Storage Type" := FashionDocument_PT."Storage Type"::Embedded;

        // Media import
        ClientFileName := '';
        FileName := FileManagement.UploadFile(SelectPictureTxt, ClientFileName);
        if FileName = '' then
            exit(false);

        FashionDocument_PT."File Name" := FileManagement.GetFileName(FileName);
        FashionDocument_PT."Original File Name" := FashionDocument_PT."File Name";
        if FashionDocument_PT.Description = '' then
            FashionDocument_PT.Description := FashionDocument_PT."File Name";
        FashionDocument_PT."Storage Pointer" := '';
        Clear(FashionDocument_PT.Media);
        FashionDocument_PT.Media.ImportFile(FileName, ClientFileName);
        FashionDocument_PT.Modify(true);

        if FileManagement.DeleteServerFile(FileName) then;
        exit(true);
    end;
#endif

    /// <summary>
    /// Delete all Tenant Media for a MediaSet.
    /// </summary>
    /// <param name="MediaSetID_P">MediaSet-ID that will be deleted.</param>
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

    /// <summary>
    /// Delete Tenant Media
    /// </summary>
    /// <param name="MediaID_P">Tenant Media-ID that will be deleted.</param>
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

    /// <summary>
    /// Use thumbnail as tenant media. Thumbnail image is good enough for preview in lists. All other images should never be stored embedded.
    /// </summary>
    /// <param name="GUID_P">Tenant MediaSet-ID that will be shrinked.</param>
    local procedure ShrinkTenantMediaSet(GUID_P: Guid)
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

    procedure CheckURL(URL_P: Text)
    var
        HttpWebRequestMgt_LC: Codeunit "Http Web Request Mgt.";
    begin
        if not HttpWebRequestMgt_LC.CheckUrl(URL_P) then
            Error(GetLastErrorText);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetImageFromURLForFashionDocument(var FashionDocument_PT: Record "BET FN Fashion Document"; var IsHandled_P: Boolean)
    begin
    end;
}