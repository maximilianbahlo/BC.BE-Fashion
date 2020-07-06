codeunit 5407781 T_7338_BinCreationWkshtLine_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7338 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Bin Creation Worksheet Line", 'OnBeforeCheckName', '', false, false)]
    local procedure OnBeforeCheckName(var WkshName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

