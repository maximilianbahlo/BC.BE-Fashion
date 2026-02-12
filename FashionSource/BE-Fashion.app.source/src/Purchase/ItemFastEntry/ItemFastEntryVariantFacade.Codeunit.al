namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;

codeunit 5079324 "Item Fast Entry Variant Facade"
{
    Access = Public;

    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    begin
        ItemFastEntryVariantFactory().ValidateUnitCostLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    begin
        ItemFastEntryVariantFactory().ValidateGrossSalesPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    begin
        ItemFastEntryVariantFactory().ValidateLabelPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateGTIN(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    begin
        ItemFastEntryVariantFactory().ValidateGTIN(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    begin
        ItemFastEntryVariantFactory().ValidateCalculationPercent(Rec, xRec, CurrFieldNo);
    end;

    local procedure ItemFastEntryVariantFactory(): Interface "I Item Fast Entry Variant"
    var
        ItemFastEntrySetup: Record "Item Fast Entry Setup";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
        exit(ItemFastEntrySetup."Item Fast Entry Item Type");
    end;
}