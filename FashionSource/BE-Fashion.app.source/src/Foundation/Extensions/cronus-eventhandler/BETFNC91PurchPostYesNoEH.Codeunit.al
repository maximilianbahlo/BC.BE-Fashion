/// <summary>
/// Codeunit contains event subscribers for codeunit 91 "Purch.-Post (Yes/No)".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407794 "BET FN C91PurchPostYesNoEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnBeforeConfirmPost, '', false, false)]
    local procedure PurchPostYesNo_OnBeforeConfirmPost(var PurchaseHeader: Record "Purchase Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        PurchPostYesNoFunctions_LC: Codeunit "BET FN Purch Post Yes No Funcs";
    begin
        // [cronus-object-functions] Funktion zum Aufruf von COD 90 "Purch-Post" ohne commit. Ersetzt COD 91 Code().
        PurchPostYesNoFunctions_LC.PurchPostYesNo_FN(PurchaseHeader, HideDialog, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnBeforeRunPreview, '', false, false)]
    local procedure PurchPostYesNo_OnBeforeRunPreview(RecVar: Variant; var Result: Boolean; var IsHandled: Boolean)
    var
        PurchPostYesNoFunctions_LC: Codeunit "BET FN Purch Post Yes No Funcs";
    begin
        // [cronus-object-functions] Buchungsvorschau ohne Commit
        PurchPostYesNoFunctions_LC.OnRunPreview(RecVar, Result, IsHandled);
    end;
}

