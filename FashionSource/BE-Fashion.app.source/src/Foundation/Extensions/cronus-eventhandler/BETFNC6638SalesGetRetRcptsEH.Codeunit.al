/// <summary>
/// Codeunit contains event subscribers for codeunit 6638 "Sales-Get Return Receipts".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407884 "BET FN C6638SalesGetRetRcptsEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Return Receipts", OnRunOnAfterSetReturnRcptLineFilters, '', false, false)]
    local procedure SalesGetReturnReceipts_OnRunOnAfterSetReturnRcptLineFilters(var ReturnReceiptLine: Record "Return Receipt Line"; SalesHeader: Record "Sales Header")
    var
        SalesGetRetRecFunctions_LC: Codeunit "BET FN Sales Get RetRcpt Funcs";
    begin
        // [cronus-object-functions] FN-Währungsfeld filtern.
        SalesGetRetRecFunctions_LC.SetFNFilters(ReturnReceiptLine, SalesHeader);
    end;
}

