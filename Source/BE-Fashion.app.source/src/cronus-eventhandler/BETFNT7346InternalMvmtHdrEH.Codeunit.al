/// <summary>
/// Codeunit contains event subscribers for table 7346 "Internal Movement Header".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407780 "BET FN T7346InternalMvmtHdrEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Internal Movement Header", "OnBeforeOpenInternalMovementHeader", '', false, false)]
    local procedure OnBeforeOpenInternalMovementHeader_FN(var InternalMovementHeader: Record "Internal Movement Header"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

