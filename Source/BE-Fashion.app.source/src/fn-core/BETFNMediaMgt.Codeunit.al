/// <summary>
/// Codeunit enthält Funktionen zum Umgang mit Media u. MediaSet-Inhalten.
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5079241 "BET FN Media Mgt"
{

    #region brand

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

    #endregion brand

    #region misc

    /// <summary>
    /// Check if MimeType is an image (bmp, jpeg, gif, png).
    /// </summary>
    /// <param name="MimeType">The MimeType that will be checked.</param>
    /// <returns></returns>
    procedure MimeTypeIsImage(MimeType: Text[100]): Boolean
    begin
        // Check if mime type is an image mime type
        if (MimeType = 'image/bmp')
        or (MimeType = 'image/jpeg')
        or (MimeType = 'image/gif')
        or (MimeType = 'image/png') then
            exit(true);

        exit(false);
    end;

    #endregion misc

}
