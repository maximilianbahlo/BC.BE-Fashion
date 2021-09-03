/// <summary>
/// This part shows the default picture for assigned colours. Use "Picture"-field on assigned colour table or fashion documents.
/// 
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079260 "BET FN Colours Assgd Pic Part"
{
    Caption = 'Item Colour Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Colours Assigned";

    layout
    {
        area(content)
        {
            field(Picture; Rec."Picture (Media)")
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the picture of the item.';
            }
            field(NoOfPicturesText; NoOfPicturesText_G)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the number of pictures assigned to the item colour.';

                trigger OnDrillDown()
                begin
                    OpenFashionDocumentsForColoursAssigned();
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
                ToolTip = 'Show all pictures for this colour.';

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
                ToolTip = 'Edit External Documents for this assigned colour, e.g. set a new default picture.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecRef);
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
        GetPicture();
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId()) and UserSetup."BET FN Hide Fashion Documents" then
            UserHideAttachment_G := true;
    end;

    var
        UserHideAttachment_G: Boolean;
        HideAttachment_G: Boolean;
        NoOfPicturesText_G: Text[30];

    procedure SetHideAttachment(HideAttachment: Boolean)
    begin
        HideAttachment_G := HideAttachment;
    end;

    local procedure GetNoOfPicturesText(): Text
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'External Documents: %1', Comment = '%1';
    begin

        // Get no. of pictures for current item
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colours Assigned");
        BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        exit(StrSubstNo(NoOfPicturesTextLbl, BETFNFashionDocument.Count()));
    end;

    local procedure GetPicture()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        // Get image for item
        if UserHideAttachment_G then
            exit;
        // Show MediaSet field from item - bugged in bc16
        // if IsNullGuid(Rec."Picture (Media)".MediaId()) then begin
        //     // Use fashion documents if item has no image on own record
        //     Clear(Picture);

        //     BETFNFashionDocument.Reset();
        //     BETFNFashionDocument.SetRange("Source Table", Database::"Colours Assigned");
        //     BETFNFashionDocument.SetRange("Source Field 1", "Item No.");
        //     BETFNFashionDocument.SetRange("Source Field 2", "Colour Code");
        //     BETFNFashionDocument.SetRange("Default Picture", true);

        //     if BETFNFashionDocument.FindFirst() then
        //         "Picture (Media)" := BETFNFashionDocument.Media;
        // end;
    end;

    local procedure OpenFashionDocumentsForColoursAssigned()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
        IsHandled: Boolean;
    begin
        // Show pictures for assigned colours
        IsHandled := false;
        OnBeforeOpenFashionDocumentsForColoursAssigned(Rec, IsHandled);
        if IsHandled then
            exit;

        Rec.FilterGroup(2);
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colours Assigned");
        BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        BETFNFashionDocumentsPics.SetTableView(BETFNFashionDocument);
        BETFNFashionDocumentsPics.SetShowColour(true);
        BETFNFashionDocumentsPics.Run();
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
    local procedure OnBeforeOpenFashionDocumentsForItem(BETFNColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForColoursAssigned(BETFNColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean)
    begin
    end;
}