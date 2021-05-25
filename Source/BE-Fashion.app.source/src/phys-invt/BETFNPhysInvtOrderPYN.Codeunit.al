codeunit 5079257 "BET FN Phys Invt Order-P YN"
{
    TableNo = "Phys. Invt. Order Header";

    trigger OnRun()
    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
    begin
        PhysInvtOrderHeader.Copy(Rec);

        if Confirm(ConfirmPostQst, false) then begin
            // CODEUNIT.Run(CODEUNIT::"Phys. Invt. Order-Post", PhysInvtOrderHeader);
            // BE-Fashion ...
            Clear(PhysInvtOrderPost);
            PhysInvtOrderPost.SetSuppressCommit(true);
            PhysInvtOrderPost.Run(PhysInvtOrderHeader);
            // ... BE-Fashion
        end;

        Rec := PhysInvtOrderHeader;
    end;

    var
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
        ConfirmPostQst: Label 'Do you want to post the order?';
}
