/// <summary>
/// [cronus-page-extensions]
/// Modules: [fashion-documents]
/// </summary>
pageextension 5079257 "BET FN Contact Card Ext" extends "Contact Card"
{
    actions
    {
        addlast(navigation)
        {
            action("BET FN &External Documents")
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
        }
    }
}
