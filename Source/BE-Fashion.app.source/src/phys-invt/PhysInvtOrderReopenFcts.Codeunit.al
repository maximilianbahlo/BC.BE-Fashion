/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138698 "Phys. Invt. Order-Reopen Fcts."
{
    // beterna SKe 19.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure UpdatePhysInventoryManagement(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        PhysInventoryManagement_LT: Record "Phys. Inventory Management";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren
        if PhysInvtOrderHeader_PT."Created by Phys. Inv. Mgt." then begin
            PhysInventoryManagement_LT.Reset();
            PhysInventoryManagement_LT.SetRange("Document No.", PhysInvtOrderHeader_PT."No.");
            if PhysInventoryManagement_LT.FindFirst() then begin
                PhysInventoryManagement_LT."Phys. Inventory Checked" := false;
                PhysInventoryManagement_LT.Modify();
            end;
        end;
    end;
}

