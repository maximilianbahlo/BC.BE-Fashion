codeunit 5407807 T_7320_WhseShptHeader_EH
{
    // beterna CLI 21.03.19 FN-Code aus TAB7320 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna CLI 23.08.19 Code-Isolierung: FN-Code aus TAB7320 "Warehouse Shipment Header" in COD5079426 "Whse. Shpmt. Header Functions" ausgelagert
    // beterna KWE 26.08.2019 - "OnAfterValidateShippingAgentCode", "OnBeforeValidateShippingAgentServiceCode",
    //                          "OnAfterDelete" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnAfterValidateEvent', 'Customer Block Reason Code', false, false)]
    local procedure OnAfterValidateWhseShptBlockReason_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
    begin
        CustomerBlockReasonMgt_LC.OnAfterValidateWhseShptBlockReason_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna CLI 23.08.19
        WhseShpmtHeaderFunctions_LC.OnAfterValidateLocationCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnAfterValidateEvent', 'Assigned User ID', false, false)]
    local procedure OnAfterValidateAssignedUserID_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna CLI 23.08.19
        WhseShpmtHeaderFunctions_LC.OnAfterValidateAssignedUserID_FN(Rec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnAfterValidateEvent', 'Shipping Agent Code', false, false)]
    local procedure OnAfterValidateShippingAgentCode(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna KWE 26.08.2019
        WhseShpmtHeaderFunctions_LC.OnAfterValidateShippingAgentCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnBeforeValidateEvent', 'Shipping Agent Service Code', false, false)]
    local procedure OnBeforeValidateShippingAgentServiceCode(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna KWE 26.08.2019
        WhseShpmtHeaderFunctions_LC.OnBeforeValidateShippingAgentServiceCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Warehouse Shipment Header"; RunTrigger: Boolean)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna KWE 26.08.2019
        if RunTrigger then
            WhseShpmtHeaderFunctions_LC.OnAfterDelete_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Shipment Header"; RunTrigger: Boolean)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna KWE 28.01.2020
        WhseShpmtHeaderFunctions_LC.GetPickingZone_FN(Rec);
    end;
}

