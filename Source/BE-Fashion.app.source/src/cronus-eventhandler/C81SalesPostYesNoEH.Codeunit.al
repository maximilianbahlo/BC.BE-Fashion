codeunit 5407838 C_81_SalesPostYesNo_EH
{
    // beterna USC 02.02.2018 - Objekt angelegt
    // beterna USC 02.02.2018 - Quellcode aus COD81 ausgelagert
    // beterna CLI 14.03.2019 - Quellcode aus COD81 ausgelagert
    // beterna SKe 17.04.2019 - Anp. OnBeforeConfirmSalesPost_FN().
    // beterna SKe 24.04.2019 - Anp. FN Buchungsaufruf.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", 'OnBeforeConfirmSalesPost', '', false, false)]
    local procedure OnBeforeConfirmSalesPost_FN(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        SalesPostYesNoFunctions_LC: Codeunit "Sales-PostYesNo Functions";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
    begin
        // Fashion IC Intercompany Prüfungen
        ReleaseSalesDocumentFcts_LC.CheckICDoc_FN(SalesHeader); // beterna USC 02.02.2018

        // FN Buchungsaufruf
        SalesPostYesNoFunctions_LC.SalesPostYesNo_FN(SalesHeader, HideDialog, IsHandled);  // beterna SKe 24.04.2019
    end;
}

