/// <summary>
/// Codeunit contains event subscribers for table 7346 "Internal Movement Header".
/// </summary>
codeunit 5407780 T_7346_InternalMovementHead_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Internal Movement Header", 'OnBeforeOpenInternalMovementHeader', '', false, false)]
    local procedure OnBeforeOpenInternalMovementHeader_FN(var InternalMovementHeader: Record "Internal Movement Header"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

