namespace BeTerna.Fashion.Inventory.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

interface "I Item Fast Entry Colour"
{
    Access = Public;

    /// <summary>
    /// Validates the Colour Code field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Size From field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    /// <param name="TempItemFastEntryVariant">the temporary variants that may exist for the colour/size run combination</param>
    procedure ValidateSizeFrom(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);

    /// <summary>
    /// Validates the Size To field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    /// <param name="TempItemFastEntryVariant">the temporary variants that may exist for the colour/size run combination</param>
    procedure ValidateSizeTo(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);

    /// <summary>
    /// Validates the Vendor Colour Code field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateVendorColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Vendor Colour Description field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateVendorColourDescription(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer);

    /// <summary>
    /// called when a new record is inserted with RunTrigger = true
    /// </summary>
    /// <param name="Rec">the record</param>
    procedure OnInsert(var Rec: Record "Item Fast Entry Colour");

    /// <summary>
    /// called when a record is deleted with RunTrigger = true
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="TempItemFastEntryVariant">the temporary variants that may exist for the colour/size run combination</param>
    procedure OnDelete(var Rec: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary);
}