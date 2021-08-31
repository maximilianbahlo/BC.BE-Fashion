/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079266 "BET FN Purchase Ret Ord Lt Ext" extends "Purchase Return Order List"
{
    actions
    {
        addlast("&Return Order")
        {
            action(ExtDocsNew)
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = NewSparkle;
                Promoted = true;
                PromotedCategory = Category4;
                Visible = ExtDocsNewVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
            action(ExtDocs)
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Category4;
                Visible = ExtDocsVisible_G;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetActionsVisible();
    end;

    var
        ExtDocsVisible_G: Boolean;
        ExtDocsNewVisible_G: Boolean;

    local procedure SetActionsVisible()
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        if FashionDocumentMgt_LC.CheckHasDocument(RecRef_LRR) then begin
            ExtDocsNewVisible_G := false;
            ExtDocsVisible_G := true;
        end else begin
            ExtDocsNewVisible_G := true;
            ExtDocsVisible_G := false;
        end;
    end;
}