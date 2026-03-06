namespace BeTerna.Fashion.Inventory.Lot;

using BeTerna.Fashion.Inventory.Lot.Document;

interface "I Default Lot Select"
{
    Access = Public;
    /// <summary>
    /// Shows the default lots for the given variant record and source code.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="SourceCode"></param>
    /// <param name="CollectedDefaultLotHeaders"></param>
    procedure ShowDefaultLots(VariantRecord: Variant; var CollectedDefaultLotHeaders: Record "Default Lot Header")

    /// <summary>
    /// Gets the default lots for the given variant record and source code.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="SourceCode"></param>
    /// <param name="CollectedDefaultLotHeaders"></param>
    procedure GetDefaultLots(VariantRecord: Variant; var CollectedDefaultLotHeaders: Record "Default Lot Header")

    /// <summary>
    /// Checks if default lots exist for the given variant record.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <returns></returns>
    procedure CheckIfDefaultLotsExist(VariantRecord: Variant): Boolean
}
