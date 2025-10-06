namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry;

codeunit 5079339 "ItemFastEntry Create GTIN Def" implements "I Item Fast Entry GTIN Creation"
{
    Access = Public;

    procedure CreateInternalGTINsForItemFastEntryColourSizeRun(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNItFEGTINDInt: Codeunit "IFE Create GTIN Default";
    begin
        BETFNItFEGTINDInt.CreateInternalGTINsForItemFastEntryColourSizeRun(TempItemFastEntryVariant);
    end;
}