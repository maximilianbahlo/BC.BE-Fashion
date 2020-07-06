codeunit 5407623 C_5885_PhysInvtOrderPostPri_EH
{
    // beterna SKe 22.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post + Print", 'OnAfterPostPhysInvtOrder', '', false, false)]
    local procedure OnAfterPostPhysInvtOrder_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderPPFunctions_LC: Codeunit "Phys. Invt. Order PP Functions";
    begin
        // beterna SKe 23.07.2019
        // Commit nach Buchung setzen
        PhysInvtOrderPPFunctions_LC.SetCommit_FN();
    end;
}

