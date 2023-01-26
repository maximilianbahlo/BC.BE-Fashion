/// <summary>
/// [cronus-page-extensions]
/// Modules: [fashion-documents]
/// </summary>
pageextension 5407694 "BET FN Contact List Ext" extends "Contact List"
{

    layout
    {
        addafter("Post Code")
        {
            field("BET FN City"; Rec.City)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the City.';
            }
        }
    }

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
