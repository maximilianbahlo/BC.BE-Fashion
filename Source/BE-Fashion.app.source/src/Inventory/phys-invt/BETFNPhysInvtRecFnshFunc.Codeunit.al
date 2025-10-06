/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138695 "BET FN Phys Invt Rec Fnsh Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Physical Inventory Mgt" = rm,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Phys. Invt. Order Header" = r,
                      tabledata "Phys. Invt. Record Header" = r;

    procedure UpdatePhysInventoryManagement(PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
    begin
        // Inventurterminverwaltung aktualisieren, wenn alle Inventurerfassungen abgeschlossen sind
        if PhysInventoryOrderHeader_LT.Get(PhysInvtRecordHeader_PT."Order No.") and
               PhysInventoryOrderHeader_LT."BET FN Crtd By Phys Invt Mgt"
            then begin
            PhysInvtRecordingHeader_LT.Reset();
            PhysInvtRecordingHeader_LT.SetRange("Order No.", PhysInvtRecordHeader_PT."Order No.");
            PhysInvtRecordingHeader_LT.SetFilter(Status, '<>%1', PhysInvtRecordingHeader_LT.Status::Finished);


            PhysInventoryManagement_LT.Reset();
            PhysInventoryManagement_LT.SetRange("Document No.", PhysInvtRecordHeader_PT."Order No.");
            if PhysInventoryManagement_LT.FindFirst() then begin
                PhysInventoryManagement_LT."POS Data imported" := PhysInvtRecordingHeader_LT.IsEmpty();
                PhysInventoryManagement_LT.Modify();
            end;
        end;
    end;

    procedure FillFNFieldsInPhysInvtOrderLine(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    var
        Item_LT: Record Item;
    begin
        // FN Felder füllen
        // Check Phys. Invt. Order Line
        CheckPhysInvtOrderLine(PhysInvtOrderLine_PT);
        PhysInvtOrderLine_PT.CalcQtyAndTrackLinesExpected();

        // Neuberechnung der Differenzen, aus CU 5005355 übernommen
        if PhysInvtOrderLine_PT."Qty. Recorded (Base)" - PhysInvtOrderLine_PT."Qty. Expected (Base)" >= 0 then begin
            PhysInvtOrderLine_PT."Entry Type" := PhysInvtOrderLine_PT."Entry Type"::"Positive Adjmt.";
            PhysInvtOrderLine_PT."Quantity (Base)" :=
              PhysInvtOrderLine_PT."Qty. Recorded (Base)" - PhysInvtOrderLine_PT."Qty. Expected (Base)";
            PhysInvtOrderLine_PT."Without Difference" := PhysInvtOrderLine_PT."Quantity (Base)" = 0;
        end else begin
            PhysInvtOrderLine_PT."Entry Type" := PhysInvtOrderLine_PT."Entry Type"::"Negative Adjmt.";
            PhysInvtOrderLine_PT."Quantity (Base)" :=
              PhysInvtOrderLine_PT."Qty. Expected (Base)" - PhysInvtOrderLine_PT."Qty. Recorded (Base)";
        end;

        if not PhysInvtOrderLine_PT.EmptyLine() then begin
            Item_LT.Get(PhysInvtOrderLine_PT."Item No.");
            if Item_LT.Type = Item_LT.Type::Inventory then
                PhysInvtOrderLine_PT.CalcCosts();
        end;

        PhysInvtOrderLine_PT."Pos. Qty. (Base)" := 0;
        PhysInvtOrderLine_PT."Neg. Qty. (Base)" := 0;

        if not PhysInvtOrderLine_PT."Use Item Tracking" then
            if PhysInvtOrderLine_PT."Entry Type" = PhysInvtOrderLine_PT."Entry Type"::"Positive Adjmt." then
                PhysInvtOrderLine_PT."Pos. Qty. (Base)" := PhysInvtOrderLine_PT."Quantity (Base)"
            else
                PhysInvtOrderLine_PT."Neg. Qty. (Base)" := PhysInvtOrderLine_PT."Quantity (Base)";
    end;

    procedure CheckPhysInvtOrderLine(PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        ItemVariant: Record "Item Variant";
        IsHandled: Boolean;
    begin
        // The inventory order does not have a release function, so there may be invalid values in the lines.
        // For this reason, everything that is relevant later in the posting must be checked here.
        // Some of the tests are also included in the posting, but that is too late for the user because the recording would then have to be deleted again
        IsHandled := false;
        OnBeforeCheckFNFieldsOnPhysInvOrderLine(ItemVariant, PhysInvtOrderLine, IsHandled);
        if not IsHandled then
            if PhysInvtOrderLine."BET FN Identification Nos Type" <> PhysInvtOrderLine."BET FN Identification Nos Type"::Default then begin
                PhysInvtOrderLine.TestField("Variant Code");
                PhysInvtOrderLine.TestField("BET FN Colour");
                PhysInvtOrderLine.TestField("BET FN Size Run");
                PhysInvtOrderLine.TestField("BET FN Size");
                ItemVariant.Get(PhysInvtOrderLine."Item No.", PhysInvtOrderLine."Variant Code");
            end;
    end;

    procedure CheckPhysInvtRecordLine(PhysInvtRecordLine: Record "Phys. Invt. Record Line")
    var
        ItemVariant: Record "Item Variant";
        IsHandled: Boolean;
    begin
        // The inventory order does not have a release function, so there may be invalid values in the lines.
        // For this reason, everything that is relevant later in the posting must be checked here.
        // Some of the tests are also included in the posting, but that is too late for the user because the recording would then have to be deleted again
        IsHandled := false;
        OnBeforeCheckFNFields(ItemVariant, PhysInvtRecordLine, IsHandled);
        if not IsHandled then
            if PhysInvtRecordLine."BET FN Identification Nos Type" <> PhysInvtRecordLine."BET FN Identification Nos Type"::Default then begin
                PhysInvtRecordLine.TestField("Variant Code");
                PhysInvtRecordLine.TestField("BET FN Colour");
                PhysInvtRecordLine.TestField("BET FN Size Run");
                PhysInvtRecordLine.TestField("BET FN Size");
                ItemVariant.Get(PhysInvtRecordLine."Item No.", PhysInvtRecordLine."Variant Code");
            end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckFNFields(ItemVariant: Record "Item Variant"; PhysInvtRecordLine: Record "Phys. Invt. Record Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckFNFieldsOnPhysInvOrderLine(ItemVariant: Record "Item Variant"; PhysInventoryOrderLine: Record "Phys. Invt. Order Line"; var IsHandled: Boolean)
    begin
    end;
}

