/// <summary>
/// Codeunit contains event subscribers for report 5880 "Calc. Phys. Invt. Order Lines".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079271 "BET FN R5880CalcPhyInvtOrdLnEH"
{
    Access = Public;

    // SKe 30.08.2019 - #13509 OnBeforeOnPreDataItemItem_FN(). 

    [EventSubscriber(ObjectType::Report, Report::"Calc. Phys. Invt. Order Lines", OnBeforeOnPreDataItemItem, '', false, false)]
    local procedure OnBeforeOnPreDataItemItem_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; var Item: Record Item)
    var
        BETFNPhysicalInventoryMgt: Codeunit "BET FN Physical Inventory Mgt";
    begin
        // [phys-invt] Check if calculation of lines is allowed
        BETFNPhysicalInventoryMgt.CheckIfPhysInvtLineCalcIsAllowed(PhysInvtOrderHeader);
    end;

}
