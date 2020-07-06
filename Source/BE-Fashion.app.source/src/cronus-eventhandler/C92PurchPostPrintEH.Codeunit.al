codeunit 5407765 C_92_PurchPostPrint_EH
{
    // beterna CLI 11.04.19 Objekt angelegt
    // beterna CLI 10.05.19 Subscriber angelegt
    // beterna CLI 13.05.19 - Funktionsaufruf in Fkt. OnBeforeConfirmPost
    //                      - Fkt. OnBeforeGetReport eingefügt
    //                      - Fkt. "OnBeforePrintCrMemo_FN", "OnBeforePrintInvoice_FN", "OnBeforePrintReceive_FN", "OnBeforePrintShip_FN" gelöscht
    // beterna CLI 14.05.19 keine Änderung


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnBeforeConfirmPost', '', false, false)]
    local procedure OnBeforeConfirmPost(var PurchaseHeader: Record "Purchase Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        PurchPostPrintFunctions_LC: Codeunit "Purch-Post Print Functions";
    begin
        // beterna CLI 13.05.19
        PurchPostPrintFunctions_LC.PurchPostPrint_FN(PurchaseHeader, HideDialog, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnBeforeGetReport', '', false, false)]
    local procedure OnBeforeGetReport(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchPostPrintFunctions_LC: Codeunit "Purch-Post Print Functions";
    begin
        // beterna CLI 13.05.19
        PurchPostPrintFunctions_LC.GetReport_FN(PurchaseHeader, IsHandled);
    end;
}

