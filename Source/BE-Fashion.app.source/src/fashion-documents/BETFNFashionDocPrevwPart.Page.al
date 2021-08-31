/// <summary>
/// This page shows the default picture of a fashion document. Use "Picture"-field on item table or fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5232588 "BET FN Fashion Doc Prevw Part"
{
    Caption = 'Fashion Document';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Fashion Document";

    layout
    {
        area(content)
        {
            field(Media; Rec."Media")
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the media preview.';
            }
            field(NoOfPicturesText; PictureCountTxt)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the number of assigned pictures.';

                trigger OnDrillDown()
                begin
                    OpenFashionDocuments();
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(OpenFashionDocumentsAction)
            {
                ApplicationArea = All;
                Caption = 'Show pictures';
                Image = Documents;
                ToolTip = 'Show all pictures that are assigned to this record.';

                trigger OnAction()
                begin
                    OpenFashionDocuments();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        PictureCountTxt := GetNoOfPicturesText();
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        if (UserSetup.Get(UserId()) and not UserSetup."BET FN Hide Fashion Documents") then
            AttachmentVisible := true;
    end;

    var
        AttachmentVisible: Boolean;
        PictureCountTxt: Text[30];

    /// <summary>
    /// Sets the visibility of the attachment.
    /// </summary>
    /// <param name="Visible">True if attachment visible. False otherwise.</param>
    procedure SetAttachmentVisibility(Visible: Boolean)
    begin
        AttachmentVisible := Visible;
    end;

    local procedure GetNoOfPicturesText(): Text
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'Fashion Documents: %1', Comment = '%1 : number of fashion documents.';
    begin
        // Get no. of pictures for current Rec
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Rec."Source Table");
        BETFNFashionDocument.SetRange("Source SystemId", Rec."Source SystemId");
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        exit(StrSubstNo(NoOfPicturesTextLbl, BETFNFashionDocument.Count()));
    end;

    local procedure OpenFashionDocuments()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
        IsHandled: Boolean;
    begin
        // Show pictures
        // exit if no fn document exists
        IsHandled := false;
        OnBeforeOpenFashionDocuments(Rec, IsHandled);
        if IsHandled then
            exit;

        if (Rec."Source Table" = 0) or (IsNullGuid(Rec."Source SystemId")) then
            exit;

        Rec.FilterGroup(2);
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Rec."Source Table");
        BETFNFashionDocument.SetRange("Source SystemId", Rec."Source SystemId");
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        BETFNFashionDocumentsPics.SetTableView(BETFNFashionDocument);
        BETFNFashionDocumentsPics.SetShowColour(true);
        BETFNFashionDocumentsPics.Run();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocuments(BETFNFashionDocument: Record "BET FN Fashion Document"; var IsHandled: Boolean)
    begin
    end;

}