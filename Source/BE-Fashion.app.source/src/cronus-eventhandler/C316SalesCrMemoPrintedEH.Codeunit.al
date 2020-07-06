codeunit 5407856 C_316_SalesCrMemoPrinted_EH
{
    // beterna CLI 27.02.19 Objekt erstellt, Code-Isolierung


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Cr. Memo-Printed", 'OnBeforeModify', '', false, false)]
    local procedure OnBeforeModify(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        SalesCrMemoHeaderFunctions_LC: Codeunit "Sales Cr.Memo Header Functions";
    begin
        // beterna CLI 27.02.19
        SalesCrMemoHeaderFunctions_LC.OnBeforeModifySalesCrMemoHeader(SalesCrMemoHeader);
    end;
}

