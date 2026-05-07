namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Sales.Document;

/// <summary>
/// Event bridge for availability document calculation extensibility.
/// Provides a centralized event system that allows extending filter logic before CalcSums operations
/// across multiple document implementations (Item Ledger, Sales Orders, Purchase Orders, etc.).
/// 
/// Pattern: Uses Variant-based polymorphic event handling to support different record types
/// through a single event subscriber interface.
/// </summary>
codeunit 5407619 "Fash Avail Calc Event Bridge"
{
    Access = Public;

    /// <summary>
    /// Raised before CalcSums is executed on filtered records during availability calculation.
    /// Allows subscribers to add or modify filters on the record
    /// </summary>
    /// <param name="AvailabilityEntry">Availability entry used as calculation context.</param>
    /// <param name="LocationCode">Location code used for filtering.</param>
    /// <param name="CompanyName">Company name used for cross-company calculation.</param>
    /// <param name="PositiveAdjustment">Specifies whether positive adjustments are being calculated.</param>
    /// <param name="ItemJournalLine">Item journal line record that can be filtered by subscribers.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnGetItemJournalLineQty_OnBeforeCalcSums(AvailabilityEntry: Record "Availability Entry"; LocationCode: Code[10]; CompanyName: Text[30]; PositiveAdjustment: Boolean; var ItemJournalLine: Record "Item Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnCreateVariantBuffer_OnBeforeFindset(SalesLine: Record "Sales Line"; var ItemVariant: Record "Item Variant")
    begin
    end;
}