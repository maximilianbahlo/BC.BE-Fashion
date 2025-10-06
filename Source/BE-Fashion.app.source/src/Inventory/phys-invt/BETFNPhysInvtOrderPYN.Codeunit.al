codeunit 5079257 "BET FN Phys Invt Order-P YN"
{
    TableNo = "Phys. Invt. Order Header";
    Access = Public;
    Permissions = tabledata "Phys. Invt. Order Header" = r;

    trigger OnRun()
    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        BETFNPhysInvtOrdPostFunc: Codeunit "BET FN Phys Invt Ord Post Func";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        PhysInvtOrderHeader.Copy(Rec);

        if ConfirmManagement.GetResponse(ConfirmPostQst, false) then begin
            // Codeunit.Run(Codeunit::"Phys. Invt. Order-Post", PhysInvtOrderHeader);
            Clear(BETFNPhysInvtOrdPostFunc);
            BETFNPhysInvtOrdPostFunc.CallPhysInvtOrdPostWithSupressedCommit(PhysInvtOrderHeader);
        end;

        Rec := PhysInvtOrderHeader;
    end;

    var
        ConfirmPostQst: Label 'Do you want to post the order?';
}
