codeunit 5407780 T_7346_InternalMovementHead_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7346 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Internal Movement Header", 'OnBeforeOpenInternalMovementHeader', '', false, false)]
    local procedure OnBeforeOpenInternalMovementHeader_FN(var InternalMovementHeader: Record "Internal Movement Header"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

