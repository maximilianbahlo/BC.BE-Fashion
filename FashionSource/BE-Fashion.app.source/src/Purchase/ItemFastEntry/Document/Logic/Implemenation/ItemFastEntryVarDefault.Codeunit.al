namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry;

codeunit 5079293 "Item Fast Entry Var Default" implements "I Item Fast Entry Variant"
{
    Access = Public;

    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        BETFNItFEVarDInt: Codeunit "IFE Variant Default";
    begin
        BETFNItFEVarDInt.ValidateUnitCostLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        BETFNItFEVarDInt: Codeunit "IFE Variant Default";
    begin
        BETFNItFEVarDInt.ValidateGrossSalesPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        BETFNItFEVarDInt: Codeunit "IFE Variant Default";
    begin
        BETFNItFEVarDInt.ValidateLabelPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        BETFNItFEVarDInt: Codeunit "IFE Variant Default";
    begin
        BETFNItFEVarDInt.ValidateCalculationPercent(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateGTIN(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        BETFNItFEVarDInt: Codeunit "IFE Variant Default";
    begin
        BETFNItFEVarDInt.ValidateGTIN(Rec, xRec, CurrFieldNo);
    end;
}