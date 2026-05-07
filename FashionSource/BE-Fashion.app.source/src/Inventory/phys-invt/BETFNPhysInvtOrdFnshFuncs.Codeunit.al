/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138697 "BET FN Phys Invt OrdFnsh Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Physical Inventory Mgt" = rm,
                      tabledata "Phys. Invt. Order Line" = rm,
                      tabledata Item = r;

    procedure UpdatePhysInventoryManagement(PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
    begin
        // Inventurterminverwaltung aktualisieren
        if PhysInvtOrderHeader_PT."BET FN Crtd By Phys Invt Mgt" then begin
            PhysInventoryManagement_LT.Reset();
            PhysInventoryManagement_LT.SetRange("Document No.", PhysInvtOrderHeader_PT."No.");
            if PhysInventoryManagement_LT.FindFirst() then begin
                PhysInventoryManagement_LT."Phys. Inventory Checked" := true;
                PhysInventoryManagement_LT.Modify();
            end;
        end;
    end;

    procedure CheckPhysInventoryOrderLine(var PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line"; var Item_PT: Record Item; var IsHandled_P: Boolean)
    var
        PhysInvtOrderLine2_LT: Record "Phys. Invt. Order Line";
        ErrorText_L: Text[250];
        ErrorInfo: ErrorInfo;
    begin
        // Allow Phys. Inventory Order Lines without recording --> Code copied and modified from COD5880 "Phys. Invt. Order Finish" Procedure "CheckOrderLine"
        CheckLine_FN(PhysInvtOrderLine_PT);
        Item_PT.Get(PhysInvtOrderLine_PT."Item No.");
        Item_PT.TestField(Blocked, false);

        IsHandled_P := false;
        OnBeforeGetSamePhysInvtOrderLine_FN(PhysInvtOrderLine_PT, PhysInvtOrderHeader_PT, IsHandled_P, PhysInvtOrderLine2_LT);
        if not IsHandled_P then
            if PhysInvtOrderHeader_PT.GetSamePhysInvtOrderLine(
              PhysInvtOrderLine_PT, ErrorText_L, PhysInvtOrderLine2_LT) > 1
            then begin
                ErrorInfo.Message(ErrorText_L);
                Error(ErrorInfo);
            end;
        IsHandled_P := true;
    end;

    local procedure CheckLine_FN(var PhysInvtOrderLine_PT: Record "Phys. Invt. Order Line")
    begin
        // Allow Phys. Inventory Order Lines without recording
        PhysInvtOrderLine_PT.TestField("Item No.");
        PhysInvtOrderLine_PT.TestField("Qty. Exp. Calculated", true);
        PhysInvtOrderLine_PT.TestQtyExpected();

        if PhysInvtOrderLine_PT."On Recording Lines" then
            PhysInvtOrderLine_PT.TestQtyRecorded();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSamePhysInvtOrderLine_FN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; var IsHandled: Boolean; var PhysInvtOrderLine2: Record "Phys. Invt. Order Line")
    begin
    end;

    procedure OnAfterSetFilters(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    begin
        PhysInvtOrderLine.ModifyAll("On Recording Lines", true);
    end;
}

