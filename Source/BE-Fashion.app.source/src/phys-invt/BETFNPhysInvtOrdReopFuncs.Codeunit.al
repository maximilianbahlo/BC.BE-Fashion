/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138698 "BET FN Phys Invt OrdReop Funcs"
{
    // beterna SKe 19.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    procedure UpdatePhysInventoryManagement(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren
        if PhysInvtOrderHeader_PT."BET FN Crtd By Phys Invt Mgt" then begin
            PhysInventoryManagement_LT.Reset();
            PhysInventoryManagement_LT.SetRange("Document No.", PhysInvtOrderHeader_PT."No.");
            if PhysInventoryManagement_LT.FindFirst() then begin
                PhysInventoryManagement_LT."Phys. Inventory Checked" := false;
                PhysInventoryManagement_LT.Modify();
            end;
        end;
    end;

    procedure CheckOnRecordingLines(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
    begin
        if not PhysInvtOrderLine."On Recording Lines" then
            exit;

        PhysInvtRecordLine.Reset();
        PhysInvtRecordLine.SetCurrentKey("Order No.", "Order Line No.");
        PhysInvtRecordLine.SetRange("Order No.", PhysInvtOrderLine."Document No.");
        PhysInvtRecordLine.SetRange("Order Line No.", PhysInvtOrderLine."Line No.");

        PhysInvtOrderLine."On Recording Lines" := not PhysInvtRecordLine.IsEmpty();
    end;

}

