/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138699 "BET FN Phys Invt Ord Post Func"
{
    // beterna SKe 19.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure UpdatePhysInventoryManagement(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren
        if PhysInvtOrderHeader_PT."BET FN Crtd By Phys Invt Mgt" then begin
            PhysInventoryManagement_LT.Reset();
            PhysInventoryManagement_LT.SetRange("Document No.", PstdPhysInvtOrderHdr_PT."Pre-Assigned No.");
            if PhysInventoryManagement_LT.FindSet() then begin
                PhysInventoryManagement_LT."Phys. Inventory Posted" := true;
                PhysInventoryManagement_LT."Posted Document No." := PstdPhysInvtOrderHdr_PT."No.";  // BEDAV SF 22.04.15
                PhysInventoryManagement_LT.Modify();
                PhysInventoryMgt_LC.ArchivePhysInventoryDate(PhysInventoryManagement_LT);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcDifferenceValue(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; PstdPhysInvtOrderHdr_PT: Record "Pstd. Phys. Invt. Order Hdr")
    var
        PstPhysInvOrderLine_LT: Record "Pstd. Phys. Invt. Order Line";
    begin
        // beterna SKe 19.07.2019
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

    [Scope('OnPrem')]
    procedure FillFNFieldsOnItemJnlPostLine(var ItemJournalLine: Record "Item Journal Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    begin
        // beterna SKe 29.01.2020
        // Fill additional FN fields
        ItemJournalLine.Validate(ItemJournalLine."Item No.");
        ItemJournalLine.Validate(ItemJournalLine."Variant Code");
        ItemJournalLine."BET FN Gross Sales Price LCY" := PhysInvtOrderLine."BET FN Gross Sales Price LCY";
        ItemJournalLine."BET FN Valuation Price" := ItemJournalLine."BET FN Gross Sales Price LCY";
        ItemJournalLine."BET FN Retail Consignment Type" := PhysInvtOrderLine."BET FN Retail Consignment Type";  // Fashion BEDAV CZ 12.02.16			
    end;
}

