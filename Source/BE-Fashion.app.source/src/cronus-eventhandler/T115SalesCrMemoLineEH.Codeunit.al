/// <summary>
/// Codeunit contains event subscribers for table 115 "Sales Cr.Memo Line".
/// </summary>
codeunit 5407649 "T_115_SalesCr.MemoLine_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Sales Cr.Memo Line"; RunTrigger: Boolean)
    var
        SalesCrMemoLineFunctions_LC: Codeunit "Sales Cr.Memo Line Functions";
    begin
        // beterna KWE 15.08.2019
        // [PROV] Delete Posted Document Commission Line
        if RunTrigger then
            SalesCrMemoLineFunctions_LC.DeletePstdDocCommissionLines_FN(Rec);
    end;
}

