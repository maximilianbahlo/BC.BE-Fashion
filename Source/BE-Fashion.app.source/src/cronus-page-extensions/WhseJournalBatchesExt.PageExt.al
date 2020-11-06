/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079238 "Whse. Journal Batches Ext" extends "Whse. Journal Batches"
{
    actions
    {
        addfirst(Processing)
        {
            action("Edit Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Journal';
                Tooltip = 'Edit Journal';
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Return';

                trigger OnAction()
                var
                    WHSPostMgt_LC: Codeunit "WHS Post Mgt.";
                begin
                    WHSPostMgt_LC.WhseTemplateSelectionFromBatch(Rec);
                end;
            }
        }
    }
}
