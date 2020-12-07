/// <summary>
/// Codeunit contains event subscribers for codeunit 5885 "Phys. Invt. Order-Post + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407623 "BET FN C5885PhysInvtOrdPostPEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post + Print", 'OnAfterPostPhysInvtOrder', '', false, false)]
    local procedure OnAfterPostPhysInvtOrder_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderPPFunctions_LC: Codeunit "BET FN Phys Invt Ord PP Funcs";
    begin
        // [cronus-object-functions] Commit nach Buchung setzen.
        PhysInvtOrderPPFunctions_LC.SetCommit_FN();
    end;
}

