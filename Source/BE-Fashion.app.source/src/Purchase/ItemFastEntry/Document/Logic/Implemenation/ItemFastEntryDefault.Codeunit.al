namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry;

codeunit 5407549 "Item Fast Entry Default" implements "I Item Fast Entry"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateVendorNo(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateItemCategoryCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateItemCategoryCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateVendorItemNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateVendorItemNo(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateUnitCostLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateGrossSalesPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateLabelPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateRetailConsignmentType(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateRetailConsignmentType(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateBrandCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateBrandCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.ValidateCalculationPercent(Rec, xRec, CurrFieldNo);
    end;

    procedure OnInsert(var Rec: Record "Item Fast Entry Item")
    var
        BETFNItFEItemDInt: Codeunit "IFE Item Default";
    begin
        BETFNItFEItemDInt.OnInsert(Rec);
    end;
}