namespace BeTerna.Fashion.Inventory.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

interface "I Item Fast Entry Item Creation"
{
    Access = Public;

    /// <summary>
    /// Check the validity of the data before creating the item
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="TempItemFastEntryColour">the assigned colours</param>
    /// <param name="TempItemFastEntryVariant">the assigned variants</param>
    /// <param name="CreateVendorColour">Specifies whether a vendor colour should be created.</param>
    procedure CheckData(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; CreateVendorColour: Boolean);

    /// <summary>
    /// Creates the item and returns the item number. The procedure does create any variants or prices. If no item is created, the procedure throws an error.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="ItemFastEntryColour">the assigned colours</param>
    /// <returns>the number of the created item</returns>
    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20];

    /// <summary>
    /// creates an assigned colour for the item, creates vendor colours an vendor colours assigned if needed
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="ItemFastEntryColour">the colour</param>
    /// <param name="ItemNo">the item number</param>
    /// <param name="CreateVendorColour">indicates if a vendor colour should be created, the fields for the vendor colour must be filled in this case</param>
    procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean);

    /// <summary>
    /// creates the sizes assigned record for the item/size run combination, if it is not already there
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="ItemFastEntryColour">the assigned colour/size run</param>
    /// <param name="ItemNo">the item number</param>
    procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]);

    /// <summary>
    /// creates an item variant for the item/colour/size combination. If no variant is created, the procedure throws an error.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="ItemFastEntryVariant">the variant</param>
    /// <param name="ItemNo">the item number</param>
    /// <returns>the variant code</returns>
    procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10];

    /// <summary>
    /// creates a GTIN for the item/variant combination, a GTIN must be given, if no GTIN is created, the procedure throws an error
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="ItemFastEntryVariant">the variant</param>
    /// <param name="ItemNo">the item number</param>
    /// <param name="VariantCode">the variant code</param>
    procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]);

    /// <summary>
    /// creates the purchase and sales prices for the item/variant combination, the price lines are created with empty starting and ending dates
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="ItemFastEntryVariant">the variant</param>
    /// <param name="ItemNo">the item number</param>
    /// <param name="VariantCode">the variant code</param>
    procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]);
}