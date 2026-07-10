namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

/// <summary>
/// Defines the contract for item correction document operations.
/// </summary>
interface "Item Correction Document"
{
    Access = Internal;

    /// <summary>
    /// Modifies the item correction entry data based on the item information provided.
    /// </summary>
    /// <param name="CorrectionEntryItem">The item correction entry record to be modified.</param>
    /// <param name="Item">The item record containing the data to be applied.</param>
    /// <returns>True if the modification was successful; otherwise false.</returns>
    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean;
}