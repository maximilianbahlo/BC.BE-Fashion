/// <summary>
/// This codeunit provides functionality for handling Brands.
/// 
/// Modules: [brand]
/// </summary>
codeunit 5079276 "BET FN Brand Management"
{
    Access = Public;
    Permissions = tabledata "Tenant Media" = r,
                  tabledata "BET FN Brand" = rim;

    /// <summary>
    /// DownloadBrandPictures.
    /// </summary>
    /// <param name="BETFNBrand">Record "BET FN Brand".</param>
    procedure DownloadBrandPictures(BETFNBrand: Record "BET FN Brand")
    var
        TenantMedia: Record "Tenant Media";
        DataCompression: Codeunit "Data Compression";
        TempBlob: Codeunit "Temp Blob";
        PicInStream, ZipInStream : InStream;
        Index, PicCount : Integer;
        ZipOutStream: OutStream;
        ZipFileName: Text;
    begin
        ZipFileName := BETFNBrand."Code" + '_Picture.zip';
        DataCompression.CreateZipArchive();
        if BETFNBrand.Picture2.Count() > 0 then
            for Index := 1 to BETFNBrand.Picture2.Count() do begin
                PicCount := PicCount + 1;
                if TenantMedia.Get(BETFNBrand.Picture2.Item(Index)) then begin
                    TenantMedia.CalcFields(Content);
                    if TenantMedia.Content.HasValue() then begin
                        TenantMedia.Content.CreateInStream(PicInStream);
                        DataCompression.AddEntry(PicInStream, BETFNBrand."Code" + Format(PicCount) + '.png');
                    end;
                end;
            end;

        TempBlob.CreateOutStream(ZipOutStream);
        DataCompression.SaveZipArchive(ZipOutStream);
        DataCompression.CloseZipArchive();
        TempBlob.CreateInStream(ZipInStream);
        DownloadFromStream(ZipInStream, 'Download zip file', '', '', ZipFileName);
    end;

    /// <summary>
    /// Uploads an image to the brand table.
    /// </summary>
    /// <param name="BETFNBrand">Record "BET FN Brand".</param>
    procedure UploadBrandPicture(BETFNBrand: Record "BET FN Brand")
    var
        FileInStream: InStream;
        SelectPictureTxt: Label 'Select a file to upload';
        ClientFileName: Text;
    begin
        if not UploadIntoStream(SelectPictureTxt, '', '', ClientFileName, FileInStream) then
            exit; // user cancelled upload
        Clear(BETFNBrand.Picture2);
        BETFNBrand.Picture2.ImportStream(FileInStream, ClientFileName);
        BETFNBrand.Modify(true);
    end;
}