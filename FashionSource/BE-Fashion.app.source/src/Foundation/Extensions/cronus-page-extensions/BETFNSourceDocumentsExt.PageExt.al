/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079217 "BET FN Source Documents Ext" extends "Source Documents"
{
    actions
    {
        addafter(Card)
        {
            action("BET FN Card_FN")
            {
                ApplicationArea = Warehouse;
                Caption = 'Card';
                Image = EditLines;
                ShortcutKey = 'Shift+F7';
                ToolTip = 'View or change detailed information about the record on the document or journal line.';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    BETFNWarehouseRequestFuncs: Codeunit "BET FN Warehouse Request Funcs";
                begin
                    BETFNWarehouseRequestFuncs.RunSourceDocumentPage(Rec);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Card_FN_Promoted"; "BET FN Card_FN")
            {
            }
        }
    }
}
