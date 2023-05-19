/// <summary>
/// [phys-invt]
/// Replaces cronus codeunit 5885 "Phys. Invt. Order-Post + Print"
/// - SetSuppressCommit(true)
/// - Commit after posting/before printing
/// </summary>
codeunit 5079256 "BET FN Phys Invt Order-P P"
{
    TableNo = "Phys. Invt. Order Header";

    trigger OnRun()
    var
        BETFNPhysInvtOrdPostFunc: Codeunit "BET FN Phys Invt Ord Post Func";
    begin
        PhysInvtOrderHeader.Copy(Rec);

        if not Confirm(ConfirmPostQst, false) then
            exit;

        // Codeunit.Run(Codeunit::"Phys. Invt. Order-Post", PhysInvtOrderHeader);
        // BE-Fashion ...
        Clear(BETFNPhysInvtOrdPostFunc);
        BETFNPhysInvtOrdPostFunc.CallPhysInvtOrdPostWithSupressedCommit(PhysInvtOrderHeader);
        // ... BE-Fashion

        OnAfterPostPhysInvtOrder(PhysInvtOrderHeader);

        // BE-Fashion ... TK 16.10.2016 FN-Ticket 559
        Commit();
        // ... BE-Fashion

        PstdPhysInvtOrderHdr.Init();
        PstdPhysInvtOrderHdr."No." := PhysInvtOrderHeader."Last Posting No.";
        PstdPhysInvtOrderHdr.SetRecFilter();
        DocPrint.PrintPostedInvtOrder(PstdPhysInvtOrderHdr, false);

        Rec := PhysInvtOrderHeader;
    end;

    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PstdPhysInvtOrderHdr: Record "Pstd. Phys. Invt. Order Hdr";
        DocPrint: Codeunit "Document-Print";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
        ConfirmPostQst: Label 'Do you want to post and print the order?';

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostPhysInvtOrder(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header");
    begin
    end;
}

