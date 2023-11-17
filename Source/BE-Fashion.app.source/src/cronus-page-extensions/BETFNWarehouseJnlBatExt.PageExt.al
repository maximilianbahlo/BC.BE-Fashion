/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079238 "BET FN Warehouse Jnl Bat Ext" extends "Whse. Journal Batches"
{
    actions
    {
        addfirst(Processing)
        {
            action("BET FN Edit Journal")
            {
                ApplicationArea = All;
                Caption = 'Edit Journal';
                ToolTip = 'Edit Journal';
                Image = OpenJournal;
                ShortcutKey = 'Return';

                trigger OnAction()
                var
                    WHSPostMgt_LC: Codeunit "BET FN Whse Posting Mgt";
                begin
                    WHSPostMgt_LC.WhseTemplateSelectionFromBatch(Rec);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Edit Journal_Promoted"; "BET FN Edit Journal")
            {
            }
        }
    }
}
