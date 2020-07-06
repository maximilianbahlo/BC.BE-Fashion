codeunit 5232613 T_5876_PhysInvtOrderLine_EH
{
    // beterna CLI 19.08.19 Objekt angelegt, FN-Code aus TAB5876 "Phys. Invt. Order Line" in COD5138723 "Phys. Invt. Order Line Funct" ausgelagert
    // beterna CLI 21.08.19 FN-Code aus TAB5876 "Phys. Invt. Order Line" in COD5138723 "Phys. Invt. Order Line Funct" ausgelagert
    // beterna KWE 05.09.2019 "OnCreateDim_FN" angelegt
    // beterna KWE 24.09.2019 "OnCreateDim_FN" Event-Subscriber angepasst
    // beterna KWE 06.01.2020 - Events aus bc15cu2 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna CLI 19.08.19
        PhysInvtOrderLineFunct_LC.OnAfterValidateItemNo_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna CLI 19.08.19
        PhysInvtOrderLineFunct_LC.OnAfterValidateVariantCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna CLI 19.08.19
        PhysInvtOrderLineFunct_LC.OnAfterValidateLocationCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Unit Cost', false, false)]
    local procedure OnAfterValidateUnitCost_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna CLI 19.08.19
        PhysInvtOrderLineFunct_LC.OnAfterValidateUnitCost_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Pos. Qty. (Base)', false, false)]
    local procedure OnAfterValidatePosQtyBase_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna CLI 21.08.19
        PhysInvtOrderLineFunct_LC.OnAfterValidatePosQtyBase_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterValidateEvent', 'Neg. Qty. (Base)', false, false)]
    local procedure OnAfterValidateNegQtyBase_FN(var Rec: Record "Phys. Invt. Order Line"; var xRec: Record "Phys. Invt. Order Line"; CurrFieldNo: Integer)
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna CLI 21.08.19
        PhysInvtOrderLineFunct_LC.OnAfterValidatePosQtyBase_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Line", 'OnAfterCreateDimTableIDs', '', false, false)]
    local procedure OnAfterCreateDimTableIDs(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; CurrentFieldID: Integer; var TableID: array[10] of Integer; var No: array[10] of Code[20])
    var
        PhysInvtOrderLineFunct_LC: Codeunit "Phys. Invt. Order Line Funct.";
    begin
        // beterna KWE 05.09.2019
        PhysInvtOrderLineFunct_LC.OnAfterCreateDimTableIDs(PhysInvtOrderLine, CurrentFieldID, TableID, No);
    end;
}

