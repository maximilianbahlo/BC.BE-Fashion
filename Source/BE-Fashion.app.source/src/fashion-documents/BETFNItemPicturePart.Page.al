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

    layout
    {
        area(content)
        {
            field(Picture; Rec.Picture)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the picture of the item.';
            }
            field(NoOfPicturesText; NoOfPicturesText)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
        UserHideAttachment: Boolean;
        NoOfPicturesText: Text[30];

    procedure SetHideAttachment(HideAttachment: Boolean)
    begin
        UserHideAttachment := HideAttachment;
    end;

    local procedure GetNoOfPicturesText(): Text
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'Pictures: %1', Comment = '%1: number of pictures';
    begin
        // Get no. of pictures for current item
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
        BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        exit(StrSubstNo(NoOfPicturesTextLbl, BETFNFashionDocument.Count()));
    end;

    local procedure GetPicture()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        // Get image for item
        if UserHideAttachment then
            exit;

        // Show MediaSet field from item - bugged in bc16
        if IsNullGuid(Rec.Picture.MediaId()) then begin
            // Use fashion documents if item has no image on own record
            Clear(Rec.Picture);

            BETFNFashionDocument.Reset();
            BETFNFashionDocument.SetRange("Source Table", Database::Item);
            BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
            BETFNFashionDocument.SetRange("Default Picture", true);

            if BETFNFashionDocument.FindFirst() then
                Rec.Picture := BETFNFashionDocument.Media;
        end;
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
        BETFNFashionDocumentsPics.Run();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForItem(Item: Record "Item"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForColoursAssigned(Item: Record "Item"; var IsHandled: Boolean)
    begin
    end;
}