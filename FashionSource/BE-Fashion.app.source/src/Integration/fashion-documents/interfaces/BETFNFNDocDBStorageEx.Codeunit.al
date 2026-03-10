/// <summary>
/// Provides the default implementation for fashion document storage (Database).
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079309 "BET FN FN Doc DB Storage Ex" implements "BET FN Fashion Doc Storage Ex"
{
    Access = Public;
    Permissions = tabledata "Tenant Media" = r,
                    tabledata "BET FN Fashion Document" = rm;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        TenantMedia: Record "Tenant Media";
        InStream: InStream;
        FileEmbeddedErr: Label 'File is embedded and cannot be downloaded from remote';
        OutStream: OutStream;
    begin
        if BETFNFashionDocument.Media.Count() <= 0 then
            Error(FileEmbeddedErr);

        if not TenantMedia.Get(BETFNFashionDocument.Media.Item(1)) then
            Error(FileEmbeddedErr);

        TenantMedia.CalcFields(Content);

        if not TenantMedia.Content.HasValue() then
            Error(FileEmbeddedErr);

        TenantMedia.Content.CreateInStream(InStream);

        TempBlob.CreateOutStream(OutStream);

        CopyStream(OutStream, InStream);
    end;

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        TenantMedia: Record "Tenant Media";
        DataCompression: Codeunit "Data Compression";
        TempBlob: Codeunit "Temp Blob";
        PictureInStream, ZipInStream : InStream;
        PictureCount: Integer;
        DialogTitleTxt: Label 'Download zip file';
        ZipOutStream: OutStream;
        ZipFileName: Text;
    begin
        ZipFileName := BETFNFashionDocument."File Name" + '.zip';
        DataCompression.CreateZipArchive();

        if BETFNFashionDocument.Media.Count() > 0 then begin
            PictureCount := PictureCount + 1;
            if TenantMedia.Get(BETFNFashionDocument.Media.Item(1)) then begin
                TenantMedia.CalcFields(Content);
                if TenantMedia.Content.HasValue() then begin
                    TenantMedia.Content.CreateInStream(PictureInStream);
                    DataCompression.AddEntry(PictureInStream, BETFNFashionDocument."File Name");
                end;
            end;
        end;

        TempBlob.CreateOutStream(ZipOutStream);
        DataCompression.SaveZipArchive(ZipOutStream);
        DataCompression.CloseZipArchive();
        TempBlob.CreateInStream(ZipInStream);
        DownloadFromStream(ZipInStream, DialogTitleTxt, '', '', ZipFileName);
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        FileInStream: InStream;
        SelectPictureTxt: Label 'Select a file to upload';
        ClientFileName: Text;
    begin
        BETFNFashionDocument.TestField("Read Only", false);
        BETFNFashionDocument.TestField("Attachment Type");

        Clear(BETFNFashionDocument.Media);
        if not UploadIntoStream(SelectPictureTxt, '', '', ClientFileName, FileInStream) then
            exit; // user cancelled upload

        UpdateFields(BETFNFashionDocument, ClientFileName);

        BETFNFashionDocument.Media.ImportStream(FileInStream, ClientFileName);
        BETFNFashionDocument.Modify(true);
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        FileInStream: InStream;
        FileOutStream: OutStream;
    begin
        Clear(BETFNFashionDocument.Media);
        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);
        TempBlob.CreateInStream(FileInStream);

        BETFNFashionDocumentMgt.ConvertFileToStream(TempBlob, BETFNFashionDocument, FileInStream, FileName);
        UploadFromStream(BETFNFashionDocument, FileInStream, FileName);
    end;

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
    begin
        Clear(BETFNFashionDocument.Media);
        UpdateFields(BETFNFashionDocument, FileName);

        BETFNFashionDocument.Media.ImportStream(DataInStream, BETFNFashionDocument.Description);
        BETFNFashionDocument.Modify(true);
    end;

    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
    begin

    end;

    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
    begin
    end;

    local procedure UpdateFields(var BETFNFashionDocument: Record "BET FN Fashion Document"; FileName: Text)
    var
        FileManagement: Codeunit "File Management";
    begin
        BETFNFashionDocument."File Name" := CopyStr(FileName, 1, MaxStrLen(BETFNFashionDocument."File Name"));
        BETFNFashionDocument."Original File Name" := CopyStr(FileName, 1, MaxStrLen(BETFNFashionDocument."Original File Name"));
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(BETFNFashionDocument.Description));
        BETFNFashionDocument."Storage Pointer" := '';
    end;
}