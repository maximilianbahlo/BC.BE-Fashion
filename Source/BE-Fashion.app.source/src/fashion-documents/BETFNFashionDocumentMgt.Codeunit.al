/// <summary>
/// This codeunit provides functionality for handling fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5232724 "BET FN Fashion Document Mgt"
{
    trigger OnRun()
    begin
    end;

    var
        CalledFromItemDelete_G: Boolean;

    #region CRUD

    /// <summary>
    /// Creates a new fashion document.
    /// </summary>
    /// <param name="RecRef">The RecordRef of the source table.</param>
    /// <returns>The newly created fashion document.</returns>
    procedure CreateDocument(RecRef: RecordRef) BETFNFashionDocument: Record "BET FN Fashion Document"
    begin
        BETFNFashionDocument.Init();
        BETFNFashionDocument."Entry No." := 0;
        BETFNFashionDocument."Source Table" := RecRef.Number();
        BETFNFashionDocument."Source SystemId" := RecRef.Field(RecRef.SystemIdNo()).Value();
        BETFNFashionDocument.Insert(true);
    end;

    /// <summary>
    /// Creates a new fashion document.
    /// </summary>
    /// <param name="SourceTable">The id of the source table.</param>
    /// <param name="SourceSystemId">The system id of the source table record.</param>
    /// <returns>The newly created fashion document.</returns>
    procedure CreateDocument(SourceTable: Integer; SourceSystemId: Guid) BETFNFashionDocument: Record "BET FN Fashion Document"
    begin
        BETFNFashionDocument.Init();
        BETFNFashionDocument."Entry No." := 0;
        BETFNFashionDocument."Source Table" := SourceTable;
        BETFNFashionDocument."Source SystemId" := SourceSystemId;
        BETFNFashionDocument.Insert(true);
    end;

    /// <summary>
    /// Creates a new fashion document from an externally hosted file.
    /// </summary>
    /// <param name="RecRef">The RecordRef of the source table.</param>
    /// <param name="Url">The url to the file.</param>
    procedure CreateDocumentFromUrl(RecRef: RecordRef; Url: Text)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        BETFNFashionDocument := CreateDocument(RecRef);

        BETFNFashionDocument."Storage Type" := BETFNFashionDocument."Storage Type"::Hyperlink;

        if Url <> '' then
            BETFNFashionDocument.Validate("Storage Pointer", Url);
        BETFNFashionDocument.Modify(true);
    end;

    /// <summary>
    /// Creates a new fashion document from a camera upload.
    /// </summary>
    /// <param name="RecRef">The RecordRef of the source table.</param>
    procedure CreateDocumentFromCamera(RecRef: RecordRef)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        Camera: Codeunit Camera;
        TempBlob: Codeunit "Temp Blob";
        PictureInStream: InStream;
        PictureName: Text;
    begin
        BETFNFashionDocument := CreateDocument(RecRef);
        TempBlob.CreateInStream(PictureInStream);

        if Camera.GetPicture(PictureInStream, PictureName) then begin
            BETFNFashionDocument.Media.ImportStream(PictureInStream, PictureName, 'image/jpeg');
            BETFNFashionDocument.Description := PictureName;
            BETFNFashionDocument."Storage Pointer" := '';
            BETFNFashionDocument."File Name" := PictureName;
            BETFNFashionDocument."Original File Name" := PictureName;
            // TODO: Storage type by assigned type
            BETFNFashionDocument."Storage Type" := BETFNFashionDocument."Storage Type"::Database;
            BETFNFashionDocument.Modify(true);
        end;
    end;

    /// <summary>
    /// Creates a new fashion document from a local file.
    /// </summary>
    /// <param name="RecRef">The RecordRef of the source table.</param>
    procedure CreateDocumentFromLocal(RecRef: RecordRef)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
        CreatingNewDocumentErr: Label 'Error creating new document.';
    begin
        BETFNFashionDocument := CreateDocument(RecRef);
        // TODO: Storage type by assigned type
        BETFNFashionDocStorage := BETFNFashionDocument."Storage Type"::Database;
        if not BETFNFashionDocStorage.UploadFile(BETFNFashionDocument, '') then
            Error(CreatingNewDocumentErr);
    end;

    /// <summary>
    /// Copy all fashion documents for a source record to a destination record.
    /// </summary>
    /// <param name="SourceTableNo">The Source table id.</param>
    /// <param name="SourceSystemId">The SystemId of the source table.</param>
    /// <param name="DestinationTableNo">The Target table id.</param>
    /// <param name="DestinationSystemId">The SystemId of the target table.</param>
    /// <param name="DeleteSourceDocuments">Delete fashion documents of source table (cut and paste).</param>
    procedure CopyDocuments(SourceTableNo: Integer; SourceSystemId: Guid; DestinationTableNo: Integer; DestinationSystemId: Guid; DeleteSourceDocuments: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentInsert: Record "BET FN Fashion Document";
        NextEntryNo: Integer;
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Source Table", "Source SystemId");
        BETFNFashionDocument.SetRange("Source Table", SourceTableNo);
        BETFNFashionDocument.SetRange("Source SystemId", SourceSystemId);
        if BETFNFashionDocument.FindSet(true, false) then begin

            // Find last entry no.
            BETFNFashionDocumentInsert.Reset();
            BETFNFashionDocumentInsert.LockTable();
            if BETFNFashionDocumentInsert.FindLast() then
                NextEntryNo := BETFNFashionDocumentInsert."Entry No." + 1
            else
                NextEntryNo := 1;

            repeat
                // Check if destination record already exists
                BETFNFashionDocumentInsert.Reset();
                BETFNFashionDocumentInsert.SetCurrentKey("Source Table", "Source SystemId");
                BETFNFashionDocumentInsert.SetRange("Source Table", DestinationTableNo);
                BETFNFashionDocumentInsert.SetRange("Source SystemId", DestinationSystemId);
                BETFNFashionDocumentInsert.SetRange("File Name", BETFNFashionDocument."File Name");
                if BETFNFashionDocumentInsert.IsEmpty() then begin

                    BETFNFashionDocumentInsert.Init();
                    BETFNFashionDocumentInsert.TransferFields(BETFNFashionDocument);
                    BETFNFashionDocumentInsert."Entry No." := NextEntryNo;
                    NextEntryNo := NextEntryNo + 1;
                    BETFNFashionDocumentInsert."Source Table" := DestinationTableNo;
                    BETFNFashionDocumentInsert."Source SystemId" := DestinationSystemId;
                    BETFNFashionDocumentInsert.Insert();

                    if DeleteSourceDocuments then
                        RemoveDocument(BETFNFashionDocument, false);
                end;
            until BETFNFashionDocument.Next() = 0;
        end;
    end;

    /// <summary>
    /// Call the fashion document page.
    /// </summary>
    /// <param name="RecRef">The RecRef of the record for which the fashion documents should be edited.</param>
    procedure EditDocuments(RecRef: RecordRef)
    var
        BETFNFashionDocuments: Page "BET FN Fashion Documents";
    begin
        BETFNFashionDocuments.SetSourceRef(RecRef);
        BETFNFashionDocuments.ManageColumns(RecRef);
        BETFNFashionDocuments.EditFashionDocuments(RecRef);
        BETFNFashionDocuments.Run();
    end;

    /// <summary>
    /// Checks if a fashion document exists.
    /// </summary>
    /// <param name="RecRef">RecRef of source table that should be checked</param>
    /// <returns>True if one or more fashion documents exist. false otherwise.</returns>
    procedure HasDocument(RecRef: RecordRef): Boolean
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        BETFNFashionDocument.SetRange("Source Table", RecRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecRef.Field(RecRef.SystemIdNo()).Value());

        exit(not BETFNFashionDocument.IsEmpty());
    end;

    /// <summary>
    /// Deletes a fashion document and it's media on the source table.
    /// </summary>
    /// <param name="BETFNFashionDocument">The fashion document that will be deleted.</param>
    /// <param name="Prompt">True will ask for confirmation. false otherwise.</param>
    /// <returns>True if deletion was successful. false otherwise.</returns>
    procedure RemoveDocument(var BETFNFashionDocument: Record "BET FN Fashion Document"; Prompt: Boolean): Boolean
    var
        RemoveQst: Label 'Do you want to remove %1?', Comment = '%1';
        Remove: Boolean;
    begin
        BETFNFashionDocument.TestField("Delete Not Allowed", false);

        if Prompt then
            if not Confirm(RemoveQst, false, BETFNFashionDocument.TableCaption()) then
                Remove := false;

        if Remove then begin
            if BETFNFashionDocument."Default Picture" and not CalledFromItemDelete_G then
                DeleteMediaOnSourceTable(BETFNFashionDocument);

            BETFNFashionDocument.Delete(true);
            exit(true);
        end
    end;

    /// <summary>
    /// Delete all fashion documents for a RecRef.
    /// </summary>
    /// <param name="RecRef">The RecRef of the source table.</param>
    /// <param name="ShowWarning">True will ask for confirmation.</param>
    procedure RemoveDocuments(RecRef: RecordRef; ShowWarning: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        DeleteRecordAndAttachmentsQst: Label 'Fashion Document found. Delete Record and Attachments?';
        ExistingDocumentsErr: Label 'Cancelled due to existing documents.';
        DocumentDeletionErr: Label 'Error while deleting the fashion document.';
    begin
        BETFNFashionDocument.SetRange("Source Table", RecRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecRef.Field(RecRef.SystemIdNo()).Value());

        if not BETFNFashionDocument.IsEmpty() then begin
            if ShowWarning then
                if not Confirm(DeleteRecordAndAttachmentsQst, false) then
                    Error(ExistingDocumentsErr);

            BETFNFashionDocument.FindSet(true, false);
            repeat
                if not RemoveDocument(BETFNFashionDocument, false) then
                    Error(DocumentDeletionErr);
            until BETFNFashionDocument.Next() = 0;
        end;
    end;

    #endregion

    #region picture

    /// <summary>
    /// Gets "best" picture for an item by searching for assigned pictures for item/assigned colours. 
    /// </summary>
    /// <param name="ItemNo">The item no. to find a picture for.</param>
    /// <param name="ColourCode">The colour code to find a picture for.</param>
    /// <param name="BETFNFashionDocument">The fashion document/picture that might be found.</param>
    /// <returns>True if a picture was found.</returns>
    procedure GetColourPicture(ItemNo: Code[20]; ColourCode: Code[35]; var BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean
    var
        Item: Record Item;
        BETFNFashionDocumentSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        RecRef: RecordRef;
    begin
        if (ItemNo = '') and (ColourCode = '') then
            exit(false);

        // Get default picture for item no. if no colour is given
        if ColourCode = '' then begin
            Item.Get(ItemNo);
            RecRef.GetTable(Item);
            exit(GetDefaultPicture(RecRef, BETFNFashionDocument));
        end;

        // Check if Assigned Colour has a default picture
        if BETFNFashionDocumentSrcTabs.Get(Database::"BET FN Colours Assigned") then begin
            BETFNFashionDocument.Reset();
            BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colours Assigned");
            BETFNColoursAssigned.Get(ItemNo, ColourCode);
            BETFNFashionDocument.SetRange("Source SystemId", BETFNColoursAssigned.SystemId);
            BETFNFashionDocument.SetRange("Default Picture", true);
            if BETFNFashionDocument.FindFirst() then
                exit(true);
        end;

        // Check if item has a picture with an assigned colour code (that is not a default picture)
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
        Item.Get(ItemNo);
        BETFNFashionDocument.SetRange("Source SystemId", Item.SystemId);
        BETFNFashionDocument.SetRange("Colour Code", ColourCode);
        BETFNFashionDocument.SetRange("Show in Colours Assigned", true);
        if BETFNFashionDocument.FindFirst() then
            exit(true)
        else begin
            Item.Get(ItemNo);
            RecRef.GetTable(Item);
            exit(GetDefaultPicture(RecRef, BETFNFashionDocument));
        end;
    end;

    /// <summary>
    /// Get default picture for RecRef.
    /// </summary>
    /// <param name="RecRef">The RecRef for the source table</param>
    /// <param name="BETFNFashionDocument">The fashion document/picture that might be found.</param>
    /// <returns>True if a default picture was found.</returns>
    procedure GetDefaultPicture(RecRef: RecordRef; var BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", RecRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecRef.Field(RecRef.SystemIdNo()).Value());
        BETFNFashionDocument.SetRange("Default Picture", true);

        if BETFNFashionDocument.FindFirst() then begin
            BETFNFashionDocument.SetRecFilter();
            exit(true);
        end else
            exit(false);
    end;

    /// <summary>
    /// Get image from external url and store in media-field of fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The fashion document in which the image will be embedded.</param>
    procedure GetImageFromURLForFashionDocument(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        IsHandled: Boolean;
        Client: HttpClient;
        Response: HttpResponseMessage;
        InStream: InStream;
        ResponseInStream: InStream;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
        HttpResponseErr: Label 'Http GET Error.', Comment = '%1';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1';
        OutStream: OutStream;
    begin
        IsHandled := false;
        OnBeforeGetImageFromURLForFashionDocument(BETFNFashionDocument, IsHandled);
        if IsHandled then
            exit;

        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        if not BETFNFashionDocTypAssgd."Create thumbnail" then
            exit;

        Client.Clear();

        if BETFNFashionDocTypAssgd."Basic Auth" then
            if (BETFNFashionDocTypAssgd."HTTP Request User" <> '') and (BETFNFashionDocTypAssgd."HTTP Request Password" <> '') then begin
                TempBlob.CreateInStream(InStream);
                TempBlob.CreateOutStream(OutStream);
                OutStream.WriteText(StrSubstNo(Format1Lbl, BETFNFashionDocTypAssgd."HTTP Request User", BETFNFashionDocTypAssgd."HTTP Request Password"));
                Client.DefaultRequestHeaders().Add('Authorization', StrSubstNo(Format2Lbl, Base64Convert.ToBase64(InStream)));
            end;

        if BETFNFashionDocTypAssgd."Default Windows Auth" then
            Client.UseDefaultNetworkWindowsAuthentication();

        if BETFNFashionDocTypAssgd.Timeout > 0 then
            Client.Timeout(BETFNFashionDocTypAssgd.Timeout);

        if not Client.Get(BETFNFashionDocument."Storage Pointer", Response) then
            Error(HttpResponseErr);

        if not Response.IsSuccessStatusCode() then
            Error(HttpStatusErr, Response.HttpStatusCode);

        Response.Content().ReadAs(ResponseInStream);
        BETFNFashionDocument.Media.ImportStream(ResponseInStream, BETFNFashionDocument.Description);
        if BETFNTenantMediaMgt.IsPicture(BETFNFashionDocument.Media.MediaId()) then
            BETFNTenantMediaMgt.ShrinkTenantMediaSet(BETFNFashionDocument.Media.MediaId())
        else
            Clear(BETFNFashionDocument.Media);
    end;

    /// <summary>
    /// Get default picture in temp blob.
    /// </summary>
    /// <param name="TempBlob">The temp blob which will contain the picture.</param>
    /// <param name="SourceRecRef">The RecRef of the source table.</param>
    /// <returns></returns>
    procedure GetPictureForRecord(var TempBlob: Codeunit "Temp Blob"; SourceRecRef: RecordRef): Boolean
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        if not GetDefaultPicture(SourceRecRef, BETFNFashionDocument) then
            // Check if default picture exists
            if SourceRecRef.Number() = Database::Item then begin
                GetPictureFromItem(SourceRecRef, TempBlob);
                exit(TempBlob.HasValue());
            end else
                exit(false);

        GetPictureFromFDocInBlob(BETFNFashionDocument, TempBlob);

        exit(TempBlob.HasValue());
    end;

    /// <summary>
    /// Get Picture from Fashion Document in TempBlob.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source fashion document that contains a media field.</param>
    /// <param name="TempBlob">The target temp blob in which the media field will be streamed.</param>
    procedure GetPictureFromFDocInBlob(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        TenantMedia: Record "Tenant Media";
        InStream: InStream;
        OutStream: OutStream;
    begin
        TempBlob.CreateOutStream(OutStream);
        if BETFNFashionDocument.Media.Count() > 0 then begin
            TenantMedia.Get(BETFNFashionDocument.Media.Item(1));
            TenantMedia.CalcFields(Content);
            TenantMedia.Content.CreateInStream(InStream);
            CopyStream(OutStream, InStream);
        end;
    end;

    /// <summary>
    /// Stream Picture-MedieSet-field from Item in TempBlob.
    /// </summary>
    /// <param name="RecRef"></param>
    /// <param name="TempBlob">The target temp blob in which the media field will be streamed.</param>
    /// <returns>True if TembBlob contains picture.</returns>
    procedure GetPictureFromItem(RecRef: RecordRef; var TempBlob: Codeunit "Temp Blob"): Boolean
    var
        TenantMediaSet: Record "Tenant Media Set";
        TenantMedia: Record "Tenant Media";
        Item: Record Item;
        InStream: InStream;
        OutStream: OutStream;
    begin
        RecRef.SetTable(Item);
        if Item.Picture.Count() <> 0 then begin
            TenantMediaSet.SetRange(ID, Item.Picture.MediaId());
            if TenantMediaSet.FindFirst() then
                if TenantMedia.Get(TenantMediaSet."Media ID".MediaId()) then begin
                    TenantMedia.CalcFields(Content);
                    if not TenantMedia.Content.HasValue() then
                        exit(false);

                    TenantMedia.Content.CreateInStream(InStream);
                    TempBlob.CreateOutStream(OutStream);
                    CopyStream(OutStream, InStream);
                    exit(true);
                end;
        end;
    end;

    procedure MovePictures()
    var
        Item: Record Item;
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
    begin
        // TEMPORARY fn upgrade function. delete wenn blob is deleted.
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
        //FashionDocument.SetFilter("File Extension", '%1|%2', 'jpg', 'png');
        BETFNFashionDocument.SetRange("Storage Type", BETFNFashionDocument."Storage Type"::"Database");
        BETFNFashionDocument.FindSet();
        BETFNFashionDocSrcTabs.Get(BETFNFashionDocument."Source Table");
        BETFNFashionDocSrcTabs."Use Media on Source Table" := true;
        BETFNFashionDocSrcTabs.Modify();
        repeat
            if Item.GetBySystemId(BETFNFashionDocument."Source SystemId") then begin
                GetPictureFromFDocInBlob(BETFNFashionDocument, TempBlob);
                TempBlob.CreateInStream(InStream);
                BETFNFashionDocument.Media.ImportStream(InStream, BETFNFashionDocument."File Name");
                BETFNFashionDocument.Modify();
                if BETFNFashionDocument."Default Picture" then begin
                    BETFNFashionDocument.Validate("Default Picture", true);
                    BETFNFashionDocument.Modify();
                end;
            end;
        until BETFNFashionDocument.Next() = 0;
    end;

    #endregion

    #region media

    /// <summary>
    /// Deletes media field on source tables (Item/"Colours Assigned") of the fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The fashion document which defines the source table.</param>
    procedure DeleteMediaOnSourceTable(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        Item: Record Item;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if not (BETFNFashionDocument."Source Table" in [Database::Item, Database::"BET FN Colours Assigned"]) then
            case BETFNFashionDocument."Source Table" of
                Database::Item:
                    begin
                        Item.GetBySystemId(BETFNFashionDocument."Source SystemId");
                        if not IsNullGuid(Item.Picture.MediaId()) then begin
                            // DeleteTenantMediaSet(Item.Picture.MediaId()); do not delete media set - image is still used in fashion document
                            Clear(Item.Picture);
                            Item.Modify();
                        end;
                    end;
                Database::"BET FN Colours Assigned":
                    DeleteMediaOnColoursAssigned(BETFNFashionDocument);
            end;
    end;

    /// <summary>
    /// Deletes media field on source table "Colours Assigned".
    /// </summary>
    /// <param name="BETFNFashionDocument">The fashion document which defines the source table.</param>
    procedure DeleteMediaOnColoursAssigned(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        BETFNFashionDocument.TestField("Source Table", Database::Item);
        BETFNColoursAssigned.GetBySystemId(BETFNFashionDocument."Source SystemId");
        if not IsNullGuid(BETFNColoursAssigned."Picture (Media)".MediaId()) then begin
            Clear(BETFNColoursAssigned."Picture (Media)");
            BETFNColoursAssigned.Modify();
        end;
    end;

    /// <summary>
    /// Update media field on "Colours Assigned" table using a fashion document for an item as source.
    /// </summary>
    /// <param name="BETFNFashionDocument">The media of this fashion document will be transfered to the colours assigned media field.</param>
    procedure UpdateMediaOnColoursAssignedFromItem(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        if not (BETFNFashionDocument."Source Table" = Database::Item) or (BETFNFashionDocument."Colour Code" = '') then
            exit;

        BETFNFashionDocSrcTabs.Get(Database::"BET FN Colours Assigned");

        BETFNColoursAssigned.GetBySystemId(BETFNFashionDocument."Source SystemId");

        // if not IsNullGuid(ColoursAssigned."Picture (Media)".MediaId()) then
        //   DeleteTenantMediaSet(ColoursAssigned."Picture (Media)".MediaId());

        Clear(BETFNColoursAssigned."Picture (Media)");
        BETFNColoursAssigned."Picture (Media)".Insert(BETFNFashionDocument.Media.Item(1));
        BETFNColoursAssigned.Modify();
    end;

    /// <summary>
    /// Update media field on "Colours Assigned" table with media field from fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The media of this fashion document will be transfered to the colours assigned media field.</param>
    procedure UpdateMediaOnColoursAssigned(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        BETFNFashionDocSrcTabs.Get(BETFNFashionDocument."Source Table");

        BETFNColoursAssigned.GetBySystemId(BETFNFashionDocument."Source SystemId");

        // if not IsNullGuid(ColoursAssigned."Picture (Media)".MediaId()) then
        //     DeleteTenantMediaSet(ColoursAssigned."Picture (Media)".MediaId());

        Clear(BETFNColoursAssigned."Picture (Media)");
        if BETFNFashionDocument."Default Picture" then
            BETFNColoursAssigned."Picture (Media)".Insert(BETFNFashionDocument.Media.Item(1));

        BETFNColoursAssigned.Modify();
    end;

    /// <summary>
    /// Update mediaset field on item tables with media field from fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source table of this fashion document will be updated.</param>
    procedure UpdateMediaOnItem(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        Item: Record Item;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        Item.GetBySystemId(BETFNFashionDocument."Source SystemId");

        // if not IsNullGuid(Item.Picture.MediaId()) then
        //     DeleteTenantMediaSet(Item.Picture.MediaId());

        Clear(Item.Picture);
        if BETFNFashionDocument."Default Picture" then
            Item.Picture.Insert(BETFNFashionDocument.Media.Item(1));

        Item.Modify();
    end;

    /// <summary>
    /// Update mediaset field on source tables with media field from fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source table of this fashion document will be updated.</param>
    procedure UpdateMediaOnSourceTable(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        Item: Record Item;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        // skip update if source table update is disabled
        BETFNFashionDocSrcTabs.Get(BETFNFashionDocument."Source Table");
        if not BETFNFashionDocSrcTabs."Use Media on Source Table" then
            exit;

        // only item and colours assigned have a own media field
        if not (BETFNFashionDocument."Source Table" in [Database::Item, Database::"BET FN Colours Assigned"]) then
            exit;

        case BETFNFashionDocument."Source Table" of
            Database::Item:
                // Update media field on Item table
                UpdateMediaOnItem(BETFNFashionDocument);
            Database::"BET FN Colours Assigned":
                // Update media field on Colours Assigned table
                UpdateMediaOnColoursAssigned(BETFNFashionDocument);
        end;
    end;

    #endregion

    #region helper

    procedure SetCalledFromItemDelete(CalledFromItemDelete: Boolean)
    begin
        CalledFromItemDelete_G := CalledFromItemDelete;
    end;

    /// <summary>
    /// Fill text-array with fieldnames and captions.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table of the fashion document.</param>
    /// <param name="FashionDocumentsArray_P">This array that will be filled with name and caption.</param>
    [Obsolete('Replaced by ''Source SystemId''', '18.0')]
    procedure FillFashionDocumentsArray(RecRef_PRR: RecordRef; var FashionDocumentsArray_P: array[4, 3] of Text)
    var
        ConfigValidateManagement_LC: Codeunit "Config. Validate Management";
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        i: Integer;
        OptionValue_L: Integer;
        OnlyDesignedForKeyFieldsErr: Label 'Fashion Documents are only designed for %1 primary key fields.', Comment = '%1';
    begin
        Clear(FashionDocumentsArray_P);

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
        end;
    end;

    /// <summary>
    /// Fill text-array with primary key fields.
    /// </summary>
    /// <param name="RecRef_PRR">The RecRef of the source table of the fashion document.</param>
    /// <param name="PK_P">This array that will be filled with the primary key values.</param>
    [Obsolete('Replaced by ''Source SystemId''', '18.0')]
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

    #endregion

    #region events

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetImageFromURLForFashionDocument(var BETFNFashionDocument: Record "BET FN Fashion Document"; var IsHandled: Boolean)
    begin
    end;

    #endregion
}