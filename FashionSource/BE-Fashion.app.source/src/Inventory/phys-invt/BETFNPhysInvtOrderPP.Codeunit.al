/// <summary>
/// [phys-invt]
/// Replaces cronus code unit 5885 "Phys. Invt. Order-Post + Print"
/// - SetSuppressCommit(true)
/// - Commit after posting/before printing
/// </summary>
codeunit 5079256 "BET FN Phys Invt Order-P P"
{
    TableNo = "Phys. Invt. Order Header";
    Access = Public;
    Permissions = tabledata "Phys. Invt. Order Header" = r,
                      tabledata "Pstd. Phys. Invt. Order Hdr" = r;

    trigger OnRun()
    var
        BETFNPhysInvtOrdPostFunc: Codeunit "BET FN Phys Invt Ord Post Func";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        PhysInvtOrderHeader.Copy(Rec);

        if not ConfirmManagement.GetResponse(ConfirmPostQst, false) then
            exit;

        // Codeunit.Run(Codeunit::"Phys. Invt. Order-Post", PhysInvtOrderHeader);
        Clear(BETFNPhysInvtOrdPostFunc);
        BETFNPhysInvtOrdPostFunc.CallPhysInvtOrdPostWithSupressedCommit(PhysInvtOrderHeader);

        OnAfterPostPhysInvtOrder(PhysInvtOrderHeader);
        Commit(); // persist the posted inventory order before printing the posted document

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
        ConfirmPostQst: Label 'Do you want to post and print the order?';

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostPhysInvtOrder(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header");
    begin
    end;
}

