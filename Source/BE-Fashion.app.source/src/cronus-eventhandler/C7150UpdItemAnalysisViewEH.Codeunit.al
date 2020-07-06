codeunit 5407791 C_7150_UpdItemAnalysisView_EH
{
    // beterna CLI 20.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7150 ausgelagert
    // beterna CLI 17.05.19 Subscriber auf Standard-Events aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Update Item Analysis View", 'OnBeforeUpdateAll', '', false, false)]
    local procedure OnBeforeUpdateAll(var IsHandled: Boolean)
    var
        ItemAnalysisFunctions_LC: Codeunit "Item Analysis Functions";
    begin
        // beterna CLI 17.05.19
        ItemAnalysisFunctions_LC.CheckItemAnalysisViewDisabled_FN(IsHandled);
    end;
}

