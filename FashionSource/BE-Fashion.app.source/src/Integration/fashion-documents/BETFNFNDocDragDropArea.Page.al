/// <summary>
/// This part defines a drag and drop area for importing fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079270 "BET FN FNDoc DragDrop Area"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'File Upload';
    Extensible = true;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDDragDrop; "BET ADD Multi Upload")
            {
                trigger FilesSelected(JsonMeta: Text)
                var
                    ToUploadTxt: Text;
                begin
                    Clear(UploadedTempBlobList);
                    Clear(UploadedFileNames);
                    Clear(CurrentUploadTempBlobList);
                    Clear(CurrentUploadFileName);
                    Clear(CurrentUploadFileId);

                    ToUploadTxt := DragDropManagement.PrepareSelectedFilesForMultiUpload(JsonMeta, NoOfFilesSelected);
                    if ToUploadTxt = '' then
                        exit;

                    CurrPage.BETADDDragDrop.SetChunkBytes(122880);
                    CurrPage.BETADDDragDrop.SetUploadDelayMs(25);
                    CurrPage.BETADDDragDrop.BeginUploadIds(ToUploadTxt);
                end;

                trigger OnInit(FileId: Text; Name: Text; Size: BigInteger; Mime: Text)
                begin
                    CurrentUploadFileId := FileId;
                    CurrentUploadFileName := Name;
                    Clear(CurrentUploadTempBlobList);
                end;

                trigger OnChunk(FileId: Text; ChunkBase64: Text)
                var
                    Base64Convert: Codeunit "Base64 Convert";
                    TempBlob: Codeunit "Temp Blob";
                    ChunkOutStream: OutStream;
                begin
                    if FileId <> CurrentUploadFileId then
                        exit;

                    if StrPos(ChunkBase64, 'data:') <> 0 then
                        ChunkBase64 := CopyStr(ChunkBase64, StrPos(ChunkBase64, ',') + 1);

                    TempBlob.CreateOutStream(ChunkOutStream);
                    Base64Convert.FromBase64(ChunkBase64, ChunkOutStream);
                    CurrentUploadTempBlobList.Add(TempBlob);
                end;

                trigger OnEnd(FileId: Text)
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    CombinedTempBlob: Codeunit "Temp Blob";
                    CurrentChunkBlob: Codeunit "Temp Blob";
                    CombinedOutStream: OutStream;
                    CurrentChunkInStream: InStream;
                    EntryNo: Integer;
                begin
                    if FileId <> CurrentUploadFileId then
                        exit;

                    CombinedTempBlob.CreateOutStream(CombinedOutStream);
                    for EntryNo := 1 to CurrentUploadTempBlobList.Count() do begin
                        CurrentUploadTempBlobList.Get(EntryNo, CurrentChunkBlob);
                        CurrentChunkBlob.CreateInStream(CurrentChunkInStream);
                        CopyStream(CombinedOutStream, CurrentChunkInStream);
                    end;

                    UploadedTempBlobList.Add(CombinedTempBlob);
                    UploadedFileNames.Add(CurrentUploadFileName);

                    if UploadedTempBlobList.Count() = NoOfFilesSelected then begin
                        BETFNFashionDocumentMgt.UploadMultipleFiles(UploadedTempBlobList, UploadedFileNames, RecordRef);
                        Clear(UploadedTempBlobList);
                        Clear(UploadedFileNames);
                        NoOfFilesSelected := 0;
                    end;

                    Clear(CurrentUploadTempBlobList);
                    Clear(CurrentUploadFileName);
                    Clear(CurrentUploadFileId);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            fileuploadaction(UploadMultipleFiles)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Upload files...';
                AllowMultipleFiles = true;
                ToolTip = 'Upload one or more files. After selecting the files you have to assign Attachment Types to each file.';
                Image = Import;

                trigger OnAction(files: List of [FileUpload])
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.UploadMultipleFiles(files, this.RecordRef);
                    CurrPage.Update();
                end;
            }
        }
    }

    var
        DragDropManagement: Codeunit "BET FN DragDrop Management";
        CurrentUploadTempBlobList: Codeunit "Temp Blob List";
        UploadedTempBlobList: Codeunit "Temp Blob List";
        RecordRef: RecordRef;
        CurrentUploadFileId: Text;
        CurrentUploadFileName: Text;
        UploadedFileNames: List of [Text];
        NoOfFilesSelected: Integer;

    procedure SetRecRef(RecordRef2: RecordRef)
    begin
        RecordRef := RecordRef2;
    end;
}