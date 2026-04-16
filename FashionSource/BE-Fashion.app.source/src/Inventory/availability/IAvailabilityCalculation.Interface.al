namespace BeTerna.Fashion.Inventory.Availability;
using BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;

using BeTerna.Fashion.Inventory.Availability.Matrix;
using Microsoft.Sales.Document;

interface "I Availability Calculation"
{
    Access = Public;

    /// <summary>
    /// Sets a filter on the specified field of the temporary availability parameter record.
    /// </summary>
    /// <param name="TempAvailabilityParameter">Temporary record of type Availability Parameter to set the filter on.</param>
    /// <param name="FieldNo">The field number to apply the filter to.</param>
    /// <param name="Value">The value to filter by.</param>
    procedure SetFilter(var TempAvailabilityParameter: Record "Availability Parameter" temporary; FieldNo: Integer; Value: Variant)

    /// <summary>
    /// Opens the assigned document for the given availability document assignment record.
    /// </summary>
    /// <param name="AvailabilityDocumentAssigned">The record containing the assigned document information.</param>
    /// <returns>True if the document was opened successfully; otherwise, false.</returns>
    procedure OpenAssignedDocument(AvailabilityDocumentAssigned: Record "Availability Document Assigned"): Boolean;

    /// <summary>
    /// Handles drill-down actions on a specific quantity field in the availability entry record.
    /// </summary>
    /// <param name="AvailabilityEntry">The availability entry record to drill down on.</param>
    /// <param name="FieldNo">The field number to drill down into.</param>
    /// <returns>True if the drill-down was successful; otherwise, false.</returns>
    procedure AvailabilityEntryOnDrillDownQty(AvailabilityEntry: Record "Availability Entry"; FieldNo: Integer): Boolean;

    /// <summary>
    /// Performs the main availability calculation for the given sales line and parameters, returning results in multiple entry records.
    /// </summary>
    /// <param name="SalesLine">The sales line record for which to calculate availability.</param>
    /// <param name="TempAvailabilityParameter">Temporary record containing calculation parameters.</param>
    /// <param name="AvailabilityEntry_Date">Record to receive calculated availability entries by date.</param>
    /// <param name="AvailabilityEntry_Variant">Record to receive calculated availability entries by variant.</param>
    /// <param name="TempAvailabilityEntry">Temporary record to receive intermediate calculation results.</param>
    /// <param name="AvailabilityApplyEntry">Record to receive applied availability entries.</param>
    procedure Calculate(
        SalesLine: Record "Sales Line";
        TempAvailabilityParameter: Record "Availability Parameter" temporary;
        var AvailabilityEntry_Date: Record "Availability Entry";
        var AvailabilityEntry_Variant: Record "Availability Entry";
        var TempAvailabilityEntry: Record "Availability Entry" temporary;
        var AvailabilityApplyEntry: Record "Availability Apply Entry"
    )
}
