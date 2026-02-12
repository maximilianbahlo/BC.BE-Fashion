namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;

codeunit 5407550 "Item Fast Entry Facade"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateVendorNo(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateItemCategoryCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateItemCategoryCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateVendorItemNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateVendorItemNo(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateUnitCostLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateGrossSalesPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateLabelPriceLCY(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateRetailConsignmentType(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateRetailConsignmentType(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateBrandCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateBrandCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    begin
        ItemFastEntryItemFactory().ValidateCalculationPercent(Rec, xRec, CurrFieldNo);
    end;

    procedure OnInsert(var Rec: Record "Item Fast Entry Item")
    begin
        ItemFastEntryItemFactory().OnInsert(Rec);
    end;

    local procedure ItemFastEntryItemFactory(): Interface "I Item Fast Entry"
    var
        ItemFastEntrySetup: Record "Item Fast Entry Setup";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
        exit(ItemFastEntrySetup."Item Fast Entry Item Type");
    end;
}