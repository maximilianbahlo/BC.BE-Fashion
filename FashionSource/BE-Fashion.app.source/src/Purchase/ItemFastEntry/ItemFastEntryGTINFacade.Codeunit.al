namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;

codeunit 5079368 "Item Fast Entry GTIN Facade"
{
    Access = Public;

    procedure CreateInternalGTINsForItemFastEntryColourSizeRun(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
    begin
        ItemFastEntryGTINCreationFactory().CreateInternalGTINsForItemFastEntryColourSizeRun(TempItemFastEntryVariant);
    end;

    local procedure ItemFastEntryGTINCreationFactory(): Interface "I Item Fast Entry GTIN Creation"
    var
        ItemFastEntrySetup: Record "Item Fast Entry Setup";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
        exit(ItemFastEntrySetup."Item F. E. GTIN Cr. Type");
    end;
}