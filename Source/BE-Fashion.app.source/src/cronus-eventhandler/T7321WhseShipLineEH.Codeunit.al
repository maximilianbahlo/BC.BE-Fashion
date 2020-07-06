codeunit 5232641 T_7321_WhseShipLine_EH
{
    // beterna KWE 26.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Warehouse Shipment Line"; RunTrigger: Boolean)
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna KWE 26.08.2019
        if RunTrigger then
            WhseShptLineFunctions_LC.OnAfterDelete_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnAfterValidateEvent', 'Qty. to Ship', false, false)]
    local procedure OnAfterValidateQtytoShip(var Rec: Record "Warehouse Shipment Line"; var xRec: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna KWE 26.08.2019
        WhseShptLineFunctions_LC.OnAfterValidateQtytoShip_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnBeforeValidateEvent', 'Qty. to Ship (Base)', false, false)]
    local procedure OnBeforeValidateQtytoShipBase(var Rec: Record "Warehouse Shipment Line"; var xRec: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna KWE 26.08.2019
        WhseShptLineFunctions_LC.OnBeforeValidateQtytoShipBase_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Line", 'OnBeforeValidateEvent', 'Variant Code', false, false)]
    local procedure OnBeforeValidateVariantCode(var Rec: Record "Warehouse Shipment Line"; var xRec: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna KWE 26.08.2019
        WhseShptLineFunctions_LC.OnBeforeValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;
}

