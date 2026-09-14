namespace BeTerna.Fashion.Foundation;

using Microsoft.Sales.History;

codeunit 5581066 "Correct Pstd Sales Inv Funcs"
{
    Access = Internal;

    internal procedure CheckSkipUpdateSalesOrdersFromCrMemo(var IsHandled: Boolean)
    begin
        if not IsHandled then
            IsHandled := GetCrMemoPostingWithoutOrders();
    end;

    internal procedure GetCrMemoPostingWithoutOrders(): Boolean
    var
        FNSetup: Record "BET FN Fashion Setup";
    begin
        FNSetup.SetLoadFields("Disable Cr. Memo with Orders");
        if not FNSetup.Get() then
            Clear(FNSetup);

        exit(FNSetup."Disable Cr. Memo with Orders");
    end;
}