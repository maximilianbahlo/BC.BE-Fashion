codeunit 5407785 T_7316_WhseReceiptHeader_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7316 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna KWE 27.08.2019 - "OnBeforeDelete", "OnAfterValidateLocationCode" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Warehouse Receipt Header"; RunTrigger: Boolean)
    var
        WarehouseReceiptHeaderFunc_LC: Codeunit "Warehouse Receipt Header Func.";
    begin
        // beterna KWE 27.08.2019
        if RunTrigger then
            WarehouseReceiptHeaderFunc_LC.OnBeforeDelete_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode(var Rec: Record "Warehouse Receipt Header"; var xRec: Record "Warehouse Receipt Header"; CurrFieldNo: Integer)
    var
        WarehouseReceiptHeaderFunc_LC: Codeunit "Warehouse Receipt Header Func.";
    begin
        // beterna KWE 27.08.2019
        WarehouseReceiptHeaderFunc_LC.OnAfterValidateLocationCode_FN(Rec, xRec, CurrFieldNo);
    end;
}

