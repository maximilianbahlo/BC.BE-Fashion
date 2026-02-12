/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138696 "BET FN Phys Invt Rec Reop Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Physical Inventory Mgt" = rm,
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
    begin
        // FN Felder füllen
        // Neuberechnung der Inventurdifferenzen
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

        if not PhysInvtOrderLine_PT."Use Item Tracking" and (PhysInvtOrderLine_PT."On Recording Lines") then begin
            if PhysInvtOrderLine_PT."Entry Type" = PhysInvtOrderLine_PT."Entry Type"::"Positive Adjmt." then begin
                PhysInvtOrderLine_PT."Pos. Qty. (Base)" := PhysInvtOrderLine_PT."Quantity (Base)";
                PhysInvtOrderLine_PT."Neg. Qty. (Base)" := 0;
            end else begin
                PhysInvtOrderLine_PT."Pos. Qty. (Base)" := 0;
                PhysInvtOrderLine_PT."Neg. Qty. (Base)" := PhysInvtOrderLine_PT."Quantity (Base)";
            end;
        end else begin
            PhysInvtOrderLine_PT."Pos. Qty. (Base)" := 0;
            PhysInvtOrderLine_PT."Neg. Qty. (Base)" := 0;
        end;
    end;
}

