/// <summary>
/// Codeunit contains event subscribers for table 7326 "Whse. Worksheet Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407782 T_7326_WhseWorksheetLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Whse. Worksheet Line", 'OnBeforeCheckTemplateName', '', false, false)]
    local procedure OnBeforeCheckTemplateName(var WkshTemplateName: Code[10]; var WkshName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Whse. Worksheet Line", 'OnBeforeCheckWhseEmployee', '', false, false)]
    local procedure OnBeforeCheckWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Whse. Worksheet Line", 'OnBeforeCheckWhseWkshName', '', false, false)]
    local procedure OnBeforeCheckWhseWkshName(var WkshTemplateName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

