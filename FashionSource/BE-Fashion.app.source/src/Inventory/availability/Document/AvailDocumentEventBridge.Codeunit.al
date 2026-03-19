namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Sales.Document;

/// <summary>
/// Event bridge for availability document calculation extensibility.
/// Provides a centralized event system that allows extending filter logic before CalcSums operations
/// across multiple document implementations (Item Ledger, Sales Orders, Purchase Orders, etc.).
/// 
/// Pattern: Uses Variant-based polymorphic event handling to support different record types
/// through a single event subscriber interface.
/// </summary>
codeunit 5407603 "Avail Document Event Bridge"
{
    Access = Public;

    /// <summary>
    /// Raised before CalcSums is executed on filtered records during availability calculation.
    /// Allows subscribers to add or modify filters on the record before quantity aggregation.
    /// 
    /// SUBSCRIBER IMPLEMENTATION PATTERN:
    /// =====================================
    /// [EventSubscriber(ObjectType::Codeunit, Codeunit::"Avail Document Event Bridge", OnBeforeCalcSums, '', false, false)]
    /// local procedure OnBeforeCalcSums_MyRecordType(AvailabilityEntry: Record "Availability Entry"; var RecordVariant: Variant)
    /// var
    ///     RecordRef: RecordRef;
    ///     MyRecord: Record "My Record Type";
    /// begin
    ///     // Step 1: Validate that RecordVariant contains a record
    ///     if not RecordVariant.IsRecord() then
    ///         exit;
    ///     
    ///     // Step 2: Get RecordRef to check the table type
    ///     RecordRef.GetTable(RecordVariant);
    ///     
    ///     // Step 3: Exit if not the record type you want to handle
    ///     if RecordRef.Number() &lt;&gt; Database::"My Record Type" then
    ///         exit;
    ///     
    ///     // Step 4: Cast to your typed record
    ///     MyRecord := RecordVariant;
    ///     
    ///     // Step 5: Apply your custom filters
    ///     MyRecord.SetRange("My Custom Field", 'SomeValue');
    ///     
    ///     // Step 6: Assign back to RecordVariant to preserve changes
    ///     RecordVariant := MyRecord;
    /// end;
    /// 
    /// SUPPORTED RECORD TYPES (by Database constant):
    /// ================================================
    /// - Database::"Item Ledger Entry"        - Inventory on hand
    /// - Database::"Warehouse Entry"          - Warehouse stock
    /// - Database::"BET FN Advice Line"       - Supplier advice lines
    /// - Database::"Assembly Line"            - Assembly component demand
    /// - Database::"Assembly Header"          - Assembly output supply
    /// - Database::"Prod. Order Component"    - Production component demand
    /// - Database::"Prod. Order Line"         - Production output supply
    /// - Database::"Purchase Line"            - Purchase order supply
    /// - Database::"Sales Line"               - Sales order demand (blocked and unblocked)
    /// - Database::"Transfer Line"            - Transfer orders (shipment and receipt)
    /// 
    /// IMPORTANT NOTES:
    /// ================
    /// - Multiple subscribers can handle different record types safely
    /// - Filters set before this event are preserved in RecordVariant
    /// - Filters you add will be used by the subsequent CalcSums operation
    /// - Always assign back to RecordVariant if you modify the record
    /// - Use RecordRef.Number() to identify the table, never rely on field presence
    /// </summary>
    /// <param name="AvailabilityEntry">The availability entry context for the calculation</param>
    /// <param name="RecordVariant">The record with filters to be used in CalcSums. Check type with RecordRef and modify filters as needed.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry: Record "Availability Entry"; var RecordVariant: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnCalcDocumentDate_OnBeforeDocumentFindSet(SalesLine: Record "Sales Line"; var RecordVariant: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry: Record "Availability Entry"; var RecordVariant: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry: Record "Availability Entry"; var RecordVariant: Variant; var AvailabilityDocumentAssigned: Record "Availability Document Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry: Record "Availability Entry"; var RecordVariant: Variant; var AvailabilityDocumentAssigned: Record "Availability Document Assigned")
    begin
    end;

}