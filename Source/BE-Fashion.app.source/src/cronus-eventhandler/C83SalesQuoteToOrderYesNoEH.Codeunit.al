codeunit 5407759 C_83_SalesQuoteToOrderYesNo_EH
{
    // beterna CLI 23.04.19 Objekt angelegt


    trigger OnRun()
    begin
    end;

    local procedure OnBeforeRun(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesQuotetoOrderFunctions_LC: Codeunit "Sales-Quote to Order Functions";
    begin
        // beterna SKe 22.05.2019
        // Ersetzt COD83 "Sales-Quote to Order (Yes/No)" - Aufruf mit Fashion Sales Order
        SalesQuotetoOrderFunctions_LC.SalesQuoteToOrderYesNo_FN(SalesHeader, IsHandled);
    end;
}

