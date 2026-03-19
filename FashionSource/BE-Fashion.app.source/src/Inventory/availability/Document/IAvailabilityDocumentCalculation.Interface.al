namespace BeTerna.Fashion.Inventory.Availability.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;

interface "I Availability Document Calculation"
{
    Access = Public;

    /// <summary>
    /// Sets the location information for the availability calculation based on the provided sales line and company name.
    /// </summary>
    /// <param name="SalesLine">The sales line record to use for location determination.</param>
    /// <param name="CompanyName">The name of the company for which location information is set.</param>
    /// <returns>A dictionary mapping integer keys to lists of text values representing location information. F.e. the Dictionary can hold  the following informations: Location Codes, Attached to Company Names, Inventory Zone Group Codes</returns>
    procedure CalcLocationInformation(LocationCode: Code[10]; CompanyName: Text[30]): Dictionary of [Integer, List of [Text]]

    /// <summary>
    /// Calculates the document date for the availability entry, considering overdue adjustments and planned availability date.
    /// </summary>
    /// <param name="AvailabilityEntry">The availability entry record to update.</param>
    /// <param name="NextEntryNo">The next entry number to use.</param>
    /// <param name="SalesLine">The sales line record related to the calculation.</param>
    /// <param name="LocationInformationDictionary">Dictionary containing location information.</param>
    /// <param name="DateForOverduePositiveAdjustments">Date for overdue positive adjustments.</param>
    /// <param name="PlanAvailabilityDate">Planned availability date for the document.</param>
    /// <returns>True if the document date was calculated successfully; otherwise, false.</returns>
    procedure CalcDocumentDate(var AvailabilityEntry: Record "Availability Entry";
                               var NextEntryNo: Integer;
                               SalesLine: Record "Sales Line";
                               LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
                               DateForOverduePositiveAdjustments: Date;
                               PlanAvailabilityDate: Date): Boolean

   /// <summary>
   /// Calculates the document quantity for the availability entry within the specified date range and location information.
   /// </summary>
   /// <param name="AvailabilityEntry">The availability entry record to use for calculation.</param>
   /// <param name="LocationInformationDictionary">Dictionary containing location information.</param>
   /// <param name="StartDate">The start date for the quantity calculation.</param>
   /// <param name="EndDate">The end date for the quantity calculation.</param>
   /// <returns>The calculated document quantity as a decimal value.</returns>
   procedure CalcDocumentQty(AvailabilityEntry: Record "Availability Entry";
                             LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
                             StartDate: Date;
                             EndDate: Date): Decimal

    /// <summary>
    /// Sets the document lines for the availability calculation, assigning them to the specified availability document and entry.
    /// </summary>
    /// <param name="AvailabilityDocumentAssigned">The record to assign document lines to.</param>
    /// <param name="NextEntryNo">The next entry number to use.</param>
    /// <param name="AvailabilityEntry">The availability entry record related to the document lines.</param>
    /// <param name="LocationInformationDictionary">Dictionary containing location information.</param>
    procedure GetDocuments(var AvailabilityDocumentAssigned: Record "Availability Document Assigned";
                               var NextEntryNo: Integer;
                               AvailabilityEntry: Record "Availability Entry";
                               LocationInformationDictionary: Dictionary of [Integer, List of [Text]])

    /// <summary>
    /// Opens the page displaying document lines for the provided variant.
    /// </summary>
    /// <param name="Variant">The variant value used to determine which page to open.</param>
    procedure OpenPage(Variant: Variant)
}
