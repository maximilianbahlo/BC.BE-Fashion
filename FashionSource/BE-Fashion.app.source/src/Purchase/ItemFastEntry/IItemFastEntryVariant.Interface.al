namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

interface "I Item Fast Entry Variant"
{
    Access = Public;

    /// <summary>
    /// Validates the Variant Code field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Gross Sales Price LCY field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Label Price LCY field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the GTIN field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateGTIN(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Calculation Percent field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the record</param>
    /// <param name="CurrFieldNo">the current field number</param>
    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer);
}