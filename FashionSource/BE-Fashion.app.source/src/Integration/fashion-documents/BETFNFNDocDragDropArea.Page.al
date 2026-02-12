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
            usercontrol(BETADDDragDrop; "BET ADD Drag Drop")
            {

                trigger OnInitializeTransfer(FileName: Text)
                begin
                    BETFNDragDropManagement.InitializeTransfer(FileName);
                    CurrPage.BETADDDragDrop.Transfer(FileName);
                end;

                trigger OnTransfer(Data: Text)
                begin
                    BETFNDragDropManagement.Transfer(Data);
                    CurrPage.BETADDDragDrop.Transfer(BETFNDragDropManagement.GetCurrentFileName());
                end;

                trigger OnFinalizeTransfer()
                begin
                    BETFNDragDropManagement.FinalizeTransfer(Enum::"BET FN DragDrop Area"::"Fashion Documents", RecordRef);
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
        BETFNDragDropManagement: Codeunit "BET FN DragDrop Management";
        RecordRef: RecordRef;

    procedure SetRecRef(RecordRef2: RecordRef)
    begin
        RecordRef := RecordRef2;
    end;
}