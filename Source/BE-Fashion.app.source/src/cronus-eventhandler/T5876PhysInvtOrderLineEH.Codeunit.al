/// <summary>
/// Codeunit contains event subscribers for table 5876 "Phys. Invt. Order Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232613 T_5876_PhysInvtOrderLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions]
        PhysInvtOrderLineFunct_LC.OnAfterValidateItemNo(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions]
        PhysInvtOrderLineFunct_LC.OnAfterValidateVariantCode(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions]
        PhysInvtOrderLineFunct_LC.OnAfterValidateLocationCode(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Unit Cost', false, false)]
    local procedure OnAfterValidateUnitCost_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions] Calculate "Cost Amount".
        PhysInvtOrderLineFunct_LC.CalcCostAmount_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Pos. Qty. (Base)', false, false)]
    local procedure OnAfterValidatePosQtyBase_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions] Calculate "Cost Amount".
        PhysInvtOrderLineFunct_LC.CalcCostAmount_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Neg. Qty. (Base)', false, false)]
    local procedure OnAfterValidateNegQtyBase_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions] Calculate "Cost Amount".
        PhysInvtOrderLineFunct_LC.CalcCostAmount_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    local procedure OnAfterCreateDimTableIDs(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; CurrentFieldID: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // [cronus-object-functions]
        PhysInvtOrderLineFunct_LC.OnAfterCreateDimTableIDs(PhysInvtOrderLine, CurrentFieldID, TableID, No);
    end;
}

