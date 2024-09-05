/// <summary>
/// Provides the default implementation for fashion document storage (Database).
/// 
/// Modules: [edi]
/// </summary>
#pragma warning disable AL0432
codeunit 5079269 "BET FN FN Doc Database Storage" implements "BET FN Fashion Doc Storage"
#pragma warning restore AL0432
{
    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by codeunit "BET FN FN Doc DB Storage Ex"';
    ObsoleteTag = '20.4';

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        FileEmbeddedErr: Label 'File is embedded and cannot be downloaded from remote';
    begin
        Message(FileEmbeddedErr);
    end;

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        TenantMedia: Record "Tenant Media";
        DataCompression: Codeunit "Data Compression";
        TempBlob: Codeunit "Temp Blob";
        PicInStream, ZipInStream : InStream;
        PicCount: Integer;
        DialogTitleTxt: Label 'Download zip file';
        ZipOutStream: OutStream;
        ZipFileName: Text;
    begin
        ZipFileName := BETFNFashionDocument."File Name" + '.zip';
        DataCompression.CreateZipArchive();

        if BETFNFashionDocument.Media.Count() > 0 then begin
            PicCount := PicCount + 1;
            if TenantMedia.Get(BETFNFashionDocument.Media.Item(1)) then begin
                TenantMedia.CalcFields(Content);
                if TenantMedia.Content.HasValue() then begin
                    TenantMedia.Content.CreateInStream(PicInStream);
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
        FileInStream: InStream;
        FileOutStream: OutStream;
    begin
        Clear(BETFNFashionDocument.Media);
        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);
        TempBlob.CreateInStream(FileInStream);

        UpdateFields(BETFNFashionDocument, FileName);

        BETFNFashionDocument.Media.ImportStream(FileInStream, BETFNFashionDocument.Description);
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
        BETFNFashionDocument."File Name" := CopyStr(FileName, 1, 150);
        BETFNFashionDocument."Original File Name" := CopyStr(FileName, 1, 150);
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(BETFNFashionDocument.Description));
        BETFNFashionDocument."Storage Pointer" := '';
    end;
}