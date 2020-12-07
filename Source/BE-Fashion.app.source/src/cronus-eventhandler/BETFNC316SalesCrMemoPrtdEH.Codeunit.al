/// <summary>
/// Codeunit contains event subscribers for codeunit 316 "Sales Cr. Memo-Printed".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407856 "BET FN C316SalesCrMemoPrtdEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Cr. Memo-Printed", 'OnBeforeModify', '', false, false)]
    local procedure OnBeforeModify(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        SalesCrMemoHeaderFunctions_LC: Codeunit "BET FN Sales Cr Memo Hdr Funcs";
    begin
        // [cronus-object-functions] Set "Printed" On "Sales Cr. Memo Header".
        SalesCrMemoHeaderFunctions_LC.SetPrintedOnSalesCrMemoHeader(SalesCrMemoHeader);
    end;
}

