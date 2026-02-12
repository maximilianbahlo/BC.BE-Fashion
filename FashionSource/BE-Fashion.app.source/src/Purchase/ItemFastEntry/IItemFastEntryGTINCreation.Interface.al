namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

interface "I Item Fast Entry GTIN Creation"
{
    Access = Public;

    /// <summary>
    /// creates internal GTINs for the given Item Fast Entry Variant records
    /// </summary>
    /// <param name="TempItemFastEntryVariant">The records to create the GTINs for. GTINs will be created for all records with the same colour/size run combination</param>
    procedure CreateInternalGTINsForItemFastEntryColourSizeRun(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
}