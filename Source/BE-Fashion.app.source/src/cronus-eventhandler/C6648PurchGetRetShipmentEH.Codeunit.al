/// <summary>
/// Codeunit contains event subscribers for codeunit 6648 "Purch.-Get Return Shipments".
/// </summary>
codeunit 5407895 C_6648_PurchGetRetShipment_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Return Shipments", 'OnRunOnAfterSetReturnShptLineFilters', '', false, false)]
    local procedure OnRunOnAfterSetReturnShptLineFilters_FN(var ReturnShipmentLine: Record "Return Shipment Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchGetRetShipFunction_LC: Codeunit "Purch.-Get Ret. Ship. Function";
    begin
        // beterna SKe 18.07.2019
        // FN-Währungsfeld filtern
        PurchGetRetShipFunction_LC.SetFNFilters(ReturnShipmentLine, PurchaseHeader);
    end;
}

