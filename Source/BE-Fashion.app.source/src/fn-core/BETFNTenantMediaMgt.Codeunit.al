/// <summary>
/// This codeunit provides functionality for handling Tenant Media.
/// 
/// Modules: [fn-core]
/// </summary>
codeunit 5079241 "BET FN Tenant Media Mgt"
{
    /// <summary>
    /// Delete Tenant Media
    /// </summary>
    /// <param name="MediaId">Tenant Media-ID that will be deleted.</param>
    procedure DeleteTenantMedia(MediaId: Guid)
    var
        TenantMedia: Record "Tenant Media";
        TenantMediaThumbnails: Record "Tenant Media Thumbnails";
    begin
        TenantMediaThumbnails.Reset();
        TenantMediaThumbnails.SetCurrentKey("Media ID");
        TenantMediaThumbnails.SetRange("Media ID", MediaId);
        if not TenantMediaThumbnails.IsEmpty() then
            TenantMediaThumbnails.DeleteAll();

        if TenantMedia.Get(MediaId) then
            TenantMedia.Delete();
    end;

    /// <summary>
    /// Delete all Tenant Media for a MediaSet.
    /// </summary>
    /// <param name="MediaSetId">MediaSet-ID that will be deleted.</param>
    procedure DeleteTenantMediaSet(MediaSetId: Guid)
    var
        TenantMediaSet: Record "Tenant Media Set";
    begin
        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, MediaSetId);
        if TenantMediaSet.FindSet(true, false) then
            repeat
                DeleteTenantMedia(TenantMediaSet."Media ID".MediaId());
                TenantMediaSet.Delete();
            until TenantMediaSet.Next() = 0;
    end;

    /// <summary>
    /// Use thumbnail as tenant media. Thumbnail image is good enough for preview in lists. All other images should never be stored embedded.
    /// </summary>
    /// <param name="MediaSetId">Tenant MediaSet-ID that will be shrinked.</param>
    procedure ShrinkTenantMediaSet(MediaSetId: Guid)
    var
        TenantMediaSet: Record "Tenant Media Set";
        TenantMedia: Record "Tenant Media";
        TenantMediaThumbnails: Record "Tenant Media Thumbnails";
    begin
        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, MediaSetId);
        if TenantMediaSet.FindSet() then
            repeat
                if TenantMedia.Get(TenantMediaSet."Media ID".MediaId()) then begin
                    TenantMediaThumbnails.Reset();
                    TenantMediaThumbnails.SetCurrentKey("Media ID", Height);
                    TenantMediaThumbnails.SetRange("Media ID", TenantMedia.ID);
                    if TenantMediaThumbnails.FindFirst() then begin
                        TenantMediaThumbnails.CalcFields(Content);
                        TenantMedia.Content := TenantMediaThumbnails.Content;
                        TenantMedia.Modify();
                    end else begin
                        Clear(TenantMedia.Content);
                        TenantMedia.Modify();
                    end;
                end;
            until TenantMediaSet.Next() = 0;
    end;

    /// <summary>
    /// Checks if the MediaSet contains a picture.
    /// </summary>
    /// <param name="MediaSetId">The MediaSetId that should be checked.</param>
    /// <returns>True if MediaSet contains a picture.</returns>
    procedure IsPicture(MediaSetId: Guid): Boolean
    var
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
        MimeType: Text[100];
    begin
        if IsNullGuid(MediaSetId) then
            exit(false);

        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, MediaSetId);
        if TenantMediaSet.FindSet(true, false) then
            repeat
                TenantMedia.Get(TenantMediaSet."Media ID".MediaId());
                MimeType := TenantMedia."Mime Type";
                if not MimeTypeIsImage(MimeType) then
                    exit(false);
            until TenantMediaSet.Next() = 0;
        exit(true);
    end;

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
