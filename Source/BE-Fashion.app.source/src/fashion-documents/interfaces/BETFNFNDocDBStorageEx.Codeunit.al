/// <summary>
/// Provides the default implementation for fashion document storage (Database).
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079309 "BET FN FN Doc DB Storage Ex" implements "BET FN Fashion Doc Storage Ex"
{
    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        TenantMedia: Record "Tenant Media";
        InStream: InStream;
        OutStream: OutStream;
        FileEmbeddedErr: Label 'File is embedded and cannot be downloaded from remote';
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
        PicInStream, ZipInStream : InStream;
        ZipOutStream: OutStream;
        ZipFileName: Text;
        PicCount: Integer;
        DialogTitleTxt: Label 'Download zip file';
    begin
        ZipFileName := BETFNFashionDocument."File Name" + '.zip';
        DataCompression.CreateZipArchive();

        if BETFNFashionDocument.Media.Count() > 0 then begin
            PicCount := PicCount + 1;
            if TenantMedia.Get(BETFNFashionDocument.Media.Item(1)) then begin
                TenantMedia.CalcFields(Content);
                if TenantMedia.Content.HasValue() then begin
                    TenantMedia.Content.CreateInStream(PicInstream);
                    DataCompression.AddEntry(PicInStream, BETFNFashionDocument."File Name");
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
        FileManagement: Codeunit "File Management";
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
        TempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
        FileManagement: Codeunit "File Management";
        FileOutStream: OutStream;
        FileInStream: InStream;
    begin
        Clear(BETFNFashionDocument.Media);
        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);
        TempBlob.CreateInStream(FileInStream);

        UploadFromStream(BETFNFashionDocument, FileInStream, FileName);
    end;

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
    var
        FileManagement: Codeunit "File Management";
        FileOutStream: OutStream;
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
        BETFNFashionDocument."File Name" := FileName;
        BETFNFashionDocument."Original File Name" := FileName;
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(BETFNFashionDocument.Description));
        BETFNFashionDocument."Storage Pointer" := '';
    end;
}