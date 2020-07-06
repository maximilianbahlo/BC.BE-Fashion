codeunit 5407782 T_7326_WhseWorksheetLine_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7326 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Whse. Worksheet Line", 'OnBeforeCheckTemplateName', '', false, false)]
    local procedure OnBeforeCheckTemplateName(var WkshTemplateName: Code[10]; var WkshName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Whse. Worksheet Line", 'OnBeforeCheckWhseEmployee', '', false, false)]
    local procedure OnBeforeCheckWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Whse. Worksheet Line", 'OnBeforeCheckWhseWkshName', '', false, false)]
    local procedure OnBeforeCheckWhseWkshName(var WkshTemplateName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

