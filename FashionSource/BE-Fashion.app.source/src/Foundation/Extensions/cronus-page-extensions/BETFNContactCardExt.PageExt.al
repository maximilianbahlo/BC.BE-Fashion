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
                AccessByPermission = tabledata "BET FN Fashion Document" = r;
                ApplicationArea = All;
                Caption = 'External Documents';
                ToolTip = 'External Documents';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN &External Documents_Promoted"; "BET FN &External Documents")
            {
            }
        }
    }
}
