codeunit 5407649 "T_115_SalesCr.MemoLine_EH"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 115, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Sales Cr.Memo Line"; RunTrigger: Boolean)
    var
        SalesCrMemoLineFunctions_LC: Codeunit "Sales Cr.Memo Line Functions";
    begin
        // beterna KWE 15.08.2019
        // [PROV] Delete Posted Document Commission Line
        SalesCrMemoLineFunctions_LC.DeletePstdDocCommissionLines_FN(Rec);
    end;
}

