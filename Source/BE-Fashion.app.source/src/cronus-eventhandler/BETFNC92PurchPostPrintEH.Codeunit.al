/// <summary>
/// Codeunit contains event subscribers for codeunit 92 "Purch.-Post + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407765 "BET FN C92PurchPostPrintEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnBeforeConfirmPost', '', false, false)]
    local procedure OnBeforeConfirmPost(var PurchaseHeader: Record "Purchase Header"; var HideDialog: Boolean; var IsHandled: Boolean)
    var
        PurchPostPrintFunctions_LC: Codeunit "BET FN Purchase Post Prt Funcs";
    begin
        // [cronus-object-functions] FN Funktion zum Aufruf von codeunit 90 "Sales-Post" ohne commit.
        PurchPostPrintFunctions_LC.PurchPostPrint_FN(PurchaseHeader, HideDialog, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnBeforeGetReport', '', false, false)]
    local procedure OnBeforeGetReport(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchPostPrintFunctions_LC: Codeunit "BET FN Purchase Post Prt Funcs";
    begin
        // [cronus-object-functions] Ersetzt codeunit 92 "Purch.-Post + Print" GetReport() zum setzen der Commits vor Belegdruck.
        PurchPostPrintFunctions_LC.GetReport_FN(PurchaseHeader, IsHandled);
    end;
}

