/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232546 "BET FN Shipment Method Funcs"
{


    /// <summary>
    /// CheckIfDeleteIsAllowed.
    /// </summary>
    /// <param name="ShipmentMethod_PT">VAR Record "Shipment Method".</param>
    procedure CheckIfDeleteIsAllowed(var ShipmentMethod_PT: Record "Shipment Method")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 07.08.2019
        // Übernommen aus TAB10 OnDelete()
        // Check if Delete is Allowed
        RecRefToCheck_LTR.GetTable(ShipmentMethod_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}

