/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5232588 "BET FN Fashion Doc Prevw Part"
{
    // Show default picture from fashion document. Use "Picture"-field on item table or fashion documents.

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
            field(Media; "Media")
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the media preview.';
            }
            field(NoOfPicturesText; NoOfPicturesText_G)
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
        NoOfPicturesText_G := GetNoOfPicturesText();
    end;

    trigger OnAfterGetRecord()
    begin
    end;

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
    begin
        if (UserSetup_LT.Get(UserId()) and UserSetup_LT."BET FN Hide Fashion Documents") or HideAttachment_G then
            UserHideAttachment_G := true;
    end;

    var
        HideAttachment_G: Boolean;
        UserHideAttachment_G: Boolean;
        NoOfPicturesText_G: Text[30];

    procedure SetHideAttachment(HideAttachment_P: Boolean)
    begin
        HideAttachment_G := HideAttachment_P;
    end;

    local procedure GetNoOfPicturesText(): Text
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'Fashion Documents: %1', Comment = '%1';
    begin
        // Get no. of pictures for current Rec
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Output Sequence");
        FashionDocument_LT.SetRange("Source Table", "Source Table");
        FashionDocument_LT.SetRange("Source Field 1", "Source Field 1");
        if "Source Field 2" <> '' then
            FashionDocument_LT.SetRange("Source Field 2", "Source Field 2");
        if "Source Field 3" <> '' then
            FashionDocument_LT.SetRange("Source Field 3", "Source Field 3");
        if "Source Field 4" <> '' then
            FashionDocument_LT.SetRange("Source Field 4", "Source Field 4");
        FashionDocument_LT.SetRange("Use for Factbox Scrolling", true);
        exit(StrSubstNo(NoOfPicturesTextLbl, FashionDocument_LT.Count()));
    end;

    local procedure OpenFashionDocuments()
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        FashionDocumentsPictures_LP: Page "BET FN Fashion Documents Pics";
        IsHandled_L: Boolean;
    begin
        // Show pictures
        // exit if no fn document exists
        IsHandled_L := false;
        OnBeforeOpenFashionDocuments(Rec, IsHandled_L);
        if IsHandled_L then
            exit;

        if ("Source Table" = 0) or ("Source Field 1" = '') then
            exit;

        FilterGroup(2);
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Output Sequence");
        FashionDocument_LT.SetRange("Source Table", "Source Table");
        FashionDocument_LT.SetRange("Source Field 1", "Source Field 1");
        if "Source Field 2" <> '' then
            FashionDocument_LT.SetRange("Source Field 2", "Source Field 2");
        if "Source Field 3" <> '' then
            FashionDocument_LT.SetRange("Source Field 3", "Source Field 3");
        if "Source Field 4" <> '' then
            FashionDocument_LT.SetRange("Source Field 4", "Source Field 4");
        FashionDocument_LT.SetRange("Use for Factbox Scrolling", true);
        FashionDocumentsPictures_LP.SetTableView(FashionDocument_LT);
        FashionDocumentsPictures_LP.SetShowColour(true);
        FashionDocumentsPictures_LP.Run();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocuments(FashionDocument_PT: Record "BET FN Fashion Document"; var IsHandled_L: Boolean)
    begin
    end;

}

