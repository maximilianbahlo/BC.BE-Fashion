page 5407647 "BET FN Colour Picture Part"
{
    Caption = 'Colour Picture';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN Colour";
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Document" = r,
                      tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
            field(Media; TempGlobalMedia.Media)
            {
                ShowCaption = false;
                ToolTip = 'Shows the media that is assigned to this record.';
            }
            field(NofPicturesText; NoOfPicturesTxt)
            {
                ShowCaption = false;
                ToolTip = 'Specifies the number of assigned external documents.';

                trigger OnDrillDown()
                begin
                    OpenFashionDocumentsForColour();
                end;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenFashionDocuments)
            {
                Caption = 'Show Colour Pictures';
                Image = Documents;
                ToolTip = 'Show all pictures for this item.';

                trigger OnAction()
                begin
                    OpenFashionDocumentsForColour();
                end;
            }
            action(PreviousPicture)
            {
                Image = PreviousRecord;
                Caption = 'Previous Picture';
                ToolTip = 'Show the previous picture.';
                ShortcutKey = 'Ctrl+Shift+Left';

                trigger OnAction()
                begin
                    ShowPreviousPicture();
                end;
            }
            action(NextPicture)
            {
                Image = NextRecord;
                Caption = 'Next Picture';
                ToolTip = 'Show the next picture.';
                ShortcutKey = 'Ctrl+Shift+Right';

                trigger OnAction()
                begin
                    ShowNextPicture();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        NoOfPicturesTxt := CopyStr(GetNoOfPicturesText(), 1, MaxStrLen(NoOfPicturesTxt));
    end;

    trigger OnAfterGetRecord()
    begin
        GetPicture();
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId()) and UserSetup."BET FN Hide Fashion Documents" then
            UserHideAttachment := true;

    end;

    var
        TempGlobalMedia: Record "BET FN Fashion Document" temporary;
        BETFNFashionDocumentDefault, BETFNFashionDocumentGlob : Record "BET FN Fashion Document";
        NoOfPicturesTxt: Text[50];
        FnDocCount, ShowFnDoc : Integer;
        ShowItemPic, ShowDefaultPic, HasDefaultPic, HasFnDocuments, UserHideAttachment : Boolean;
        PicType: Enum "BET FN Item Picture Part Type";

    ///<summary>
    /// Gets the number of assigned pictures for displaying which picture is shown.
    /// Returns text describing the current picture position and count.
    ///</summary>
    /// <returns>Text describing the current picture position and count.</returns>
    local procedure GetNoOfPicturesText(): Text
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'Pictures: %1', Comment = '%1: number of pictures';
        ItemPictureLbl: Label ' (Item Picture)', Comment = 'Item Picture';
        DefaultPictureLbl: Label ' (Default Picture)', Comment = 'Default Picture';
        NewText: Text;
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colour");
        BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        if BETFNFashionDocument.IsEmpty() then begin
            NewText := StrSubstNo(NoOfPicturesTextLbl, 0);
            FnDocCount := 0;
        end else begin
            FnDocCount := BETFNFashionDocument.Count();
            NewText := StrSubstNo(NoOfPicturesTextLbl, FnDocCount);
        end;

        if ShowFnDoc > FnDocCount then
            ShowFnDoc := 1;
        if FnDocCount = 0 then
            ShowFnDoc := 0;

        case true of
            ShowItemPic:
                NewText += ItemPictureLbl;
            ShowDefaultPic:
                NewText += DefaultPictureLbl;
            ShowFnDoc > 0:
                if FnDocCount > 1 then
                    NewText += ' (' + Format(ShowFnDoc) + '/' + Format(FnDocCount) + ')';
        end;

        exit(NewText);
    end;

    ///<summary>
    /// Gets the assigned pictures and shows them by putting them into the global media variable
    ///</summary>
    local procedure GetPicture()
    begin
        //check user setting
        if UserHideAttachment then
            exit;

        //default picture
        BETFNFashionDocumentDefault.Reset();
        BETFNFashionDocumentDefault.SetRange("Source Table", Database::"BET FN Colour");
        BETFNFashionDocumentDefault.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocumentDefault.SetRange("Default Picture", true);
        HasDefaultPic := not BETFNFashionDocumentDefault.IsEmpty();
        if not HasDefaultPic and ShowDefaultPic then // default picture was deleted
            ShowDefaultPic := false;

        //other ext. documents
        BETFNFashionDocumentGlob.Reset();
        BETFNFashionDocumentGlob.SetRange("Source Table", Database::"BET FN Colour");
        BETFNFashionDocumentGlob.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocumentGlob.SetRange("Use for Factbox Scrolling", true);
        HasFnDocuments := not BETFNFashionDocumentGlob.IsEmpty();
        if not HasFnDocuments and (ShowFnDoc > 0) then  // fashion documents were deleted
            ShowFnDoc := 0;

        case true of
            HasDefaultPic:
                begin
                    BETFNFashionDocumentDefault.FindFirst();
                    TempGlobalMedia.Media := BETFNFashionDocumentDefault.Media;
                    PicType := PicType::"Default Picture";
                end;
            HasFnDocuments:
                begin
                    FnDocCount := BETFNFashionDocumentGlob.Count();
                    if ShowFnDoc > 0 then
                        if FnDocCount < ShowFnDoc then
                            ShowFnDoc := 0;
                    BETFNFashionDocumentGlob.FindFirst();
                    TempGlobalMedia.Media := BETFNFashionDocumentGlob.Media;
                    PicType := PicType::"Fashion Documents";
                end;
            else
                Clear(BETFNFashionDocumentDefault);
                Clear(BETFNFashionDocumentGlob);
                Clear(TempGlobalMedia);
                PicType := PicType::"No picture";
        end;

        case true of
            ShowDefaultPic:
                begin
                    TempGlobalMedia.Media := BETFNFashionDocumentDefault.Media;
                    PicType := PicType::"Default Picture";
                end;
            ShowFnDoc > 0:
                begin
                    BETFNFashionDocumentGlob.FindSet();
                    BETFNFashionDocumentGlob.Next(ShowFnDoc - 1);
                    TempGlobalMedia.Media := BETFNFashionDocumentGlob.Media;
                    PicType := PicType::"Fashion Documents";
                end;
            else
                case true of
                    HasDefaultPic:
                        begin
                            ShowItemPic := false;
                            ShowDefaultPic := true;
                            ShowFnDoc := 0;
                        end;
                    HasFnDocuments:
                        begin
                            ShowItemPic := false;
                            ShowDefaultPic := false;
                            ShowFnDoc := 1;
                        end;
                    else
                end;
        end;
    end;

    ///<summary>
    /// Shows the next assigned picture
    /// </summary>
    local procedure ShowNextPicture()
    begin
        case PicType of
            PicType::"Default Picture":
                if HasFnDocuments then begin
                    BETFNFashionDocumentGlob.FindFirst();
                    TempGlobalMedia.Media := BETFNFashionDocumentGlob.Media;
                    PicType := PicType::"Fashion Documents";
                    ShowDefaultPic := false;
                    ShowFnDoc := 1;
                end;
            PicType::"Fashion Documents":
                if BETFNFashionDocumentGlob.Next() = 1 then begin
                    TempGlobalMedia.Media := BETFNFashionDocumentGlob.Media;
                    ShowDefaultPic := false;
                    ShowFnDoc += 1;
                end;
        end;
    end;

    ///<summary>
    /// Shows the previous picture
    /// </summary>
    local procedure ShowPreviousPicture()
    begin
        case PicType of
            PicType::"Default Picture":
                //no action because it's the first picture
                ;
            PicType::"Fashion Documents":
                if BETFNFashionDocumentGlob.Next(-1) = -1 then begin
                    TempGlobalMedia.Media := BETFNFashionDocumentGlob.Media;
                    ShowDefaultPic := false;
                    ShowFnDoc -= 1;
                end else
                    if HasDefaultPic then begin
                        PicType := PicType::"Default Picture";
                        TempGlobalMedia.Media := BETFNFashionDocumentDefault.Media;
                        ShowDefaultPic := true;
                        ShowFnDoc := 0;
                    end;
        end;
    end;

    ///<summary>
    /// Open separate page for external documents assigned to that colour
    ///</summary>
    local procedure OpenFashionDocumentsForColour()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOpenFashionDocumentsForColour(Rec, IsHandled);
        if IsHandled then
            exit;
        Rec.FilterGroup(2);
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colour");
        BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        BETFNFashionDocumentsPics.SetTableView(BETFNFashionDocument);
        BETFNFashionDocumentsPics.Run();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForColour(Item: Record "BET FN Colour"; var IsHandled: Boolean)
    begin
    end;
}