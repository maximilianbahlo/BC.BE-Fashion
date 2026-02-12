namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

interface "I Item Fast Entry"
{
    Access = Public;

    /// <summary>
    /// Validates the Vendor No. field.
    /// </summary>
    /// <param name="Rec">the Record</param>
    /// <param name="xRec">the original Record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Item Category Code field.
    /// </summary>
    /// <param name="Rec">the Record</param>
    /// <param name="xRec">the original Record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateItemCategoryCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Vendor Item No. field.
    /// </summary>
    /// <param name="Rec">the Record</param>
    /// <param name="xRec">the original Record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateVendorItemNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Unit Cost LCY field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the original record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Gross Sales Price LCY field.
    /// </summary>
    /// <param name="Rec">the Record</param>
    /// <param name="xRec">the original record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Label Price LCY field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the original record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Retail Consignment Type field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the original record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateRetailConsignmentType(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Brand Code field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the original record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateBrandCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// Validates the Calculation Percent field.
    /// </summary>
    /// <param name="Rec">the record</param>
    /// <param name="xRec">the original record</param>
    /// <param name="CurrFieldNo">the currfieldNo value</param>
    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer);

    /// <summary>
    /// called when a new record is inserted with RunTrigger = true
    /// </summary>
    /// <param name="Rec">the record</param>
    procedure OnInsert(var Rec: Record "Item Fast Entry Item");
}