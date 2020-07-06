codeunit 5407884 C_6638_SalesGetRetReceipts_EH
{
    // beterna SKe 18.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Return Receipts", 'OnRunOnAfterSetReturnRcptLineFilters', '', false, false)]
    local procedure OnRunOnAfterSetReturnRcptLineFilters_FN(var ReturnReceiptLine: Record "Return Receipt Line"; SalesHeader: Record "Sales Header")
    var
        SalesGetRetRecFunctions_LC: Codeunit "Sales-Get Ret. Rec. Functions";
    begin
        // beterna SKe 18.07.2019
        // FN-Währungsfeld filtern
        SalesGetRetRecFunctions_LC.SetFNFilters(ReturnReceiptLine, SalesHeader);
    end;
}

