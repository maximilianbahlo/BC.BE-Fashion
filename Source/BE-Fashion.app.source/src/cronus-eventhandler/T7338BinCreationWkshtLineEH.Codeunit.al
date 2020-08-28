/// <summary>
/// Codeunit contains event subscribers for table 7338 "Bin Creation Worksheet Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407781 T_7338_BinCreationWkshtLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Bin Creation Worksheet Line", 'OnBeforeCheckName', '', false, false)]
    local procedure OnBeforeCheckName(var WkshName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

