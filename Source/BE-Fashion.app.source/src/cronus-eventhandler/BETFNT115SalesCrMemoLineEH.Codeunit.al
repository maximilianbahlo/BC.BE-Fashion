/// <summary>
/// Codeunit contains event subscribers for table 115 "Sales Cr.Memo Line".
/// Modules: [commission]
/// </summary>
codeunit 5407649 "BET FN T115SalesCrMemoLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Sales Cr.Memo Line"; RunTrigger: Boolean)
    var
        SalesCrMemoLineFunctions_LC: Codeunit "BET FN Sales Cr Memo Ln Funcs";
    begin
        // [commission] Delete Posted Document Commission Line.
        if RunTrigger then
            SalesCrMemoLineFunctions_LC.DeletePstdDocCommissionLines_FN(Rec);
    end;
}

