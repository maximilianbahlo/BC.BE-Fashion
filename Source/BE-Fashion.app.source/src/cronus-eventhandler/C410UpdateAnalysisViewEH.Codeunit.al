codeunit 5407750 C_410_UpdateAnalysisView_EH
{
    // beterna CLI 09.05.19 Objekt angelegt, FN-Code aus COD410 ausgelagert
    // beterna CLI 13.08.19 Event angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 410, 'OnBeforeUpdateAll', '', false, false)]
    local procedure OnBeforeUpdateAll_FN(Which: Option "Ledger Entries","Budget Entries",Both; DirectlyFromPosting: Boolean; var AnalysisView: Record "Analysis View"; var IsHandled: Boolean)
    var
        UpdateAnalysisViewFunctions_LC: Codeunit "Update Analysis View Functions";
    begin
        // beterna CLI 13.08.19
        UpdateAnalysisViewFunctions_LC.OnBeforeUpdateAll_FN(IsHandled);
    end;
}

