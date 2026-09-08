/// <summary>
/// Codeunit contains event subscribers for codeunit 6648 "Purch.-Get Return Shipments".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407895 "BET FN C6648PurchGetRetShptsEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Return Shipments", OnRunOnAfterSetReturnShptLineFilters, '', false, false)]
    local procedure PurchGetReturnShipments_OnRunOnAfterSetReturnShptLineFilters(var ReturnShipmentLine: Record "Return Shipment Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchGetRetShipFunction_LC: Codeunit "BET FN Purch Get Ret Shpt Func";
    begin
        // [cronus-object-functions] FN-Währungsfeld filtern
        PurchGetRetShipFunction_LC.SetFNFilters(ReturnShipmentLine, PurchaseHeader);
    end;
}

