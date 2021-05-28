#if ONPREM
/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5079260 "BET FN Colours Assgd Pic Part"
{
    // Show default picture for assigned colour. Use "Picture"-field on assigned colour table or fashion documents.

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
                Caption = 'Edit Fashion Documents';
                ToolTip = 'Edit Fashion Documents for this assigned colour, e.g. set a new default picture.';

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    RecRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecRef_LRR);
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
        UserSetup_LT: Record "User Setup";
    begin
        if UserSetup_LT.Get(UserId()) and UserSetup_LT."BET FN Hide Fashion Documents" then
            UserHideAttachment_G := true;
    end;

    var
        UserHideAttachment_G: Boolean;
        HideAttachment_G: Boolean;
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

        // Get no. of pictures for current item
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetRange("Source Table", Database::"BET FN Colours Assigned");
        FashionDocument_LT.SetRange("Source Field 1", Rec."Item No.");
        FashionDocument_LT.SetRange("Source Field 2", Rec."Colour Code");
        FashionDocument_LT.SetRange("Use for Factbox Scrolling", true);
        exit(StrSubstNo(NoOfPicturesTextLbl, FashionDocument_LT.Count()));
    end;

    local procedure GetPicture()
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
    begin
        // Get image for item
        if UserHideAttachment_G then
            exit;
        // Show MediaSet field from item - bugged in bc16
        // if IsNullGuid(Rec."Picture (Media)".MediaId()) then begin
        //     // Use fashion documents if item has no image on own record
        //     Clear(Picture);

        //     FashionDocument_LT.Reset();
        //     FashionDocument_LT.SetRange("Source Table", Database::"Colours Assigned");
        //     FashionDocument_LT.SetRange("Source Field 1", "Item No.");
        //     FashionDocument_LT.SetRange("Source Field 2", "Colour Code");
        //     FashionDocument_LT.SetRange("Default Picture", true);

        //     if FashionDocument_LT.FindFirst() then
        //         "Picture (Media)" := FashionDocument_LT.Media;
        // end;
    end;

    local procedure OpenFashionDocumentsForColoursAssigned()
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        FashionDocumentsPictures_LP: Page "BET FN Fashion Documents Pics";
        IsHandled_L: Boolean;
    begin
        // Show pictures for assigned colours
        IsHandled_L := false;
        OnBeforeOpenFashionDocumentsForItem(Rec, IsHandled_L);
        if IsHandled_L then
            exit;

        Rec.FilterGroup(2);
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Output Sequence");
        FashionDocument_LT.SetRange("Source Table", Database::"BET FN Colours Assigned");
        FashionDocument_LT.SetRange("Source Field 1", Rec."Item No.");
        FashionDocument_LT.SetRange("Source Field 2", Rec."Colour Code");
        FashionDocument_LT.SetRange("Use for Factbox Scrolling", true);
        FashionDocumentsPictures_LP.SetTableView(FashionDocument_LT);
        FashionDocumentsPictures_LP.SetShowColour(true);
        FashionDocumentsPictures_LP.Run();
    end;

    local procedure OpenFashionDocumentsForItem()
    var
        FashionDocument_LT: Record "BET FN Fashion Document";
        FashionDocumentsPictures_LP: Page "BET FN Fashion Documents Pics";
        IsHandled_L: Boolean;
    begin
        // Show pictures for item
        IsHandled_L := false;
        OnBeforeOpenFashionDocumentsForItem(Rec, IsHandled_L);
        if IsHandled_L then
            exit;

        Rec.FilterGroup(2);
        FashionDocument_LT.Reset();
        FashionDocument_LT.SetCurrentKey("Output Sequence");
        FashionDocument_LT.SetRange("Source Table", Database::Item);
        FashionDocument_LT.SetRange("Source Field 1", Rec."Item No.");
        FashionDocument_LT.SetRange("Use for Factbox Scrolling", true);
        FashionDocumentsPictures_LP.SetTableView(FashionDocument_LT);
        FashionDocumentsPictures_LP.SetShowColour(false);
        FashionDocumentsPictures_LP.Run();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenFashionDocumentsForItem(ColoursAssigned_PT: Record "BET FN Colours Assigned"; var IsHandled_L: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforOpenFashionDocumentsForColoursAssigned(ColoursAssigned_PT: Record "BET FN Colours Assigned"; var IsHandled_L: Boolean)
    begin
    end;
}
#endif