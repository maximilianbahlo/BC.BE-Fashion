/// <summary>
/// This codeunit provides functionality for handling fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>

codeunit 5232724 "BET FN Fashion Document Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = rm,
                      tabledata "BET FN Fashion Doc Src Tabs" = r,
                      tabledata "BET FN Fashion Doc Typ Assgd" = r,
                      tabledata "BET FN Fashion Document" = rmid,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item" = rm,
                      tabledata "Tenant Media" = r,
                      tabledata "Tenant Media Set" = r;

    var
        CalledFromItemDelete_G: Boolean;

    #region CRUD

    /// <summary>
    /// Creates a new fashion document.
    /// </summary>
    /// <param name="RecordRef">The RecordRef of the source table.</param>
    /// <returns>The newly created fashion document.</returns>
    procedure CreateDocument(RecordRef: RecordRef) BETFNFashionDocument: Record "BET FN Fashion Document"
    begin
        BETFNFashionDocument.Init();
        BETFNFashionDocument."Source Table" := RecordRef.Number();
        BETFNFashionDocument."Source SystemId" := RecordRef.Field(RecordRef.SystemIdNo()).Value();
        if RecordRef.Number() = Database::"BET FN Colours Assigned" then
            BETFNFashionDocument."Colour Code" := GetColourCode(RecordRef);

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

    procedure TakePictureForSalesLine(var SalesLine: Record "Sales Line")
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        MyNotification: Notification;
        SourceRef: RecordRef;
        ExternalDocumentErrorLbl: Label 'No external documents can be created for table %1. Please add the table in the external documents setup.', Comment = '%1';
    begin
        if not BETFNFashionDocSrcTabs.Get(Database::"Sales Line") then begin
            MyNotification.Message := StrSubstNo(ExternalDocumentErrorLbl, SalesLine.TableCaption);
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end
        else begin
            SourceRef.GetTable(SalesLine);
            CreateDocumentFromCamera(SourceRef);
        end;
    end;

    procedure TakePictureForPurchaseLine(var PurchaseLine: Record "Purchase Line")
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        MyNotification: Notification;
        SourceRef: RecordRef;
        ExternalDocumentErrorLbl: Label 'No external documents can be created for table %1. Please add the table in the external documents setup.', Comment = '%1';
    begin
        if not BETFNFashionDocSrcTabs.Get(Database::"Purchase Line") then begin
            MyNotification.Message := StrSubstNo(ExternalDocumentErrorLbl, PurchaseLine.TableCaption);
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end
        else begin
            SourceRef.GetTable(PurchaseLine);
            CreateDocumentFromCamera(SourceRef);
        end;
    end;

    /// <summary>
    /// Creates a new fashion document from a camera upload.
    /// </summary>
    /// <param name="RecordRef">The RecordRef of the source table.</param>
    procedure CreateDocumentFromCamera(RecordRef: RecordRef)
    var
        Camera: Codeunit Camera;
        TempBlob: Codeunit "Temp Blob";
        TempBlobList: Codeunit "Temp Blob List";
        PictureInStream: InStream;
        TempBlobOutStream: OutStream;
        FileNames: List of [Text];
        CameraNotAvailableErr: Label 'Camera is not available. Please check your device settings and make sure you are logged-in via a secure connection (HTTPS).';
        CouldNotTakePictureErr: Label 'Could not take a picture. Please check your device settings and make sure you are logged-in via a secure connection (HTTPS).';
        PictureName: Text;
    begin
        if not Camera.IsAvailable() then
            Error(CameraNotAvailableErr);
        if Camera.GetPicture(PictureInStream, PictureName) then begin
            FileNames.Add(PictureName);
            TempBlobOutStream := TempBlob.CreateOutStream();
            CopyStream(TempBlobOutStream, PictureInStream);
            TempBlobList.Add(TempBlob);
            UploadMultipleFiles(TempBlobList, FileNames, RecordRef);
        end else
            Error(CouldNotTakePictureErr);
    end;

    procedure CopyDocumentsEx(SourceTableNo: Integer; SourceSystemId: Guid; DestinationTableNo: Integer; DestinationSystemId: Guid; DeleteSourceDocuments: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentInsert: Record "BET FN Fashion Document";
        IsHandled: Boolean;
    begin
        OnBeforeCopyDocumentsEx(SourceTableNo, SourceSystemId, DestinationTableNo, DestinationSystemId, DeleteSourceDocuments, IsHandled);
        if IsHandled then
            exit;
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Source Table", "Source SystemId");
        BETFNFashionDocument.SetRange("Source Table", SourceTableNo);
        BETFNFashionDocument.SetRange("Source SystemId", SourceSystemId);
        if BETFNFashionDocument.FindSet(true) then
            repeat
                // Check if destination record already exists
                BETFNFashionDocumentInsert.Reset();
                BETFNFashionDocumentInsert.SetCurrentKey("Source Table", "Source SystemId");
                BETFNFashionDocumentInsert.SetRange("Source Table", DestinationTableNo);
                BETFNFashionDocumentInsert.SetRange("Source SystemId", DestinationSystemId);
                BETFNFashionDocumentInsert.SetRange("File Name", BETFNFashionDocument."File Name");
                if BETFNFashionDocumentInsert.IsEmpty() then begin
                    BETFNFashionDocumentInsert.Init();
                    BETFNFashionDocumentInsert."Entry No." := 0;
                    BETFNFashionDocumentInsert.TransferFields(BETFNFashionDocument, false);
                    BETFNFashionDocumentInsert."Source Table" := DestinationTableNo;
                    BETFNFashionDocumentInsert."Source SystemId" := DestinationSystemId;
                    BETFNFashionDocumentInsert.Insert();

                    if DeleteSourceDocuments then
                        RemoveDocumentEx(BETFNFashionDocument, false);

                    this.CopyExtDocument(BETFNFashionDocument, BETFNFashionDocumentInsert);
                end;
            until BETFNFashionDocument.Next() = 0;
    end;

    procedure CopyExtDocument(SourceDocument: Record "BET FN Fashion Document"; TargetDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        TempBlob: Codeunit "Temp Blob";
        ErrorInfo: ErrorInfo;
        BETFNFashionDocTypAssgdNotFoundErr: Label 'Fashion document type assignment not found for source table %1 and attachment type %2.', Comment = 'Fashion document type assignment not found for source table %1 and attachment type %2.';
    begin
        if SourceDocument."File Name" = '' then
            exit;

        if not BETFNFashionDocTypAssgd.Get(SourceDocument."Source Table", SourceDocument."Attachment Type") then begin
            ErrorInfo.ErrorType(ErrorType::Client);
            ErrorInfo.Verbosity(Verbosity::Error);
            ErrorInfo.Message(StrSubstNo(BETFNFashionDocTypAssgdNotFoundErr, SourceDocument."Source Table", SourceDocument."Attachment Type"));
            Error(ErrorInfo);
        end;

        TargetDocument."Storage Pointer" := '';
        FetchFileFromRemoteEx(SourceDocument, TempBlob);
        UploadFromStream(TargetDocument, TempBlob.CreateInStream(), TargetDocument."Original File Name");
    end;


    /// <summary>
    /// Call the fashion document page.
    /// </summary>
    /// <param name="RecordRef">The RecRef of the record for which the fashion documents should be edited.</param>
    procedure EditDocuments(RecordRef: RecordRef)
    var
        BETFNFashionDocuments: Page "BET FN Fashion Documents";
    begin
        BETFNFashionDocuments.SetSourceRef(RecordRef);
        BETFNFashionDocuments.ManageColumns(RecordRef);
        BETFNFashionDocuments.EditFashionDocuments(RecordRef);
        BETFNFashionDocuments.Run();
    end;

    /// <summary>
    /// Get the colour code of the record for which the fashion documents should be edited.
    /// </summary>
    /// <param name="RecordRef">The RecRef of the record for which the fashion documents should be edited.</param>
    procedure GetColourCode(RecordRef: RecordRef): Code[35]
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if RecordRef.Number() = Database::"BET FN Colours Assigned" then begin
            BETFNColoursAssigned.GetBySystemId(RecordRef.Field(RecordRef.SystemIdNo()).Value());
            exit(BETFNColoursAssigned."Colour Code");
        end;
        exit('');
    end;

    /// <summary>
    /// Call the fashion document page.
    /// </summary>
    /// <param name="RecordRef">The RecRef of the record for which the fashion documents should be edited.</param>
    procedure OpenDocuments(RecordRef: RecordRef)
    var
        BETFNFashionDocuments: Page "BET FN Fashion Documents";
    begin
        BETFNFashionDocuments.SetSourceRef(RecordRef);
        BETFNFashionDocuments.ManageColumns(RecordRef);
        BETFNFashionDocuments.EditFashionDocuments(RecordRef);
        BETFNFashionDocuments.Editable := false;
        BETFNFashionDocuments.Run();
    end;

    /// <summary>
    /// Checks if a fashion document exists.
    /// </summary>
    /// <param name="RecordRef">RecRef of source table that should be checked</param>
    /// <returns>True if one or more fashion documents exist. false otherwise.</returns>
    procedure HasDocument(RecordRef: RecordRef): Boolean
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        BETFNFashionDocument.SetRange("Source Table", RecordRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecordRef.Field(RecordRef.SystemIdNo()).Value());

        exit(not BETFNFashionDocument.IsEmpty());
    end;

    procedure RemoveDocumentEx(var BETFNFashionDocument: Record "BET FN Fashion Document"; Prompt: Boolean): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        Remove: Boolean;
        RemoveQst: Label 'Do you want to remove %1?', Comment = '%1: External Document';
    begin
        BETFNFashionDocument.TestField("Delete Not Allowed", false);
        Remove := true;

        if Prompt then
            if not ConfirmManagement.GetResponse(StrSubstNo(RemoveQst, BETFNFashionDocument.TableCaption()), false) then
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
    /// <param name="RecordRef">The RecRef of the source table.</param>
    /// <param name="ShowWarning">True will ask for confirmation.</param>    
    procedure RemoveDocumentsEx(RecordRef: RecordRef; ShowWarning: Boolean)
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        ConfirmManagement: Codeunit "Confirm Management";
        DeleteRecordAndAttachmentsQst: Label 'External Document found. Delete Record and Attachments?';
        DocumentDeletionErr: Label 'Error while deleting the external document.';
        ExistingDocumentsErr: Label 'Cancelled due to existing documents.';
    begin
        BETFNFashionDocument.SetRange("Source Table", RecordRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecordRef.Field(RecordRef.SystemIdNo()).Value());

        if not BETFNFashionDocument.IsEmpty() then begin
            if ShowWarning then
                if not ConfirmManagement.GetResponse(DeleteRecordAndAttachmentsQst, false) then
                    Error(ExistingDocumentsErr);

            BETFNFashionDocument.FindSet(true);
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
    [Obsolete('Procedure is not used anymore', '25.5')]
    procedure GetColourPicture(ItemNo: Code[20]; ColourCode: Code[35]; var BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        Item: Record Item;
        RecordRef: RecordRef;
    begin
        if (ItemNo = '') and (ColourCode = '') then
            exit(false);

        // Get default picture for item no. if no colour is given
        if ColourCode = '' then begin
            Item.Get(ItemNo);
            RecordRef.GetTable(Item);
            exit(GetDefaultPicture(RecordRef, BETFNFashionDocument));
        end;

        // Check if Assigned Colour has a default picture
        if BETFNFashionDocSrcTabs.Get(Database::"BET FN Colours Assigned") then begin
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
            RecordRef.GetTable(Item);
            exit(GetDefaultPicture(RecordRef, BETFNFashionDocument));
        end;
    end;

    /// <summary>
    /// Get default picture for RecRef.
    /// </summary>
    /// <param name="RecordRef">The RecRef for the source table</param>
    /// <param name="BETFNFashionDocument">The fashion document/picture that might be found.</param>
    /// <returns>True if a default picture was found.</returns>
    procedure GetDefaultPicture(RecordRef: RecordRef; var BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", RecordRef.Number());
        BETFNFashionDocument.SetRange("Source SystemId", RecordRef.Field(RecordRef.SystemIdNo()).Value());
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
    /// <param name="RecordRef">The RecRef of the source table.</param>
    /// <returns></returns>
    procedure GetPictureForRecord(var TempBlob: Codeunit "Temp Blob"; RecordRef: RecordRef): Boolean
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        if not GetDefaultPicture(RecordRef, BETFNFashionDocument) then
            // Check if default picture exists
            if RecordRef.Number() = Database::Item then begin
                GetPictureFromItem(RecordRef, TempBlob);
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
        IsHandled: Boolean;
    begin
        OnBeforeGetPictureFromFDocInBlob(BETFNFashionDocument, TempBlob, IsHandled);
        if IsHandled then
            exit;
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
    /// <param name="RecordRef"></param>
    /// <param name="TempBlob">The target temp blob in which the media field will be streamed.</param>
    /// <returns>True if TembBlob contains picture.</returns>
    procedure GetPictureFromItem(RecordRef: RecordRef; var TempBlob: Codeunit "Temp Blob"): Boolean
    var
        Item: Record Item;
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
        InStream: InStream;
        OutStream: OutStream;
    begin
        RecordRef.SetTable(Item);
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
        if BETFNFashionDocument."Storage Type Ex" = BETFNFashionDocTypAssgd."Storage Type Ex"::URL then
            ConvertFileToStream(TempBlob, BETFNFashionDocument, ResponseInStream, BETFNFashionDocument."Storage Pointer")
        else
            ConvertFileToStream(TempBlob, BETFNFashionDocument, ResponseInStream, BETFNFashionDocument."File Name");
        BETFNFashionDocument.Media.ImportStream(ResponseInStream, BETFNFashionDocument.Description);

        if BETFNTenantMediaMgt.IsPicture(BETFNFashionDocument.Media.MediaId()) then begin
            // shrink image if necessary, otherwise keep full sized image
            if BETFNFashionDocTypAssgd."Adjust Resolution" then
                BETFNTenantMediaMgt.AdjustPictureResolution(BETFNFashionDocument, TempBlob);

            BETFNTenantMediaMgt.ShrinkTenantMediaSet(BETFNFashionDocument.Media.MediaId());
        end else
            Clear(BETFNFashionDocument.Media);

        BETFNFashionDocument.Modify();
    end;

    procedure ConvertFileToStream(var TempBlob: Codeunit "Temp Blob"; BETFNFashionDocument: Record "BET FN Fashion Document"; var FileInStream: InStream; FileName: Text)
    var
        PDFDocument: Codeunit "PDF Document";
        DocumentReportMgt: Codeunit "Document Report Mgt.";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        InStr: InStream;
    begin

        BETFNFashionDocument.Media.ImportStream(FileInStream, BETFNFashionDocument.Description);

        if BETFNTenantMediaMgt.IsPDF(BETFNFashionDocument.Media.MediaId()) or BETFNTenantMediaMgt.IsMSWord(BETFNFashionDocument.Media.MediaId()) then begin
            if not (FileName.EndsWith('.pdf')) then
                DocumentReportMgt.ConvertWordToPdf(TempBlob, 0);
            TempBlob.CreateInStream(InStr);
            PDFDocument.Load(InStr);
            PDFDocument.ConvertPdfToImage(FileInStream, Enum::"Image Format"::Jpeg, 1);
        end;
        Clear(BETFNFashionDocument.Media);

    end;

    procedure OpenFileEx(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.OpenFile(BETFNFashionDocument);
    end;

    procedure UploadFileEx(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.UploadFile(BETFNFashionDocument);
        CreateThumbnailEx(BETFNFashionDocument);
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

    procedure FetchFileFromRemoteEx(var BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.FetchFileFromRemote(BETFNFashionDocument, TempBlob);
    end;

    procedure DeleteFileEx(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex";
    begin
        GetHandlerEx(BETFNFashionDocStorage, BETFNFashionDocument);
        BETFNFashionDocStorage.DeleteFile(BETFNFashionDocument, ThrowError);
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

    local procedure GetHandlerEx(var BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage Ex"; BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        BETFNFashionDocStorage := BETFNFashionDocument."Storage Type Ex";
    end;

    procedure UploadMultipleFiles(files: List of [FileUpload]; SourceTable: Integer; SourceSystemId: Guid)
    var
        TempBlobList: Codeunit "Temp Blob List";
        FileNames: List of [Text];
    begin
        ExtractFilesFromFileUpload(files, TempBlobList, FileNames);
        this.UploadMulipleFiles(TempBlobList, FileNames, SourceTable, SourceSystemId);
    end;

    procedure UploadMultipleFiles(files: List of [FileUpload]; RecRef: RecordRef)
    var
        TempBlobList: Codeunit "Temp Blob List";
        FileNames: List of [Text];
    begin
        ExtractFilesFromFileUpload(files, TempBlobList, FileNames);
        this.UploadMulipleFiles(TempBlobList, FileNames, RecRef.Number(), RecRef.Field(RecRef.SystemIdNo()).Value());
    end;

    procedure UploadMultipleFiles(TempBlobList: Codeunit "Temp Blob List"; FileNames: List of [Text]; SourceTable: Integer; SourceSystemId: Guid)
    begin
        this.UploadMulipleFiles(TempBlobList, FileNames, SourceTable, SourceSystemId);
    end;

    procedure UploadMultipleFiles(TempBlobList: Codeunit "Temp Blob List"; FileNames: List of [Text]; RecRef: RecordRef)
    begin
        this.UploadMulipleFiles(TempBlobList, FileNames, RecRef.Number(), RecRef.Field(RecRef.SystemIdNo()).Value());
    end;

    local procedure UploadMulipleFiles(TempBlobList: Codeunit "Temp Blob List"; FileNames: List of [Text]; SourceTable: Integer; SourceSystemId: Guid)
    var
        TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary;
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        FashionDocMultipleUpload: Page "Fashion Doc. Multiple Upload";
        RecRef: RecordRef;
        CaptionLbl: Label 'Choose %1 to upload files for %2 %3 %4', Comment = '%1: Caption Attachment Type; %2: Source Table Name; %3: Key Field Name, %4: Source No.';
    begin
        if not this.FillMultipleImportTempRec(TempBlobList, FileNames, SourceTable, SourceSystemId, TempBETFNFashionDocument) then
            exit;

        RecRef.Open(SourceTable);
        RecRef.GetBySystemId(SourceSystemId);

        // skip page if attachment types already set (e.g. default type from setups)
        TempBETFNFashionDocument.SetRange("Attachment Type", '');
        if TempBETFNFashionDocument.IsEmpty() then begin
            this.CreateFashionDocumentsFromTempRec(TempBETFNFashionDocument, RecRef);
            exit;
        end;
        TempBETFNFashionDocument.SetRange("Attachment Type");

        FashionDocMultipleUpload.SetTempRecord(TempBETFNFashionDocument);
        FashionDocMultipleUpload.Caption(StrSubstNo(CaptionLbl, TempBETFNFashionDocument.FieldCaption("Attachment Type"),
                                                             RecRef.Caption(),
                                                             Format(RecRef.KeyIndex(1).FieldIndex(1).Caption),
                                                             Format(RecRef.KeyIndex(1).FieldIndex(1).Value())));
        Commit();
        FashionDocMultipleUpload.RunModal();
        FashionDocMultipleUpload.GetTempRecord(TempBETFNFashionDocument);
        if FashionDocMultipleUpload.GetConfirmed() then
            this.CreateFashionDocumentsFromTempRec(TempBETFNFashionDocument, RecRef)
        else
            // Clean up temp media sets
            if TempBETFNFashionDocument.FindSet() then
                repeat
                    BETFNTenantMediaMgt.DeleteTenantMediaSet(TempBETFNFashionDocument.Media.MediaId());
                until TempBETFNFashionDocument.Next() = 0;
    end;

    internal procedure GetStorageTypeFilter(var StorageTypeFilter: Text[100]; StorageType: Enum "BET FN FN Doc Stg Provider Ex"; Exclude: Boolean)
    var
        Operator: Text[10];
    begin
        if Exclude then
            Operator := (StorageTypeFilter = '') ? '<>' : '&<>'
        else
            Operator := (StorageTypeFilter = '') ? '' : '|';

        StorageTypeFilter += Operator + Format(StorageType);
    end;

    local procedure FillMultipleImportTempRec(TempBlobList: Codeunit "Temp Blob List"; FileNames: List of [Text]; SourceTable: Integer; SourceSystemId: Guid; var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary): Boolean
    var
        FashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        FashionSetup: Record "BET FN Fashion Setup";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        HelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        CurrentFileBlob: Codeunit "Temp Blob";
        TempBlob: Codeunit "Temp Blob";
        IsHandled: Boolean;
        TempStream: InStream;
        EntryNo: Integer;
        DialogLbl: Label 'Importing %1 files.', Comment = '%1 = No. of files';
    begin
        OnBeforeFillMultipleImportTempRec2(TempBlobList, FileNames, SourceTable, SourceSystemId, TempBETFNFashionDocument, IsHandled);
        if IsHandled then
            exit(TempBETFNFashionDocument.Count() > 0);

        Clear(TempBETFNFashionDocument);
        HelpersSetup.GetFashionSetup(FashionSetup);

        if GuiAllowed then
            BETFNDialogMgt.OpenDialog(TempBlobList.Count(), StrSubstNo(DialogLbl, TempBlobList.Count()));

        for EntryNo := 1 to TempBlobList.Count() do begin
            TempBlobList.Get(EntryNo, CurrentFileBlob);
            CurrentFileBlob.CreateInStream(TempStream);
            TempBETFNFashionDocument.Init();
            TempBETFNFashionDocument."Entry No." += EntryNo;
            TempBETFNFashionDocument."Source Table" := SourceTable;
            TempBETFNFashionDocument."Source SystemId" := SourceSystemId;
            TempBETFNFashionDocument."File Name" := CopyStr(FileNames.Get(EntryNo), 1, MaxStrLen(TempBETFNFashionDocument."File Name"));
            TempBETFNFashionDocument.Description := CopyStr(FileNames.Get(EntryNo), 1, MaxStrLen(TempBETFNFashionDocument."File Name"));
            TempBETFNFashionDocument.SystemId := TempBETFNFashionDocument.Media.ImportStream(TempStream, FileNames.Get(EntryNo));
            GetPictureFromFDocInBlob(TempBETFNFashionDocument, TempBlob);
            ConvertFileToStream(TempBlob, TempBETFNFashionDocument, TempStream, FileNames.Get(EntryNo));
            BETFNTenantMediaMgt.DeleteTenantMediaSet(TempBETFNFashionDocument.Media.MediaId());
            TempBETFNFashionDocument.Media.ImportStream(TempStream, FileNames.Get(EntryNo));

            FashionDocTypAssgd.SetRange("Source Table", SourceTable);
            if FashionDocTypAssgd.Count() = 1 then begin
                FashionDocTypAssgd.FindFirst();
                TempBETFNFashionDocument.Validate("Attachment Type", FashionDocTypAssgd."Attachment Type");
            end;

            if TempBETFNFashionDocument."Attachment Type" = '' then
                case TempBETFNFashionDocument."Source Table" of
                    Database::"Purchase Line":
                        if FashionSetup."Img Attachment Type (Purchase)" <> '' then
                            TempBETFNFashionDocument.Validate("Attachment Type", FashionSetup."Img Attachment Type (Purchase)");
                    Database::"Sales Line":
                        if FashionSetup."Img Attachment Type (Sales)" <> '' then
                            TempBETFNFashionDocument.Validate("Attachment Type", FashionSetup."Img Attachment Type (Sales)");
                end;

            TempBETFNFashionDocument.Insert(false);
            if GuiAllowed then
                BETFNDialogMgt.UpdateDialog(0);
        end;

        if GuiAllowed then
            BETFNDialogMgt.CloseDialog();

        exit(TempBETFNFashionDocument.Count() > 0);
    end;

    local procedure ExtractFilesFromFileUpload(files: List of [FileUpload]; var TempBlobList: Codeunit "Temp Blob List"; var FileNames: List of [Text])
    var
        TempBlob: Codeunit "Temp Blob";
        File: FileUpload;
        FileInStream: InStream;
        BlobOutStream: OutStream;
    begin
        foreach File in files do begin
            Clear(TempBlob);
            File.CreateInStream(FileInStream);
            TempBlob.CreateOutStream(BlobOutStream);
            CopyStream(BlobOutStream, FileInStream);
            TempBlobList.Add(TempBlob);
            FileNames.Add(File.FileName);
        end;
    end;

    internal procedure CreateFashionDocumentsFromTempRec(var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary; var RecRef: RecordRef)
    var
        TenantMediaSet: Record "Tenant Media Set";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        TempBlob: Codeunit "Temp Blob";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmLbl: Label 'Some uploaded files have no %1 assigned. These files will be ignored. Continue?', Comment = '%1 = Attachment Type';
        TempInStream: InStream;
        TempOutStream: OutStream;
        IsHandled: Boolean;
        DialogLbl: Label 'Creating %1 documents.', Comment = '%1 = No. of fashion documents to create';
    begin
        OnBeforeCreateFashionDocumentsFromTempRec(TempBETFNFashionDocument, RecRef, IsHandled);

        if IsHandled then
            exit;

        TempBETFNFashionDocument.SetRange("Attachment Type", '');
        if not TempBETFNFashionDocument.IsEmpty() and GuiAllowed then
            if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmLbl, TempBETFNFashionDocument.FieldCaption("Attachment Type")), true) then
                exit;

        TempBETFNFashionDocument.SetRange("Attachment Type");
        if TempBETFNFashionDocument.FindSet() then begin
            if GuiAllowed then
                DialogMgt.OpenDialog(TempBETFNFashionDocument.Count(), StrSubstNo(DialogLbl, TempBETFNFashionDocument.Count()));
            repeat
                if TempBETFNFashionDocument."Attachment Type" = '' then begin
                    BETFNTenantMediaMgt.DeleteTenantMediaSet(TempBETFNFashionDocument.Media.MediaId());
                    continue;
                end;

                TenantMediaSet.Reset();
                TenantMediaSet.SetRange(ID, TempBETFNFashionDocument.SystemId);
                TenantMediaSet.FindFirst();
                TempBlob.CreateOutStream(TempOutStream);
                TenantMediaSet."Media ID".ExportStream(TempOutStream);
                TempBlob.CreateInStream(TempInStream);

                BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecRef);
                BETFNFashionDocument.Validate("Attachment Type", TempBETFNFashionDocument."Attachment Type");
                ConvertFileToStream(TempBlob, BETFNFashionDocument, TempInStream, TempBETFNFashionDocument."File Name");
                BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, TempInStream, TempBETFNFashionDocument."File Name");
                BETFNFashionDocumentMgt.CreateThumbnailEx(BETFNFashionDocument);

                OnAfterCreateFashionDocumentFromTempRec(BETFNFashionDocument, TempBETFNFashionDocument);
                if GuiAllowed then
                    DialogMgt.UpdateDialog(0);
            until TempBETFNFashionDocument.Next() = 0;
            if GuiAllowed then
                DialogMgt.CloseDialog();
        end;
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
    begin
        if (BETFNFashionDocument."Source Table" in [Database::Item, Database::"BET FN Colours Assigned"]) then
            case BETFNFashionDocument."Source Table" of
                Database::Item:
                    if Item.GetBySystemId(BETFNFashionDocument."Source SystemId") then
                        if not IsNullGuid(Item.Picture.MediaId()) then begin
                            // DeleteTenantMediaSet(Item.Picture.MediaId()); do not delete media set - image is still used in fashion document
                            Clear(Item.Picture);
                            Item.Modify();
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
        BETFNFashionDocument.TestField("Source Table", Database::"BET FN Colours Assigned");
        BETFNColoursAssigned.ReadIsolation := BETFNColoursAssigned.ReadIsolation::UpdLock;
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
    [Obsolete('Procedure is not used anymore', '25.5')]
    procedure UpdateMediaOnColoursAssignedFromItem(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        Item: Record Item;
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
        if BETFNFashionDocument."Default Picture" and (BETFNFashionDocument.Media.Count() > 0) then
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
    begin
        // skip historical entries with old primary key
        if IsNullGuid(BETFNFashionDocument."Source SystemId") then
            exit;

        Item.GetBySystemId(BETFNFashionDocument."Source SystemId");

        // if not IsNullGuid(Item.Picture.MediaId()) then
        //     DeleteTenantMediaSet(Item.Picture.MediaId());     

        Clear(Item.Picture);
        if BETFNFashionDocument."Default Picture" and (BETFNFashionDocument.Media.Count() = 1) then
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
        BETFNFashionDocument.SetRange("Default Picture", true);
        if BETFNFashionDocument.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNFashionDocument.Count(), CopyStr(BETFNFashionDocument.TableCaption(), 1, 100));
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
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", BETFNFashionDocSrcTabs."Source Table No.");
        BETFNFashionDocument.SetRange("Default Picture", true);
        if BETFNFashionDocument.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNFashionDocument.Count(), CopyStr(BETFNFashionDocument.TableCaption(), 1, 100));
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
    local procedure OnBeforeCopyDocumentsEx(SourceTableNo: Integer; SourceSystemId: Guid; DestinationTableNo: Integer; DestinationSystemId: Guid; DeleteSourceDocuments: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPictureFromFDocInBlob(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit System.Utilities."Temp Blob"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateFashionDocumentFromTempRec(var BETFNFashionDocument: Record "BET FN Fashion Document"; TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateFashionDocumentsFromTempRec(var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary; var RecRef: RecordRef; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#39798 Pending removal - Reason Replaced by OnBeforeFillMultipleImportTempRec2, because of deviating parameters.', '27.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillMultipleImportTempRec(Files: List of [FileUpload]; SourceTable: Integer; SourceSystemId: Guid; var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillMultipleImportTempRec2(var TempBlobList: Codeunit "Temp Blob List"; var FileNames: List of [Text]; SourceTable: Integer; SourceSystemId: Guid; var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary; var IsHandled: Boolean)
    begin
    end;
    #endregion
}