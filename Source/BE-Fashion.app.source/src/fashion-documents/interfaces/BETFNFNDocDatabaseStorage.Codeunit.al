/// <summary>
/// Provides the default implementation for fashion document storage (Database).
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079269 "BET FN FN Doc Database Storage" implements "BET FN Fashion Doc Storage"
{
    trigger OnRun()
    begin

    end;

    procedure DownloadFile(BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean;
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
        exit(true);
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document"; FilePath: Text[250]): Boolean;
    var
        FileInStream: InStream;
        ClientFileName: Text;
        SelectPictureTxt: Label 'Select a file to upload';
    begin
        BETFNFashionDocument.TestField("Read Only", false);

        Clear(BETFNFashionDocument.Media);
        if not UploadIntoStream(SelectPictureTxt, '', '', ClientFileName, FileInStream) then
            exit(false);

        BETFNFashionDocument."File Name" := ClientFileName;
        BETFNFashionDocument."Original File Name" := ClientFileName;
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := BETFNFashionDocument."File Name";
        BETFNFashionDocument."Storage Pointer" := '';
        BETFNFashionDocument.Media.ImportStream(FileInStream, ClientFileName);
        BETFNFashionDocument.Modify(true);
        exit(true);
    end;
}