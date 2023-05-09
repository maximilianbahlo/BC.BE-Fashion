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
        BETFNFashionDocument."Source Table" := SourceTable;
        BETFNFashionDocument."Source SystemId" := SourceSystemId;
        BETFNFashionDocument.Insert(true);
    end;

    /// <summary>
    /// Creates a new fashion document from a camera upload.
    /// </summary>
    /// <param name="RecRef">The RecordRef of the source table.</param>
    procedure CreateDocumentFromCamera(RecRef: RecordRef)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        Camera: Codeunit Camera;
        PictureInStream: InStream;
        PictureName: Text;
        CouldNotTakePictureErr: Label 'Could not take a picture. Please check your device settings and make sure you are logged-in via a secure connection (HTTPS).';
        CamNotAvailableErr: Label 'Camera is not available. Please check your device settings and make sure you are logged-in via a secure connection (HTTPS).';
        // Test
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        OutStream: OutStream;
        Data: text;
    begin
        if not Camera.IsAvailable() then
            Error(CamNotAvailableErr);

        if Camera.GetPicture(PictureInStream, PictureName) then begin
            BETFNFashionDocument := CreateDocument(RecRef);

            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            case BETFNFashionDocument."Source Table" of
                Database::"Purchase Line":
                    if BETFNFashionSetup."Img Attachment Type (Purchase)" <> '' then
                        BETFNFashionDocument.Validate("Attachment Type", BETFNFashionSetup."Img Attachment Type (Purchase)");
                Database::"Sales Line":
                    if BETFNFashionSetup."Img Attachment Type (Sales)" <> '' then
                        BETFNFashionDocument.Validate("Attachment Type", BETFNFashionSetup."Img Attachment Type (Sales)");
            end;

            UploadFromStream(BETFNFashionDocument, PictureInStream, 'Camera');

            BETFNFashionDocument.Modify(true);
        end else
            Error(CouldNotTakePictureErr);
    end;

    /// <summary>
    /// Copy all fashion documents for a source record to a destination record.
    /// </summary>
    /// <param name="SourceTableNo">The Source table id.</param>
    /// <param name="SourceSystemId">The SystemId of the source table.</param>
    /// <param name="DestinationTableNo">The Target table id.</param>
    /// <param name="DestinationSystemId">The SystemId of the target table.</param>
    /// <param name="DeleteSourceDocuments">Delete fashion documents of source table (cut and paste).</param>
    [Obsolete('replace by procedure CopyDocumentsEx', '20.4')]
    procedure CopyDocuments(SourceTableNo: Integer; SourceSystemId: Guid; DestinationTableNo: Integer; DestinationSystemId: Guid; DeleteSourceDocuments: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentInsert: Record "BET FN Fashion Document";
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Source Table", "Source SystemId");
        BETFNFashionDocument.SetRange("Source Table", SourceTableNo);
        BETFNFashionDocument.SetRange("Source SystemId", SourceSystemId);
        if BETFNFashionDocument.FindSet(true, false) then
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
                    BETFNFashionDocumentInsert."Source Table" := DestinationTableNo;
                    BETFNFashionDocumentInsert."Source SystemId" := DestinationSystemId;
                    BETFNFashionDocumentInsert.Insert();

                    if DeleteSourceDocuments then
                        RemoveDocument(BETFNFashionDocument, false);
                end;
            until BETFNFashionDocument.Next() = 0;
    end;

    procedure CopyDocumentsEx(SourceTableNo: Integer; SourceSystemId: Guid; DestinationTableNo: Integer; DestinationSystemId: Guid; DeleteSourceDocuments: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentInsert: Record "BET FN Fashion Document";
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Source Table", "Source SystemId");
        BETFNFashionDocument.SetRange("Source Table", SourceTableNo);
        BETFNFashionDocument.SetRange("Source SystemId", SourceSystemId);
        if BETFNFashionDocument.FindSet(true, false) then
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
                    BETFNFashionDocumentInsert."Source Table" := DestinationTableNo;
                    BETFNFashionDocumentInsert."Source SystemId" := DestinationSystemId;
                    BETFNFashionDocumentInsert.Insert();

                    if DeleteSourceDocuments then
                        RemoveDocumentEx(BETFNFashionDocument, false);
                end;
            until BETFNFashionDocument.Next() = 0;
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
    /// Call the fashion document page.
    /// </summary>
    /// <param name="RecRef">The RecRef of the record for which the fashion documents should be edited.</param>
    procedure OpenDocuments(RecRef: RecordRef)
    var
        BETFNFashionDocuments: Page "BET FN Fashion Documents";
    begin
        BETFNFashionDocuments.SetSourceRef(RecRef);
        BETFNFashionDocuments.ManageColumns(RecRef);
        BETFNFashionDocuments.EditFashionDocuments(RecRef);
        BETFNFashionDocuments.Editable := false;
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
    /// Deletes a external document and it's media on the source table.
    /// </summary>
    /// <param name="BETFNFashionDocument">The fashion document that will be deleted.</param>
    /// <param name="Prompt">True will ask for confirmation. false otherwise.</param>
    /// <returns>True if deletion was successful. false otherwise.</returns>
    [Obsolete('replaced by procedure RemoveDocumentEx', '20.4')]
    procedure RemoveDocument(var BETFNFashionDocument: Record "BET FN Fashion Document"; Prompt: Boolean): Boolean
    var
        RemoveQst: Label 'Do you want to remove %1?', Comment = '%1';
        Remove: Boolean;
    begin
        BETFNFashionDocument.TestField("Delete Not Allowed", false);
        Remove := true;

        if Prompt then
            if not Confirm(RemoveQst, false, BETFNFashionDocument.TableCaption()) then
                Remove := false;

        if Remove then begin
            if BETFNFashionDocument."Default Picture" and not CalledFromItemDelete_G then
                DeleteMediaOnSourceTable(BETFNFashionDocument);

            // delete remotefile
            DeleteFile(BETFNFashionDocument, true);

            BETFNFashionDocument.Delete(true);
            exit(true);
        end
    end;

    procedure RemoveDocumentEx(var BETFNFashionDocument: Record "BET FN Fashion Document"; Prompt: Boolean): Boolean
    var
        RemoveQst: Label 'Do you want to remove %1?', Comment = '%1';
        Remove: Boolean;
    begin
        BETFNFashionDocument.TestField("Delete Not Allowed", false);
        Remove := true;

        if Prompt then
            if not Confirm(RemoveQst, false, BETFNFashionDocument.TableCaption()) then
                Remove := false;

        if Remove then begin
            if BETFNFashionDocument."Default Picture" and not CalledFromItemDelete_G then
                DeleteMediaOnSourceTable(BETFNFashionDocument);

            // delete remotefile
            DeleteFileEx(BETFNFashionDocument, true);

            BETFNFashionDocument.Delete(true);
            exit(true);
        end
    end;

    /// <summary>
    /// Delete all fashion documents for a RecRef.
    /// </summary>
    /// <param name="RecRef">The RecRef of the source table.</param>
    /// <param name="ShowWarning">True will ask for confirmation.</param>
    [Obsolete('replaced by procedure RemoveDocumentsEx', '20.4')]
    procedure RemoveDocuments(RecRef: RecordRef; ShowWarning: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        DeleteRecordAndAttachmentsQst: Label 'External Document found. Delete Record and Attachments?';
        ExistingDocumentsErr: Label 'Cancelled due to existing documents.';
        DocumentDeletionErr: Label 'Error while deleting the external document.';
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

    /// <summary>
    /// Delete all fashion documents for a RecRef.
    /// </summary>
    /// <param name="RecRef">The RecRef of the source table.</param>
    /// <param name="ShowWarning">True will ask for confirmation.</param>    
    procedure RemoveDocumentsEx(RecRef: RecordRef; ShowWarning: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        DeleteRecordAndAttachmentsQst: Label 'External Document found. Delete Record and Attachments?';
        ExistingDocumentsErr: Label 'Cancelled due to existing documents.';
        DocumentDeletionErr: Label 'Error while deleting the external document.';
    begin
        BETFNFashionDocument.SetRange("Source Table", RecRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecRef.Field(RecRef.SystemIdNo()).Value());

        if not BETFNFashionDocument.IsEmpty() then begin
            if ShowWarning then
                if not Confirm(DeleteRecordAndAttachmentsQst, false) then
                    Error(ExistingDocumentsErr);

            BETFNFashionDocument.FindSet(true, false);
            repeat
                if not RemoveDocumentEx(BETFNFashionDocument, false) then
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

    [Obsolete('Replaced by procedure CreateThumbnailEx', '20.4')]
    procedure CreateThumbnail(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        TempBlob: Codeunit "Temp Blob";
        ResponseInStream: InStream;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        if not BETFNFashionDocTypAssgd."Create thumbnail" then
            exit;

        FetchFileFromRemote(BETFNFashionDocument, TempBlob);

        TempBlob.CreateInStream(ResponseInStream);
        BETFNFashionDocument.Media.ImportStream(ResponseInStream, BETFNFashionDocument.Description);
        if BETFNTenantMediaMgt.IsPicture(BETFNFashionDocument.Media.MediaId()) then
            BETFNTenantMediaMgt.ShrinkTenantMediaSet(BETFNFashionDocument.Media.MediaId())
        else
            Clear(BETFNFashionDocument.Media);
    end;

    procedure CreateThumbnailEx(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        TempBlob: Codeunit "Temp Blob";
        ResponseInStream: InStream;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        if not BETFNFashionDocTypAssgd."Create thumbnail" then
            exit;

        if BETFNFashionDocTypAssgd."Storage Type Ex" = BETFNFashionDocTypAssgd."Storage Type Ex"::Database then
            exit;

        FetchFileFromRemoteEx(BETFNFashionDocument, TempBlob);

        TempBlob.CreateInStream(ResponseInStream);
        BETFNFashionDocument.Media.ImportStream(ResponseInStream, BETFNFashionDocument.Description);
        if BETFNTenantMediaMgt.IsPicture(BETFNFashionDocument.Media.MediaId()) then
            BETFNTenantMediaMgt.ShrinkTenantMediaSet(BETFNFashionDocument.Media.MediaId())
        else
            Clear(BETFNFashionDocument.Media);

        BETFNFashionDocument.Modify();
    end;

    [Obsolete('Replaced by procedure OpenFileEx', '20.4')]
    procedure OpenFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
    begin
        GetHandler(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.OpenFile(BETFNFashionDocument);
    end;

    procedure OpenFileEx(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.OpenFile(BETFNFashionDocument);
    end;

    [Obsolete('Replaced by procedure UploadFileEx', '20.4')]
    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
    begin
        GetHandler(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.UploadFile(BETFNFashionDocument);
    end;

    procedure UploadFileEx(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.UploadFile(BETFNFashionDocument);
    end;

    [Obsolete('Replaced by procedure UploadBase64Ex', '20.4')]
    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
    begin
        GetHandler(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.UploadBase64(BETFNFashionDocument, Data, FileName);
    end;

    procedure UploadBase64Ex(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.UploadBase64(BETFNFashionDocument, Data, FileName);
    end;

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.UploadFromStream(BETFNFashionDocument, DataInStream, FileName);
    end;

    [Obsolete('Replaced by procedure FetchFileFromRemoteEx', '20.4')]
    procedure FetchFileFromRemote(var BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
    begin
        GetHandler(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.FetchFileFromRemote(BETFNFashionDocument, TempBlob);
    end;

    procedure FetchFileFromRemoteEx(var BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.FetchFileFromRemote(BETFNFashionDocument, TempBlob);
    end;

    [Obsolete('Replaced by procedure DeleteFileEx', '20.4')]
    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
    begin
        GetHandler(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.DeleteFile(BETFNFashionDocument, ThrowError);
    end;

    procedure DeleteFileEx(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.DeleteFile(BETFNFashionDocument, ThrowError);
    end;

    [Obsolete('Replaced by procedure CheckConnectionEx', '20.4')]
    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
        TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary;
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
    begin
        TempBETFNFashionDocument."Storage Type" := BETFNFashionDocTypAssgd."Storage Type";
        GetHandler(BETFNFashionDocStorage, TempBETFNFashionDocument);
        BETFNFashionDocStorage.CheckConnection(BETFNFashionDocTypAssgd);
    end;

    procedure CheckConnectionEx(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
        TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary;
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        TempBETFNFashionDocument."Storage Type Ex" := BETFNFashionDocTypAssgd."Storage Type Ex";
        GetHandlerEx(BETFNFashionDocStorage, TempBETFNFashionDocument);
        BETFNFashionDocStorage.CheckConnection(BETFNFashionDocTypAssgd);
    end;

    [Obsolete('replaced by procedure GetHandlerEx', '20.4')]
    local procedure GetHandler(var BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage"; BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        BETFNFashionDocStorage := BETFNFashionDocument."Storage Type";
    end;

    local procedure GetHandlerEx(var BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex"; BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        BETFNFashionDocStorage := BETFNFashionDocument."Storage Type Ex";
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
        if (BETFNFashionDocument."Source Table" in [Database::Item, Database::"BET FN Colours Assigned"]) then
            case BETFNFashionDocument."Source Table" of
                Database::Item:
                    begin
                        if Item.GetBySystemId(BETFNFashionDocument."Source SystemId") then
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
        Item: Record Item;
    begin
        BETFNFashionDocument.TestField("Source Table", Database::Item);
        Item.GetBySystemId(BETFNFashionDocument."Source SystemId");
        BETFNColoursAssigned.Get(Item."No.", BETFNFashionDocument."Colour Code");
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
        Item: Record Item;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        if not (BETFNFashionDocument."Source Table" = Database::Item) or (BETFNFashionDocument."Colour Code" = '') then
            exit;

        BETFNFashionDocSrcTabs.Get(Database::"BET FN Colours Assigned");

        Item.GetBySystemId(BETFNFashionDocument."Source SystemId");
        BETFNColoursAssigned.Get(Item."No.", BETFNFashionDocument."Colour Code");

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
        // skip historical entries with old primary key
        if IsNullGuid(BETFNFashionDocument."Source SystemId") then
            exit;

        Item.GetBySystemId(BETFNFashionDocument."Source SystemId");

        // if not IsNullGuid(Item.Picture.MediaId()) then
        //     DeleteTenantMediaSet(Item.Picture.MediaId());     

        Clear(Item.Picture);
        if BETFNFashionDocument."Default Picture" and (BETFNFashionDocument.Media.Count = 1) then
            Item.Picture.Insert(BETFNFashionDocument.Media.Item(1));

        Item.Modify();
    end;

    /// <summary>
    /// Update mediaset field on source tables with media field from fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source table of this fashion document will be updated.</param>
    procedure UpdateMediaOnSourceTable(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        // skip update if source table update is disabled
        BETFNFashionDocSrcTabs.Get(BETFNFashionDocument."Source Table");
        if not BETFNFashionDocSrcTabs."Use Media on Source Table" then
            exit;

        UpdateMediaOnSourceTable(BETFNFashionDocSrcTabs, BETFNFashionDocument);
    end;

    /// <summary>
    /// Update mediaset field on source tables with media field from fashion document.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source table of this fashion document will be updated.</param>
    /// <param name="BETFNFashionDocSrcTabs"></param>
    procedure UpdateMediaOnSourceTable(BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs"; BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        Item: Record Item;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";

    begin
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

    procedure UpdateMediaOnSourceTableForAllExternalDocuments(BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs")
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", BETFNFashionDocSrcTabs."Source Table No.");
        BETFNFashionDocument.Setrange("Default Picture", true);
        if BETFNFashionDocument.FindSet(true, false) then begin
            BETFNDialogMgt.OpenDialog(BETFNFashionDocument.Count(), BETFNFashionDocument.TableCaption);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                UpdateMediaOnSourceTable(BETFNFashionDocSrcTabs, BETFNFashionDocument);
            until BETFNFashionDocument.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    procedure DeleteMediaOnSourceTableForAllExternalDocuments(BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs")
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ImportFilesTxt: Label 'Import Files: ';
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", BETFNFashionDocSrcTabs."Source Table No.");
        BETFNFashionDocument.Setrange("Default Picture", true);
        if BETFNFashionDocument.FindSet(true, false) then begin
            BETFNDialogMgt.OpenDialog(BETFNFashionDocument.Count(), BETFNFashionDocument.TableCaption);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                DeleteMediaOnSourceTable(BETFNFashionDocument);
            until BETFNFashionDocument.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    #endregion

    #region helper

    procedure SetCalledFromItemDelete(CalledFromItemDelete: Boolean)
    begin
        CalledFromItemDelete_G := CalledFromItemDelete;
    end;

    #endregion

    #region events

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetImageFromURLForFashionDocument(var BETFNFashionDocument: Record "BET FN Fashion Document"; var IsHandled: Boolean)
    begin
    end;

    #endregion
}