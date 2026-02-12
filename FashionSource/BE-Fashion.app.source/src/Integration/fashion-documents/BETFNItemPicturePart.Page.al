/// <summary>
/// This part shows the default picture for item. Use "Picture"-field on item table or fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5232583 "BET FN Item Picture Part"
{
    Caption = 'Item Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = Item;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Document" = r,
                      tabledata "Item" = r,
                      tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
            field(Picture; TempGlobalItem.Picture)  // use temporary record to show the picture and not to change the item record itself to avoid error´s if MDM is used
            {
                ShowCaption = false;
                ToolTip = 'Specifies the picture of the item.';

            }
            field(NoOfPicturesText; NoOfPicturesText)
            {
                ShowCaption = false;
                ToolTip = 'Specifies the number of pictures assigned to the item.';

                trigger OnDrillDown()
                begin
                    OpenFashionDocumentsForItem();
                end;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenFashionDocumentsForItemAction)
            {
                Caption = 'Show Item Pictures';
                Image = Documents;
                ToolTip = 'Show all pictures for this item.';

                trigger OnAction()
                begin
                    OpenFashionDocumentsForItem();
                end;
            }
            action(OpenFashionDocumentsForColoursAssignedAction)
            {
                Caption = 'Show Assigned Colours Pictures';
                Image = Documents;
                ToolTip = 'Show all pictures for colours that are assigned to this item.';

                trigger OnAction()
                begin
                    OpenFashionDocumentsForColoursAssigned();
                end;
            }
            action(EditFashionDocuments)
            {
                Image = Edit;
                Caption = 'Edit External Documents';
                ToolTip = 'Edit External Documents for this item, e.g. set a new default picture.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecordRef);
                end;
            }
            action(PreviousPicture)
            {
                Image = PreviousRecord;
                Caption = 'Previous Picture';
                ToolTip = 'Show the previous picture.';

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

                trigger OnAction()
                begin
                    ShowNextPicture();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        NoOfPicturesText := CopyStr(GetNoOfPicturesText(), 1, MaxStrLen(NoOfPicturesText));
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
        TempGlobalItem: Record Item temporary;
        BETFNFashionDocumentGlob, BETFNFashionDocumentDefault : Record "BET FN Fashion Document";
        UserHideAttachment, HasFnDocuments, HasPicOnRec, HasDefaultPic, ShowItemPic, ShowDefaultPic : Boolean;
        NoOfPicturesText: Text[50];
        LastItemNo: Code[20];
        ShowFnDoc, FnDocCount : Integer;
        PicType: Enum "BET FN Item Picture Part Type";

    procedure SetHideAttachment(HideAttachment: Boolean)
    begin
        UserHideAttachment := HideAttachment;
    end;

    local procedure GetNoOfPicturesText(): Text
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'Pictures: %1', Comment = '%1: number of pictures';
        ItemPictureLbl: Label ' (Item Picture)';
        DefaultPictureLbl: Label ' (Default Picture)';
        NewText: Text;
    begin
        // Get no. of pictures for current item
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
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

    local procedure GetPicture()
    begin
        // Get images for item
        if UserHideAttachment then
            exit;

        // Reset variables if "Item No." has changed - if the page is reloaded we want to show the picture which was shown before and not jump back to the first one
        if LastItemNo <> Rec."No." then begin
            ShowItemPic := false;
            ShowDefaultPic := false;
            ShowFnDoc := 0;
            FnDocCount := 0;
        end;

        // Show MediaSet field from item - first priority
        HasPicOnRec := not IsNullGuid(Rec.Picture.MediaId());
        if not HasPicOnRec and ShowItemPic then // item picture was deleted
            ShowItemPic := false;

        // Show default picture - second priority
        BETFNFashionDocumentDefault.Reset();
        BETFNFashionDocumentDefault.SetRange("Source Table", Database::Item);
        BETFNFashionDocumentDefault.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocumentDefault.SetRange("Default Picture", true);
        HasDefaultPic := not BETFNFashionDocumentDefault.IsEmpty;
        if not HasDefaultPic and ShowDefaultPic then // default picture was deleted
            ShowDefaultPic := false;

        // Show fashion documents - third priority
        BETFNFashionDocumentGlob.Reset();
        BETFNFashionDocumentGlob.SetRange("Source Table", Database::Item);
        BETFNFashionDocumentGlob.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocumentGlob.SetRange("Use for Factbox Scrolling", true);
        HasFnDocuments := not BETFNFashionDocumentGlob.IsEmpty;
        if not HasFnDocuments and (ShowFnDoc > 0) then  // fashion documents were deleted
            ShowFnDoc := 0;

        case true of                // check wich pictures are attached to this item
            HasPicOnRec:            // item picture
                begin
                    TempGlobalItem.Picture := Rec.Picture; // use temporary record to show the picture and not change the item record itself to avoid error´s if MDM is used
                    PicType := PicType::"Item Picture";
                    if HasDefaultPic then
                        BETFNFashionDocumentDefault.FindFirst();
                end;
            HasDefaultPic:          // default picture
                begin
                    BETFNFashionDocumentDefault.FindFirst();
                    TempGlobalItem.Picture := BETFNFashionDocumentDefault.Media;
                    PicType := PicType::"Default Picture";
                end;
            HasFnDocuments:        // fashion documents
                begin
                    FnDocCount := BETFNFashionDocumentGlob.Count;
                    if ShowFnDoc > 0 then
                        if FnDocCount < ShowFnDoc then
                            ShowFnDoc := 0;
                    BETFNFashionDocumentGlob.FindFirst();
                    TempGlobalItem.Picture := BETFNFashionDocumentGlob.Media;
                    PicType := PicType::"Fashion Documents";
                end;
            else
                Clear(BETFNFashionDocumentGlob);
                Clear(BETFNFashionDocumentDefault);
                Clear(TempGlobalItem);
                PicType := PicType::"No picture";
        end;

        case true of                // find the picture which was shown before if the item no. hasn´t changed
            ShowItemPic:            // item picture was shown before
                begin
                    TempGlobalItem.Picture := Rec.Picture;
                    PicType := PicType::"Item Picture";
                end;
            ShowDefaultPic:         // default picture was shown before
                begin
                    TempGlobalItem.Picture := BETFNFashionDocumentDefault.Media;
                    PicType := PicType::"Default Picture";
                end;
            ShowFnDoc > 0:         // fashion documents were shown before
                begin
                    BETFNFashionDocumentGlob.FindSet();
                    BETFNFashionDocumentGlob.Next(ShowFnDoc - 1);
                    TempGlobalItem.Picture := BETFNFashionDocumentGlob.Media;
                    PicType := PicType::"Fashion Documents";
                end;
            else                    // no picture was shown before
                case true of
                    HasPicOnRec:    // show item picture
                        begin
                            ShowItemPic := true;
                            ShowDefaultPic := false;
                            ShowFnDoc := 0;
                        end;
                    HasDefaultPic:  // show default picture
                        begin
                            ShowItemPic := false;
                            ShowDefaultPic := true;
                            ShowFnDoc := 0;
                        end;
                    HasFnDocuments: // show first fashion document
                        begin
                            ShowItemPic := false;
                            ShowDefaultPic := false;
                            ShowFnDoc := 1;
                        end;
                end;
        end;

        LastItemNo := Rec."No.";    // save the current item no. to compare to the item no the next time this function is called
    end;

    local procedure OpenFashionDocumentsForColoursAssigned()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
        IsHandled: Boolean;
        FilterString: Text;
    begin
        // Show pictures for assigned colours
        IsHandled := false;
        OnBeforeOpenFashionDocumentsForColoursAssigned(Rec, IsHandled);
        if IsHandled then
            exit;

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Rec."No.");
        if BETFNColoursAssigned.FindSet() then
            repeat
                AddToFilter(FilterString, BETFNColoursAssigned.SystemId);
            until BETFNColoursAssigned.Next() = 0;

        Rec.FilterGroup(2);
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colours Assigned");
        BETFNFashionDocument.SetFilter("Source SystemId", FilterString);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        BETFNFashionDocumentsPics.SetTableView(BETFNFashionDocument);
        BETFNFashionDocumentsPics.SetShowColour(true);
        BETFNFashionDocumentsPics.Run();
    end;

    local procedure AddToFilter(var FilterString: Text; MyNo: Guid)
    begin
        if FilterString = '' then
            FilterString := MyNo
        else
            FilterString += '|' + MyNo;
    end;

    local procedure OpenFashionDocumentsForItem()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
        IsHandled: Boolean;
    begin
        // Show pictures for item
        IsHandled := false;
        OnBeforeOpenFashionDocumentsForItem(Rec, IsHandled);
        if IsHandled then
            exit;

        Rec.FilterGroup(2);
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
        BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        BETFNFashionDocumentsPics.SetTableView(BETFNFashionDocument);
        BETFNFashionDocumentsPics.SetShowColour(false);
        BETFNFashionDocumentsPics.SetSourceTable(Database::Item, Rec.SystemId);
        BETFNFashionDocumentsPics.Run();
    end;

    local procedure ShowNextPicture()
    begin
        case PicType of
            PicType::"Item Picture":     // MediaSet of item rec
                if HasDefaultPic then begin
                    PicType := PicType::"Default Picture";
                    TempGlobalItem.Picture := BETFNFashionDocumentDefault.Media;
                    ShowItemPic := false;
                    ShowDefaultPic := true;
                    ShowFnDoc := 0;
                end else
                    if HasFnDocuments then begin
                        BETFNFashionDocumentGlob.FindFirst();
                        TempGlobalItem.Picture := BETFNFashionDocumentGlob.Media;
                        PicType := PicType::"Fashion Documents";
                        ShowItemPic := false;
                        ShowDefaultPic := false;
                        ShowFnDoc := 1;
                    end;
            PicType::"Default Picture": // Default Picture
                if HasFnDocuments then begin
                    BETFNFashionDocumentGlob.FindFirst();
                    TempGlobalItem.Picture := BETFNFashionDocumentGlob.Media;
                    PicType := PicType::"Fashion Documents";
                    ShowItemPic := false;
                    ShowDefaultPic := false;
                    ShowFnDoc := 1;
                end;
            PicType::"Fashion Documents": // Fashion Documents
                if BETFNFashionDocumentGlob.Next() = 1 then begin
                    TempGlobalItem.Picture := BETFNFashionDocumentGlob.Media;
                    ShowItemPic := false;
                    ShowDefaultPic := false;
                    ShowFnDoc += 1;
                end;
        end;
    end;

    local procedure ShowPreviousPicture()
    begin
        case PicType of
            PicType::"Item Picture":
                ;   // no action because it's the first picture
            PicType::"Default Picture":
                if HasPicOnRec then begin
                    PicType := PicType::"Item Picture";
                    TempGlobalItem.Picture := Rec.Picture;
                    ShowItemPic := true;
                    ShowDefaultPic := false;
                    ShowFnDoc := 0;
                end;
            PicType::"Fashion Documents":
                if BETFNFashionDocumentGlob.Next(-1) = -1 then begin
                    TempGlobalItem.Picture := BETFNFashionDocumentGlob.Media;
                    ShowItemPic := false;
                    ShowDefaultPic := false;
                    ShowFnDoc -= 1;
                end else
                    if HasDefaultPic then begin
                        PicType := PicType::"Default Picture";
                        TempGlobalItem.Picture := BETFNFashionDocumentDefault.Media;
                        ShowItemPic := false;
                        ShowDefaultPic := true;
                        ShowFnDoc := 0;
                    end else
                        if HasPicOnRec then begin
                            PicType := PicType::"Item Picture";
                            TempGlobalItem.Picture := Rec.Picture;
                            ShowItemPic := true;
                            ShowDefaultPic := false;
                            ShowFnDoc := 0;
                        end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForItem(Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForColoursAssigned(Item: Record Item; var IsHandled: Boolean)
    begin
    end;
}