codeunit 5407794 C_91_PurchPostYesNo_EH
{
    // beterna CLI 15.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD91 ausgelagert
    // beterna CLI 13.05.19 Funktionsaufruf in Fkt. "OnBeforeConfirmPost_FN" geändert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", 'OnBeforeConfirmPost', '', false, false)]
    local procedure OnBeforeConfirmPost_FN(var PurchaseHeader: Record "Purchase Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        PurchPostYesNoFunctions_LC: Codeunit "Purch-PostYesNo Functions";
    begin
        // beterna CLI 13.05.19
        PurchPostYesNoFunctions_LC.PurchPostYesNo_FN(PurchaseHeader, HideDialog, IsHandled);
    end;
}

