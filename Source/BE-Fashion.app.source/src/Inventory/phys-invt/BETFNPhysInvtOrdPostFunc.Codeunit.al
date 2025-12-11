/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138699 "BET FN Phys Invt Ord Post Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Physical Inventory Mgt" = rm,
                      tabledata "Pstd. Phys. Invt. Order Line" = r,
                      tabledata "Pstd. Phys. Invt. Order Hdr" = rm;

    procedure UpdatePhysInventoryManagement(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
    begin
        // Inventurterminverwaltung aktualisieren
        if PhysInvtOrderHeader_PT."BET FN Crtd By Phys Invt Mgt" then begin
            PhysInventoryManagement_LT.Reset();
            PhysInventoryManagement_LT.SetRange("Document No.", PstdPhysInvtOrderHdr_PT."Pre-Assigned No.");
            if PhysInventoryManagement_LT.FindSet() then begin
                PhysInventoryManagement_LT."Phys. Inventory Posted" := true;
                PhysInventoryManagement_LT."Posted Document No." := PstdPhysInvtOrderHdr_PT."No.";
                PhysInventoryManagement_LT.Modify();
                PhysInventoryMgt_LC.ArchivePhysInventoryDate(PhysInventoryManagement_LT);
            end;
        end;
    end;

    procedure CalcDifferenceValue(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr")
    var
        PstPhysInvOrderLine_LT: Record "Pstd. Phys. Invt. Order Line";
    begin
        // Differenzbetrag berechnen
        PstPhysInvOrderLine_LT.Reset();
        PstPhysInvOrderLine_LT.SetRange("Document No.", PstdPhysInvtOrderHdr_PT."No.");
        PstPhysInvOrderLine_LT.CalcSums("BET FN Cost Amount");
        if PstPhysInvOrderLine_LT."BET FN Cost Amount" < 0 then
            PstdPhysInvtOrderHdr_PT."BET FN Difference Value" := Abs(PstPhysInvOrderLine_LT."BET FN Cost Amount")
        else
            PstdPhysInvtOrderHdr_PT."BET FN Difference Value" := 0;
        PstdPhysInvtOrderHdr_PT.Modify();
    end;

    procedure FillFNFieldsOnItemJnlPostLine(var ItemJournalLine: Record "Item Journal Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
    begin
        // Fill additional FN fields
        ItemJournalLine."BET FN Gross Sales Price LCY" := PhysInvtOrderLine."BET FN Gross Sales Price LCY";
        ItemJournalLine."BET FN Valuation Price" := ItemJournalLine."BET FN Gross Sales Price LCY";
        ItemJournalLine."BET FN Retail Consignment Type" := PhysInvtOrderLine."BET FN Retail Consignment Type";
    end;

    [Obsolete('#47126 Pending removal - not needed, no references (29.1)', '27.1')]
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        NoSuppressCommitErr: Label 'The physical inventory order posting codeunit must be called with SuppressCommit set to true.';
    begin
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

    procedure CallPhysInvtOrdPostWithSupressedCommit(var PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
    begin
        PhysInvtOrderPost.Run(PhysInvtOrderHeader_PT);
    end;

}

