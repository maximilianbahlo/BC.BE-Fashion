/// <summary>
/// This part shows the default picture for item. Use "Picture"-field on item table or fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5407554 "BET FN Col Assi Picture Part"
{
    Caption = 'Item Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Colours Assigned";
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
            field("Picture (Media)"; Rec."Picture (Media)")
            {
                ShowCaption = false;
            }
            field(NoOfPicturesText; NoOfPicturesText)
            {
                ShowCaption = false;
                ToolTip = 'Specifies the number of pictures assigned to the colour.';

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
            action(EditFashionDocuments)
            {
                Image = Edit;
                Caption = 'Edit Item Pictures';
                ToolTip = 'Edit pictures/documents for the assigned colour';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecordRef);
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

            action(OpenFashionDocumentsForItemAction)
            {
                Caption = 'Show Item Pictures';
                Image = Documents;
                ToolTip = 'Show all pictures for this item, e.g. all colours.';
                Visible = false; // this action is obsoleted and will be removed in the future, because it is redundant to the drilldown on the NoOfPicturesText field and to keep the UI simple and consistent
                ObsoleteState = Pending;
                ObsoleteReason = '#48118. Pending removal - Refactored and no longer needed for consistent usability (30.0)';
                ObsoleteTag = '28.0';

                trigger OnAction()
                begin
                    OpenFashionDocumentsForItem();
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
        HideAttachment := HideAttachment;
    end;

    local procedure GetNoOfPicturesText(): Text
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        NoOfPicturesTextLbl: Label 'Pictures: %1', Comment = '%1: number of pictures';
    begin
        // Get no. of pictures for current assigned colour
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colours Assigned");
        BETFNFashionDocument.SetRange("Colour Code", Rec."Colour Code");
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
        if IsNullGuid(Rec."Picture (Media)".MediaId()) then begin
            // Use fashion documents if item has no image on own record
            Clear(Rec."Picture (Media)");
            BETFNFashionDocument.Reset();
            BETFNFashionDocument.SetRange("Source Table", Database::"BET FN Colours Assigned");
            BETFNFashionDocument.SetRange("Colour Code", Rec."Colour Code");
            BETFNFashionDocument.SetRange("Source SystemId", Rec.SystemId);
            BETFNFashionDocument.SetRange("Default Picture", true);
            if BETFNFashionDocument.FindFirst() then
                Rec."Picture (Media)" := BETFNFashionDocument.Media
        end;
    end;

    local procedure OpenFashionDocumentsForItem()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        Item: Record Item;
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
    begin
        Item.Get(Rec."Item No.");
        Rec.FilterGroup(2);
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Output Sequence");
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
        BETFNFashionDocument.SetRange("Source SystemId", Item.SystemId);
        BETFNFashionDocument.SetRange("Use for Factbox Scrolling", true);
        BETFNFashionDocument.SetRange("Colour Code", Rec."Colour Code");
        BETFNFashionDocumentsPics.SetTableView(BETFNFashionDocument);
        BETFNFashionDocumentsPics.SetShowColour(true);
        BETFNFashionDocumentsPics.Run();
    end;

    local procedure OpenFashionDocumentsForColoursAssigned()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentsPics: Page "BET FN Fashion Documents Pics";
        FilterString: Text;
    begin
        // Show pictures for assigned colours

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Rec."Item No.");
        BETFNColoursAssigned.SetRange("Colour Code", Rec."Colour Code");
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

}