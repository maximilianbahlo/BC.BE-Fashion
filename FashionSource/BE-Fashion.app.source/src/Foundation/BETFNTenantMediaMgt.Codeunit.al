/// <summary>
/// This codeunit provides functionality for handling Tenant Media.
/// 
/// Modules: [fn-core]
/// </summary>
codeunit 5079241 "BET FN Tenant Media Mgt"
{
    Access = Public;

    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r,
                              tabledata "Tenant Media" = rmd,
                              tabledata "Tenant Media Set" = rmd,
                              tabledata "Tenant Media Thumbnails" = rmd;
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
        if TenantMediaSet.FindSet(true) then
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
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
        TenantMediaThumbnails: Record "Tenant Media Thumbnails";
        TenantMediaThumbnails2: Record "Tenant Media Thumbnails";
        MaxWidth: Integer;
        MaxHeight: Integer;
    begin
        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, MediaSetId);
        if TenantMediaSet.FindSet(false) then
            repeat
                if TenantMedia.Get(TenantMediaSet."Media ID".MediaId()) then begin
                    TenantMediaThumbnails.Reset();
                    if TenantMedia.Width >= TenantMedia.Height then //sort by bigger dimension
                        TenantMediaThumbnails.SetCurrentKey("Media ID", Width)
                    else
                        TenantMediaThumbnails.SetCurrentKey("Media ID", Height);
                    TenantMediaThumbnails.SetRange("Media ID", TenantMedia.ID);
                    if TenantMediaThumbnails.FindSet(false) then begin
                        //find the thumbnail with the biggest dimensions
                        MaxWidth := TenantMediaThumbnails.Width;
                        MaxHeight := TenantMediaThumbnails.Height;
                        TenantMediaThumbnails2 := TenantMediaThumbnails;
                        repeat
                            if ((TenantMediaThumbnails.Width > MaxWidth) and (TenantMediaThumbnails.Width > MaxHeight)) or
                               ((TenantMediaThumbnails.Height > MaxWidth) and (TenantMediaThumbnails.Height > MaxHeight)) then begin
                                TenantMediaThumbnails2 := TenantMediaThumbnails;
                                MaxWidth := TenantMediaThumbnails.Width;
                                MaxHeight := TenantMediaThumbnails.Height;
                            end;
                        until TenantMediaThumbnails.Next() = 0;
                        TenantMediaThumbnails2.CalcFields(Content);
                        TenantMedia.Content := TenantMediaThumbnails2.Content;
                        TenantMedia.Width := TenantMediaThumbnails2.Width;
                        TenantMedia.Height := TenantMediaThumbnails2.Height;
                        TenantMedia.Modify();
                        //end else begin /TODO Implement fallback logic if no thumbnail exists
                        //Clear(TenantMedia.Content);
                        //TenantMedia.Width := 0;
                        //TenantMedia.Height := 0;
                        //TenantMedia.Modify();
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
        if TenantMediaSet.FindSet(true) then
            repeat
                TenantMedia.Get(TenantMediaSet."Media ID".MediaId());
                TenantMedia.TestField("Mime Type");
                MimeType := TenantMedia."Mime Type";
                if not MimeTypeIsImage(MimeType) then
                    exit(false);
            until TenantMediaSet.Next() = 0;
        exit(true);
    end;

    /// <summary>
    /// Adjust the Resolution of a Media Thumnbnail, so that it won't be cut off in tile view. 
    /// </summary>
    /// <param name="FashionDocument">Fashion document whose thumbnail should be adjusted.</param>
    /// <param name="TempBlob">Temporary blob containing the thumbnail content.</param>
    procedure AdjustPictureResolution(FashionDocument: Record "BET FN Fashion Document"; TempBlob: Codeunit "Temp Blob")
    var
        TenantMediaSet: Record "Tenant Media Set";
        TenantMediaThumbnails: Record "Tenant Media Thumbnails";
        FileInStream: InStream;
        OutStream: OutStream;
    begin
        AdjustPictureSize(FashionDocument, TempBlob);
        TempBlob.CreateInStream(FileInStream);

        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, FashionDocument.Media.MediaId());
        if TenantMediaSet.FindSet() then
            repeat
                TenantMediaThumbnails.SetCurrentKey("Media ID", Height);
                TenantMediaThumbnails.SetRange("Media ID", TenantMediaSet."Media ID".MediaId());
                TenantMediaThumbnails.SetRange(Height, 240);
                TenantMediaThumbnails.SetRange(Width, 240);
                if TenantMediaThumbnails.FindFirst() then begin
                    Clear(TenantMediaThumbnails.Content);
                    TenantMediaThumbnails.Content.CreateOutStream(OutStream);
                    CopyStream(OutStream, FileInStream);
                    TenantMediaThumbnails.Modify();
                end;
            until TenantMediaSet.Next() = 0;
    end;

    procedure IsPDF(MediaSetId: Guid): Boolean
    var
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
        MimeType: Text[100];
    begin
        if IsNullGuid(MediaSetId) then
            exit(false);

        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, MediaSetId);
        if TenantMediaSet.FindSet(true) then
            repeat
                TenantMedia.Get(TenantMediaSet."Media ID".MediaId());
                TenantMedia.TestField("Mime Type");
                MimeType := TenantMedia."Mime Type";
                if not MimeTypeIsPDF(MimeType) then
                    exit(false);
            until TenantMediaSet.Next() = 0;
        exit(true);
    end;

    procedure IsMSWord(MediaSetId: Guid): Boolean
    var
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
        MimeType: Text[100];
    begin
        if IsNullGuid(MediaSetId) then
            exit(false);

        TenantMediaSet.Reset();
        TenantMediaSet.SetRange(ID, MediaSetId);
        if TenantMediaSet.FindSet(true) then
            repeat
                TenantMedia.Get(TenantMediaSet."Media ID".MediaId());
                TenantMedia.TestField("Mime Type");
                MimeType := TenantMedia."Mime Type";
                if not MimeTypeIsMSWord(MimeType) then
                    exit(false);
            until TenantMediaSet.Next() = 0;
        exit(true);
    end;

    #region misc

    /// <summary>
    /// Check if MimeType is an image (bmp, jpeg, gif, png).
    /// </summary>
    /// <param name="MimeType">The MimeType that will be checked.</param>
    /// <returns></returns>
    procedure MimeTypeIsImage(MimeType: Text[100]): Boolean
    begin
        // Check if mime type is an image mime type
        if (MimeType = 'image/bmp') or (MimeType = 'x-bmp') or (MimeType = 'x-ms-bmp')
        or (MimeType = 'image/jpeg')
        or (MimeType = 'image/gif')
        or (MimeType = 'image/png') then
            exit(true);

        exit(false);
    end;

    procedure MimeTypeIsPDF(MimeType: Text[100]): Boolean
    begin
        // Check if mime type is an pdf mime type
        if (MimeType = 'application/pdf') or
            (MimeType = 'application/x-pdf') or
            (MimeType = 'application/x-bzpdf') or
            (MimeType = 'application/x-gzpdf') or
            (MimeType = 'application/octet-stream') then
            exit(true);
        exit(false);
    end;

    procedure MimeTypeIsMSWord(MimeType: Text[100]): Boolean
    begin
        // Check if mime type is an pdf mime type
        if (MimeType = 'application/msword') or
            (MimeType = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document') or
            (MimeType = 'application/vnd.ms-word.document.macroEnabled.12') or
            (MimeType = 'application/vnd.ms-word.template.macroEnabled.12') or
            (MimeType = 'application/vnd.ms-word.subdocument') or
            (MimeType = 'application/vnd.ms-word.document') or
            (MimeType = 'application/vnd.ms-word.template') or
            (MimeType = 'application/vnd.ms-word.document.legacy') or
            (MimeType = 'application/vnd.ms-word.template.legacy') or
            (MimeType = 'application/vnd.ms-word.document.legacy.12') or
            (MimeType = 'application/vnd.ms-word.template.legacy.12') or
            (MimeType = 'application/octet-stream') then
            exit(true);
        exit(false);
    end;

    local procedure AdjustPictureSize(FashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        FashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        Image: Codeunit Image;
        PictureInStream: InStream;
        PictureOutStream: OutStream;
        MaxResolution: Integer;
    begin
        FashionDocTypAssgd.Get(FashionDocument."Source Table", FashionDocument."Attachment Type");
        if FashionDocTypAssgd."Default Resolution" = 0 then
            MaxResolution := 320
        else
            MaxResolution := FashionDocTypAssgd."Default Resolution";

        TempBlob.CreateInStream(PictureInStream);
        Image.FromStream(PictureInStream);
        case true of
            Image.GetHeight() > Image.GetWidth():
                Image.Resize(Round(Image.GetWidth() / (Image.GetHeight() / MaxResolution), 1), MaxResolution);
            Image.GetHeight() < Image.GetWidth():
                Image.Resize(MaxResolution, Round(Image.GetHeight() / (Image.GetWidth() / MaxResolution), 1));
            else
                Image.Resize(MaxResolution, MaxResolution);
        end;

        TempBlob.CreateOutStream(PictureOutStream);
        Image.Save(PictureOutStream);
        TempBlob.CreateInStream(PictureInStream);
    end;

    #endregion misc

}
