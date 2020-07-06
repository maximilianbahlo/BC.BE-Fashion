codeunit 5407743 C_915_AssemblyInfoPaneMgt_EH
{
    // beterna CLI 17.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD915 in COD5079455 ausgelagert
    // beterna CLI 16.07.19 Subscriber auf Standard-Event aus zukünftigem Update umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Info-Pane Management", 'OnBeforeLookupItem', '', false, false)]
    local procedure OnBeforeLookupItem_FN(AssemblyLine: Record "Assembly Line"; var IsHandled: Boolean)
    var
        AssemblyInfoPaneMgtFunctions_LC: Codeunit "AssemblyInfoPaneMgt. Functions";
    begin
        // beterna CLI 16.07.19
        AssemblyInfoPaneMgtFunctions_LC.LookupItem_FN(AssemblyLine, IsHandled);
    end;
}

