/// <summary>
/// Codeunit contains event subscribers for table 7338 "Bin Creation Worksheet Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407781 "BET FN T7338BinCrtnWkshLnEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Bin Creation Worksheet Line", 'OnBeforeCheckName', '', false, false)]
    local procedure OnBeforeCheckName(var WkshName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

