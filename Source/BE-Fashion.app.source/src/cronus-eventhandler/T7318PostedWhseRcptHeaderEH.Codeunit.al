codeunit 5407784 T_7318_PostedWhseRcptHeader_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7318 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna KWE 27.08.2019 - "OnInsertOnBeforeTestfieldWhseReceiptNos_FN" angelegt
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Receipt Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Receipt Header", 'OnInsertOnBeforeTestWhseReceiptNos', '', false, false)]
    local procedure OnInsertOnBeforeTestWhseReceiptNos(WarehouseSetup: Record "Warehouse Setup"; var IsHandled: Boolean)
    var
        PostedWhseRcptHeaderFcts_LC: Codeunit "Posted Whse Rcpt Header Fcts.";
    begin
        // beterna KWE 27.08.2019
        PostedWhseRcptHeaderFcts_LC.OnInsertOnBeforeTestWhseReceiptNos_FN(WarehouseSetup, IsHandled);
    end;
}

