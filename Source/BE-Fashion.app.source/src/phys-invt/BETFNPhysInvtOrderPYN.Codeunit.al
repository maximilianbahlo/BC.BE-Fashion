codeunit 5079257 "BET FN Phys Invt Order-P YN"
{
    TableNo = "Phys. Invt. Order Header";

    trigger OnRun()
    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        BETFNPhysInvtOrdPostFunc: Codeunit "BET FN Phys Invt Ord Post Func";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        PhysInvtOrderHeader.Copy(Rec);

        if ConfirmManagement.GetResponse(ConfirmPostQst, false) then begin
            // Codeunit.Run(Codeunit::"Phys. Invt. Order-Post", PhysInvtOrderHeader);
            // BE-terna Fashion ...
            Clear(BETFNPhysInvtOrdPostFunc);
            BETFNPhysInvtOrdPostFunc.CallPhysInvtOrdPostWithSupressedCommit(PhysInvtOrderHeader);
            // ... BE-terna Fashion
        end;

        Rec := PhysInvtOrderHeader;
    end;

    var
        ConfirmPostQst: Label 'Do you want to post the order?';
}
