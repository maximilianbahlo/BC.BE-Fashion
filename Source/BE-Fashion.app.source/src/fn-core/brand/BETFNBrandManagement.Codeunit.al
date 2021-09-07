/// <summary>
/// This codeunit provides functionality for handling Brands.
/// 
/// Modules: [brand]
/// </summary>
codeunit 5079274 "BET FN Brand Management"
{
    trigger OnRun()
    begin

    end;

    procedure DownloadBrandPictures(BETFNBrand: Record "BET FN Brand")
    var
        TenantMedia: Record "Tenant Media";
        DataCompression: Codeunit "Data Compression";
        TempBlob: Codeunit "Temp Blob";
        PicInStream, ZipInStream : InStream;
        ZipOutStream: OutStream;
        ZipFileName: Text;
        Index, PicCount : Integer;
    begin
        ZipFileName := BETFNBrand."Code" + '_Picture.zip';
        DataCompression.CreateZipArchive();
        if BETFNBrand.Picture2.Count() > 0 then begin
            for Index := 1 to BETFNBrand.Picture2.Count() do begin
                PicCount := PicCount + 1;
                if TenantMedia.Get(BETFNBrand.Picture2.Item(Index)) then begin
                    TenantMedia.CalcFields(Content);
                    if TenantMedia.Content.HasValue() then begin
                        TenantMedia.Content.CreateInStream(PicInstream);
                        DataCompression.AddEntry(PicInStream, BETFNBrand."Code" + Format(PicCount) + '.png');
                    end;
                end;
            end;
        end;

        TempBlob.CreateOutStream(ZipOutStream);
        DataCompression.SaveZipArchive(ZipOutStream);
        DataCompression.CloseZipArchive();
        TempBlob.CreateInStream(ZipInStream);
        DownloadFromStream(ZipInStream, 'Download zip file', '', '', ZipFileName);
    end;

#if ONPREM
    /// <summary>
    /// Uploads an image to the brand table.
    /// </summary>
    procedure UploadBrandPicture(BETFNBrand: Record "BET FN Brand")
    var
        FileManagement: Codeunit "File Management";
        FileName: Text;
        ClientFileName: Text;
        SelectPictureTxt: Label 'Select a file to upload';
    begin
        ClientFileName := '';
        FileName := FileManagement.UploadFile(SelectPictureTxt, ClientFileName);
        if FileName = '' then
            exit;

        BETFNBrand.LockTable();
        Clear(BETFNBrand.Picture2);
        BETFNBrand.Picture2.ImportFile(FileName, ClientFileName);
        BETFNBrand.Modify(true);

        if FileManagement.DeleteServerFile(FileName) then;
    end;
#endif
}