/// <summary>
/// Codeunit contains event subscribers for codeunit 6638 "Sales-Get Return Receipts".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407884 C_6638_SalesGetRetReceipts_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Return Receipts", 'OnRunOnAfterSetReturnRcptLineFilters', '', false, false)]
    local procedure OnRunOnAfterSetReturnRcptLineFilters_FN(var ReturnReceiptLine: Record "Return Receipt Line"; SalesHeader: Record "Sales Header")
    var
        SalesGetRetRecFunctions_LC: Codeunit "Sales-Get Ret. Rec. Functions";
    begin
        // [cronus-object-functions] FN-Währungsfeld filtern.
        SalesGetRetRecFunctions_LC.SetFNFilters(ReturnReceiptLine, SalesHeader);
    end;
}

