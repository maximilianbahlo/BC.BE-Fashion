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
                    toUploadTxt: Text;
                begin
                    ClearGlobals();
                    toUploadTxt := DragDropManagement.PrepareSelectedFilesForMultiUpload(JsonMeta, NoOfFilesSelected);
                    CurrPage.BETADDDragDrop.SetUploadDelayMs(100); // delay between chunks to make sure AL processing can keep up
                    CurrPage.BETADDDragDrop.BeginUploadIds(toUploadTxt);
                end;

                trigger OnInit(FileId: Text; Name: Text; Size: BigInteger; Mime: Text)
                begin
                    Base64ById := DragDropManagement.InitMultiUploadFile(FileId);
                    FileNameGlobal := Name;
                end;

                trigger OnChunk(FileId: Text; ChunkBase64: Text)
                begin
                    DragDropManagement.ProcessMultiUploadChunk(FileId, ChunkBase64, Base64ById);
                end;

                trigger OnEnd(FileId: Text)
                var
                    TempBlob: Codeunit "Temp Blob";
                begin
                    DragDropManagement.FinalizeMultiUploadFile(FileId, Base64ById, TempBlob);
                    AddToFilesUploaded(TempBlob, FileNameGlobal);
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
        TempBlobList: Codeunit "Temp Blob List";
        RecordRef: RecordRef;
        Base64ById: Dictionary of [Text, TextBuilder];
        FileNames: List of [Text];
        NoOfFilesSelected: Integer;
        FileNameGlobal: Text;

    procedure SetRecRef(RecordRef2: RecordRef)
    begin
        RecordRef := RecordRef2;
    end;

    local procedure ClearGlobals()
    begin
        Clear(TempBlobList);
        Clear(FileNames);
        Clear(NoOfFilesSelected);
        Clear(FileNameGlobal);
    end;

    local procedure AddToFilesUploaded(TempBlob: Codeunit "Temp Blob"; FileName: Text)
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        TempBlobList.Add(TempBlob);
        FileNames.Add(FileName);
        if TempBlobList.Count() = NoOfFilesSelected then
            BETFNFashionDocumentMgt.UploadMultipleFiles(TempBlobList, FileNames, RecordRef);
    end;
}