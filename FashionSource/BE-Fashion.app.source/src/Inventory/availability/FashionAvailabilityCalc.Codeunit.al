namespace BeTerna.Fashion.Inventory.Availability;

using BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using BeTerna.Fashion.Inventory.Availability.Matrix;
using BeTerna.Fashion.Manufactoring.ProductPlanning;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Utilities;

codeunit 5232633 "Fashion Availability Calc" implements "I Availability Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Apply Entry" = rd,
        tabledata "Availability Entry" = rimd,
        tabledata "Item Variant" = r;

    var
        AvailCurrentSalesOrder: Codeunit "Avail CurrentSalesOrder";
        AvailabilityDocumentFacade: Codeunit "Availability Document Facade";
        DocumentType: Enum "Avail Doc Document Type";
        LocationDocumentTypeDictionary: Dictionary of [Enum "Avail Doc Document Type", Dictionary of [Integer, List of [Text]]]; // Enum: {Integer; [Text]}

    procedure SetFilter(var TempAvailabilityParameter: Record "Availability Parameter" temporary; FieldNo: Integer; Value: Variant)
    var
        Recordref: RecordRef;
        FieldRef: FieldRef;
    begin
        Recordref.GetTable(TempAvailabilityParameter);
        FieldRef := Recordref.Field(FieldNo);
        FieldRef.Value(Value);
        FieldRef.SetFilter(Value);
        Recordref.SetTable(TempAvailabilityParameter);
    end;

    procedure AvailabilityEntryOnDrillDownQty(AvailabilityEntry: Record "Availability Entry"; FieldNo: Integer): Boolean
    var
        SalesLine: Record "Sales Line";
        TempAvailabilityDocumentAssigned: Record "Availability Document Assigned" temporary;
        PageManagement: Codeunit "Page Management";
        AvailabilityDocumentHelper: Codeunit "Availability Document Helper";
        NextEntryNo: Integer;
    begin
        NextEntryNo := 1;

        // Set location(s) for calculation
        SalesLine."Location Code" := AvailabilityEntry."Location Code";
        AvailabilityDocumentHelper.SetCurrentCompany(SalesLine);

        // 2. Set document lines
        foreach DocumentType in Enum::"Avail Doc Document Type".Ordinals() do begin
            // Set location(s) for calculation
            LocationDocumentTypeDictionary.Add(
                DocumentType,
                AvailabilityDocumentFacade.CalcLocationInformation(
                    DocumentType,
                    SalesLine."Location Code",
                    AvailabilityDocumentHelper.GetCurrentCompany()
                )
            );

            if this.CheckSetDocumentLinesForFieldNo(AvailabilityEntry, FieldNo, DocumentType) then
                AvailabilityDocumentFacade.SetDocumentLines(
                    DocumentType,
                    TempAvailabilityDocumentAssigned,
                    NextEntryNo,
                    AvailabilityEntry,
                    LocationDocumentTypeDictionary.Get(DocumentType)
                );
        end;

        // 3. Open overview
        TempAvailabilityDocumentAssigned.Reset();
        TempAvailabilityDocumentAssigned.SetCurrentKey("Document Type", Date);
        if TempAvailabilityDocumentAssigned.FindFirst() then
            PageManagement.PageRun(TempAvailabilityDocumentAssigned);
    end;

    procedure OpenAssignedDocument(AvailabilityDocumentAssigned: Record "Availability Document Assigned"): Boolean
    begin
        AvailabilityDocumentFacade.OpenPage(AvailabilityDocumentAssigned."Document Type", AvailabilityDocumentAssigned);
    end;

    procedure CalculateAvailabilityDates(var AvailabilityEntryDate: Record "Availability Entry"; SalesLine: Record "Sales Line")
    var
        TempAvailabilityEntryCollectedDate: Record "Availability Entry" temporary;
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailabilityDocumentHelper: Codeunit "Availability Document Helper";
        OutboundWhseHandlingTime: DateFormula;
        DateForOverduePositiveAdjustments: Date;
        PlanAvailabilityDate: Date;
        NextEntryNo: Integer;
        ProductPlanningEntryNo: Integer;
    begin
        // Set company for the availability calculation
        AvailabilityDocumentHelper.SetCurrentCompany(SalesLine);

        NextEntryNo := 1;

        if (SalesLine."Shipment Date" = 0D) or (SalesLine."Shipment Date" < WorkDate()) then
            SalesLine."Shipment Date" := WorkDate();

        // 1. Date for immediate availability
        AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine, WorkDate(), true, false, false, 0, TempAvailabilityEntryCollectedDate, NextEntryNo);

        // 2. Date for overdue receipts --> Include outbound warehouse handling time
        DateForOverduePositiveAdjustments := CalcDate('<+CW-1D>', WorkDate());
        if Format(SalesLine."Outbound Whse. Handling Time") = '' then
            Evaluate(OutboundWhseHandlingTime, '<0D>')
        else
            Evaluate(OutboundWhseHandlingTime, StrSubstNo('-%1', Format(SalesLine."Outbound Whse. Handling Time")));

        DateForOverduePositiveAdjustments := CalcDate(OutboundWhseHandlingTime, DateForOverduePositiveAdjustments);

        if DateForOverduePositiveAdjustments < WorkDate() then
            AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine, CalcDate('<+1W+CW-2D>', WorkDate()), false, true, false, 0, TempAvailabilityEntryCollectedDate, NextEntryNo)
        else
            AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine, CalcDate('<+1D>', WorkDate()), false, true, false, 0, TempAvailabilityEntryCollectedDate, NextEntryNo);

        // 3. Document no. and date for product planning
        this.GetProductPlanning(SalesLine, DateForOverduePositiveAdjustments, PlanAvailabilityDate, ProductPlanningEntryNo);

        if (PlanAvailabilityDate <> 0D) then
            AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine, CalcDate('<+CW-2D>', PlanAvailabilityDate), false, false, true, ProductPlanningEntryNo, TempAvailabilityEntryCollectedDate, NextEntryNo);

        // 4. Consider all receipts that are > the date of the overdue receipts, but possibly also < the date of product planning
        foreach DocumentType in Enum::"Avail Doc Document Type".Ordinals() do
            AvailabilityDocumentFacade.CalcDocumentDate(
                DocumentType,
                TempAvailabilityEntryCollectedDate,
                NextEntryNo,
                SalesLine,
                LocationDocumentTypeDictionary.Get(DocumentType),
                DateForOverduePositiveAdjustments,
                PlanAvailabilityDate
            );

        // 5. Build up final date buffer
        this.InsertAndCleanUpAvailabilityDates(TempAvailabilityEntryCollectedDate, AvailabilityEntryDate);
    end;

    procedure Calculate(
        SalesLine: Record "Sales Line";
        TempAvailabilityParameter: Record "Availability Parameter" temporary;
        var AvailabilityEntry_Date: Record "Availability Entry";
        var AvailabilityEntry_Variant: Record "Availability Entry";
        var TempAvailabilityEntry: Record "Availability Entry" temporary;
        var AvailabilityApplyEntry: Record "Availability Apply Entry"
    )
    var
        Location: Record Location;
        TempAvailabilityEntry_Inventory: Record "Availability Entry" temporary;
        TempAvailabilityEntry_CalculatedValues: Record "Availability Entry" temporary;
        TempAvailabilityEntry_NegativeAvailability: Record "Availability Entry" temporary;
        TempAvailabilityEntry_EarlierAvailability: Record "Availability Entry" temporary;
        TempAvailabilityEntry_LaterAvailability: Record "Availability Entry" temporary;
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailCalcGenFunction: Codeunit "Avail Calc Gen Function";
        AvailabilityDocumentHelper: Codeunit "Availability Document Helper";
        NextEntryNo: Integer;
        InventoryQty: Decimal;
        PosItemJnlLineTransferQty: Decimal;
        NegItemJnlLineTransferQty: Decimal;
        WarehouseShipmentQty: Decimal;
        LocationCodeList: List of [Text];
        AttachedToCompanyList: List of [Text];
        i: Integer;
    begin
        // Set company & Locations for the availability calculation
        AvailabilityDocumentHelper.SetCurrentCompany(SalesLine);

        foreach DocumentType in Enum::"Avail Doc Document Type".Ordinals() do
            // Set location(s) for calculation
            LocationDocumentTypeDictionary.Add(
                DocumentType,
                AvailabilityDocumentFacade.CalcLocationInformation(
                    DocumentType,
                    SalesLine."Location Code",
                    AvailabilityDocumentHelper.GetCurrentCompany()
                )
            );

        CalculateAvailabilityDates(AvailabilityEntry_Date, SalesLine);

        // 2. Create variant buffer for availability
        CreateVariantBuffer(SalesLine, AvailabilityEntry_Variant);

        NextEntryNo := 1;

        TempAvailabilityEntry.Reset();
        if not TempAvailabilityEntry.IsEmpty() then
            TempAvailabilityEntry.DeleteAll();

        AvailabilityEntry_Date.Reset();
        if AvailabilityEntry_Date.FindSet(false) then begin
            // 1. With the date buffer for immediate availability, inventory and goods warehouse shipment quantities are "remembered"
            AvailabilityEntry_Variant.Reset();
            if AvailabilityEntry_Variant.FindSet(false) then
                repeat
                    InventoryQty := 0;
                    PosItemJnlLineTransferQty := 0;
                    NegItemJnlLineTransferQty := 0;
                    WarehouseShipmentQty := 0;

                    // 1.1. Inventory
                    InventoryQty += AvailabilityDocumentFacade.CalcDocumentQty(Enum::"Avail Doc Document Type"::"Item Ledger",
                        AvailabilityEntry_Variant,
                        LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Item Ledger"),
                        0D,
                        0D
                    ) / AvailabilityEntry_Variant."Qty. per Unit of Measure";


                    LocationCodeList := LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Sales Order").Get(Location.FieldNo(Code));
                    AttachedToCompanyList := LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Sales Order").Get(Location.FieldNo("BET FN Attached To Company"));

                    // 1.2. Item journal lines with transfer receipts

                    for i := 1 to LocationCodeList.Count() do begin
                        PosItemJnlLineTransferQty += this.GetItemJournalLineQty(
                            AvailabilityEntry_Variant,
                            CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                            CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")),
                            true
                        ) / AvailabilityEntry_Variant."Qty. per Unit of Measure";

                        // 1.3. Item journal lines with transfer shipments
                        NegItemJnlLineTransferQty += this.GetItemJournalLineQty(
                            AvailabilityEntry_Variant,
                            CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                            CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")),
                            false
                        ) / AvailabilityEntry_Variant."Qty. per Unit of Measure";
                    end;

                    // 1.4. Warehouse shipments
                    LocationCodeList := LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Warehouse Shpmt.").Get(Location.FieldNo(Code));
                    AttachedToCompanyList := LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Warehouse Shpmt.").Get(Location.FieldNo("BET FN Attached To Company"));

                    for i := 1 to LocationCodeList.Count() do
                        WarehouseShipmentQty += AvailCalcGenFunction.GetWarehouseShipmentQty(
                            AvailabilityEntry_Variant,
                            CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                            CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")),
                            0,
                            0,
                            0D,
                            0D
                        ) / AvailabilityEntry_Variant."Qty. per Unit of Measure";

                    // Memory table for first date buffer to handle inventory as well
                    TempAvailabilityEntry_Inventory.Init();
                    TempAvailabilityEntry_Inventory := AvailabilityEntry_Variant;
                    TempAvailabilityEntry_Inventory."Inventory Qty." := InventoryQty + PosItemJnlLineTransferQty - NegItemJnlLineTransferQty;
                    TempAvailabilityEntry_Inventory."Warehouse Shipment Qty" := WarehouseShipmentQty;
                    TempAvailabilityEntry_Inventory.Insert();
                until AvailabilityEntry_Variant.Next() = 0;

            // 2. Handling of each individual date buffer entry / handling of availabilities
            repeat
                AvailabilityEntry_Variant.Reset();
                if AvailabilityEntry_Variant.FindSet(false) then
                    repeat
                        TempAvailabilityEntry_Inventory.Get(AvailabilityEntry_Variant."Entry No.");

                        AvailabilityEntryMgt.InitializeAvailabilityEntry(SalesLine,
                                                                              AvailabilityEntry_Date,
                                                                              AvailabilityEntry_Variant,
                                                                              TempAvailabilityEntry_CalculatedValues);

                        if TempAvailabilityEntry_CalculatedValues."Plan Availability" then
                            TempAvailabilityEntry_CalculatedValues."Product Plan Qty." := TempAvailabilityParameter."Product Planning Quantity"
                        else begin
                            // 2.1. Immediate availability
                            if TempAvailabilityEntry_CalculatedValues."Immediate Availability" then begin
                                TempAvailabilityEntry_CalculatedValues."Inventory Qty." := TempAvailabilityEntry_Inventory."Inventory Qty.";
                                TempAvailabilityEntry_CalculatedValues."Warehouse Shipment Qty" := TempAvailabilityEntry_Inventory."Warehouse Shipment Qty";
                            end else
                                // 2.2. Positive adjustments
                                // All receipts up to the end date of the overdue receipts are included in the overdue receipts
                                if TempAvailabilityEntry_CalculatedValues."Incl. Overdue Pos. Adjmts." then
                                    CalculatePositiveAdjustment(TempAvailabilityEntry_CalculatedValues,
                                                                      0D,
                                                                      TempAvailabilityEntry_CalculatedValues."End Date")
                                else
                                    CalculatePositiveAdjustment(TempAvailabilityEntry_CalculatedValues,
                                                                      TempAvailabilityEntry_CalculatedValues."Start Date",
                                                                      TempAvailabilityEntry_CalculatedValues."End Date");

                            // 2.3. Negative
                            CalculateNegativeAdjustment(TempAvailabilityEntry_CalculatedValues,
                                                              SalesLine,
                                                              TempAvailabilityEntry_CalculatedValues."Start Date",
                                                              TempAvailabilityEntry_CalculatedValues."End Date");
                        end;

                        // 2.4. Write away availability values
                        TempAvailabilityEntry_CalculatedValues."Available Qty. (expected)" := TempAvailabilityEntry_CalculatedValues."Positive Adjmt. Qty." -
                                                                                                  TempAvailabilityEntry_CalculatedValues."Negative Adjmt. Qty.";

                        // The values from TempAvailabilityEntryInventory only need to be taken into account for immediate availability
                        if TempAvailabilityEntry_CalculatedValues."Immediate Availability" then
                            // TODO TJ Dies darf nur passieren, wenn ich keine Lagerplatzverwaltung habe, denn dann ist die WA-Menge bereits in der Inventory Qty. enthalten, andernfalls würde ich die WA-Menge doppelt berücksichtigen
                            TempAvailabilityEntry_CalculatedValues."Available Qty. (expected)" += TempAvailabilityEntry_CalculatedValues."Inventory Qty." -
                                                                                                      TempAvailabilityEntry_CalculatedValues."Warehouse Shipment Qty";

                        if TempAvailabilityEntry_CalculatedValues."Plan Availability" then
                            TempAvailabilityEntry_CalculatedValues."Available Qty. (expected)" += TempAvailabilityEntry_CalculatedValues."Product Plan Qty.";


                        // "Available Qty. (actual)" is initialized with "Available Qty. (expected)"
                        TempAvailabilityEntry_CalculatedValues.Positive := TempAvailabilityEntry_CalculatedValues."Available Qty. (expected)" >= 0;
                        TempAvailabilityEntry_CalculatedValues."Available Qty. (actual)" := TempAvailabilityEntry_CalculatedValues."Available Qty. (expected)";
                        TempAvailabilityEntry_CalculatedValues.Modify();

                        // 2.5. Write the values in the target table and the tables for the further availability calculations (calculation of the "Available Qty. (actual)")
                        AvailabilityEntryMgt.WriteAvailabilityEntry(TempAvailabilityEntry_CalculatedValues, TempAvailabilityEntry, NextEntryNo);
                        AvailabilityEntryMgt.CopyAvailabilityEntry(TempAvailabilityEntry, TempAvailabilityEntry_NegativeAvailability);
                        AvailabilityEntryMgt.CopyAvailabilityEntry(TempAvailabilityEntry, TempAvailabilityEntry_EarlierAvailability);
                        AvailabilityEntryMgt.CopyAvailabilityEntry(TempAvailabilityEntry, TempAvailabilityEntry_LaterAvailability);
                    until AvailabilityEntry_Variant.Next() = 0;
            until AvailabilityEntry_Date.Next() = 0;
        end;

        CalculateAvailability(TempAvailabilityParameter,
                              AvailabilityEntry_Variant,
                              TempAvailabilityEntry_NegativeAvailability,
                              TempAvailabilityEntry_EarlierAvailability,
                              TempAvailabilityEntry_LaterAvailability,
                              TempAvailabilityEntry,
                              AvailabilityApplyEntry);
    end;

    local procedure CalculatePositiveAdjustment(var AvailabilityEntry: Record "Availability Entry"; StartDate: Date; EndDate: Date)
    begin
        // 1. Purchase Orders
        AvailabilityEntry."Purchase Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
                Enum::"Avail Doc Document Type"::"Purchase Order",
                AvailabilityEntry,
                LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Purchase Order"),
                StartDate,
                EndDate
            ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 2. Advices
        AvailabilityEntry."Advice Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::Advice,
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::Advice),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 2. Assembly
        AvailabilityEntry."Production Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Assembly Pos. Adjmt.",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Assembly Pos. Adjmt."),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 3. Production
        AvailabilityEntry."Production Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Production Order",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Production Order"),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 4. Transfer Receipts
        AvailabilityEntry."Production Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Transfer Rcpt.",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Transfer Rcpt."),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        AvailabilityEntry."Positive Adjmt. Qty." := AvailabilityEntry."Purchase Order Qty." +
                                                         AvailabilityEntry."Advice Qty." +
                                                         AvailabilityEntry."Ass. Pos. Adjmt. Qty." +
                                                         AvailabilityEntry."Production Order Qty." +
                                                         AvailabilityEntry."Transfer Rcpt. Qty.";
    end;

    local procedure CalculateNegativeAdjustment(var AvailabilityEntry: Record "Availability Entry"; SalesLine: Record "Sales Line"; StartDate: Date; EndDate: Date)
    begin
        // 1. Sales

        // 1.1. Sales Orders
        AvailabilityEntry."Sales Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Sales Order",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Sales Order"),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 1.2. Block Orders
        AvailabilityEntry."Block Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Block Order",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Block Order"),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 2. Current Sales Order
        AvailabilityEntry."Sales Order Qty. (Current SO)" := AvailCurrentSalesOrder.GetCurrentSalesOrderQty(
            SalesLine,
            AvailabilityEntry,
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 2. Assembly
        AvailabilityEntry."Production Order Comp. Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Assembly Neg. Adjmt.",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Assembly Neg. Adjmt."),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 3. Production Components
        AvailabilityEntry."Production Order Comp. Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Production Order Component",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Production Order Component"),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        // 4. Transfer Shipments
        AvailabilityEntry."Production Order Qty." += AvailabilityDocumentFacade.CalcDocumentQty(
            Enum::"Avail Doc Document Type"::"Transfer Shpmt.",
            AvailabilityEntry,
            LocationDocumentTypeDictionary.Get(Enum::"Avail Doc Document Type"::"Transfer Shpmt."),
            StartDate,
            EndDate
        ) / AvailabilityEntry."Qty. per Unit of Measure";

        AvailabilityEntry."Negative Adjmt. Qty." :=
            AvailabilityEntry."Sales Order Qty."
            + AvailabilityEntry."Block Order Qty."
            + AvailabilityEntry."Ass. Neg. Adjmt. Qty."
            + AvailabilityEntry."Production Order Comp. Qty."
            + AvailabilityEntry."Transfer Shpmt. Qty.";

        // The quantity currently being recorded must be deducted in order to increase availability
        AvailabilityEntry."Negative Adjmt. Qty." -= AvailabilityEntry."Sales Order Qty. (Current SO)";
    end;

    /// <summary>
    /// Attempt to balance the negative calculated availabilities with availabilities from earlier or later calendar weeks
    /// Calculation of actual availability
    /// AvailabilityEntry_Variant --> To scroll through and filter the items
    /// AvailabilityEntry_NegativeAvailability --> to view the negative availabilities
    /// AvailabilityEntry_EarlierAvailability --> for backward analysis of whether availabilities could be covered by historical values
    /// AvailabilityEntry_LaterAvailability --> for forward analysis of whether availabilities could be covered by future values
    /// AvailabilityEntry_FinalAvailability --> final entry table
    /// </summary>
    /// <param name="TempAvailabilityParameter"></param>
    /// <param name="AvailabilityEntry_Variant"></param>
    /// <param name="AvailabilityEntry_NegativeAvailability"></param>
    /// <param name="AvailabilityEntry_EarlierAvailability"></param>
    /// <param name="AvailabilityEntry_LaterAvailability"></param>
    /// <param name="AvailabilityEntry_FinalAvailability"></param>
    /// <param name="AvailabilityApplyEntry">Apply entries collected during the availability calculation.</param>
    local procedure CalculateAvailability(var TempAvailabilityParameter: Record "Availability Parameter" temporary;
                                                var AvailabilityEntry_Variant: Record "Availability Entry";
                                                var AvailabilityEntry_NegativeAvailability: Record "Availability Entry";
                                                var AvailabilityEntry_EarlierAvailability: Record "Availability Entry";
                                                var AvailabilityEntry_LaterAvailability: Record "Availability Entry";
                                                var AvailabilityEntry_FinalAvailability: Record "Availability Entry";
                                                var AvailabilityApplyEntry: Record "Availability Apply Entry")
    var
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        FinalAvailabilityQty: Decimal;
        EarlierAvailabilityQty: Decimal;
        LaterAvailabilityQty: Decimal;
        NextEntryNo: Integer;
    begin
        if TempAvailabilityParameter."Do Not Handle Neg. Avail." then
            exit;

        AvailabilityApplyEntry.Reset();
        if not AvailabilityApplyEntry.IsEmpty() then
            AvailabilityApplyEntry.DeleteAll();

        NextEntryNo := 1;

        AvailabilityEntry_Variant.Reset();
        AvailabilityEntry_Variant.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence");
        if AvailabilityEntry_Variant.FindSet() then
            repeat
                AvailabilityEntry_NegativeAvailability.Reset();
                AvailabilityEntry_NegativeAvailability.SetCurrentKey("Item No.", "Variant Code", Date);
                AvailabilityEntry_NegativeAvailability.SetRange("Item No.", AvailabilityEntry_Variant."Item No.");
                AvailabilityEntry_NegativeAvailability.SetRange("Variant Code", AvailabilityEntry_Variant."Variant Code");
                AvailabilityEntry_NegativeAvailability.SetFilter("Available Qty. (expected)", '<0');
                if AvailabilityEntry_NegativeAvailability.FindSet() then
                    repeat
                        FinalAvailabilityQty := AvailabilityEntry_NegativeAvailability."Available Qty. (expected)"; // diese Menge wird Stück für Stück abgetragen

                        // 1. Trial of previously available quantities
                        AvailabilityEntry_EarlierAvailability.Reset();
                        AvailabilityEntry_EarlierAvailability.SetCurrentKey("Item No.", "Variant Code", Date);
                        AvailabilityEntry_EarlierAvailability.SetRange("Item No.", AvailabilityEntry_NegativeAvailability."Item No.");
                        AvailabilityEntry_EarlierAvailability.SetRange("Variant Code", AvailabilityEntry_NegativeAvailability."Variant Code");
                        AvailabilityEntry_EarlierAvailability.SetRange(Date, 0D, CalcDate('<-1D>', AvailabilityEntry_NegativeAvailability.Date));
                        AvailabilityEntry_EarlierAvailability.SetFilter("Available Qty. (actual)", '>0');
                        if AvailabilityEntry_EarlierAvailability.Find('+') then
                            repeat
                                EarlierAvailabilityQty := AvailabilityEntry_EarlierAvailability."Available Qty. (actual)";

                                if TempAvailabilityParameter."Use Avail. Apply Entries" then
                                    AvailabilityEntryMgt.CreateAvailabilityApplicationEntry(AvailabilityEntry_NegativeAvailability,
                                                                                                 AvailabilityEntry_EarlierAvailability,
                                                                                                 FinalAvailabilityQty,
                                                                                                 EarlierAvailabilityQty,
                                                                                                 AvailabilityApplyEntry,
                                                                                                 NextEntryNo);

                                if EarlierAvailabilityQty + FinalAvailabilityQty > 0 then begin
                                    EarlierAvailabilityQty := EarlierAvailabilityQty + FinalAvailabilityQty;
                                    FinalAvailabilityQty := 0;
                                end else begin
                                    FinalAvailabilityQty := EarlierAvailabilityQty + FinalAvailabilityQty;
                                    EarlierAvailabilityQty := 0;
                                end;

                                // Update check table for previous availabilities with the calculated "before" value for further/subsequent runs
                                AvailabilityEntry_EarlierAvailability.Validate("Available Qty. (actual)", EarlierAvailabilityQty);
                                AvailabilityEntry_EarlierAvailability.Modify();

                                // Update check table for subsequent availabilities with the calculated "before" value for further/subsequent runs
                                AvailabilityEntry_LaterAvailability.Get(AvailabilityEntry_EarlierAvailability."Entry No.");
                                AvailabilityEntry_LaterAvailability.Validate("Available Qty. (actual)", EarlierAvailabilityQty);
                                AvailabilityEntry_LaterAvailability.Modify();

                                // Update the target table with the calculated "before" value and the residual value
                                // For entry on which the negative availability occurs
                                AvailabilityEntry_FinalAvailability.Get(AvailabilityEntry_NegativeAvailability."Entry No.");
                                AvailabilityEntry_FinalAvailability.Validate("Available Qty. (actual)", FinalAvailabilityQty);
                                AvailabilityEntry_FinalAvailability.Applied := true;
                                AvailabilityEntry_FinalAvailability.Modify();

                                // For entry for which the new "before" value occurs
                                AvailabilityEntry_FinalAvailability.Get(AvailabilityEntry_EarlierAvailability."Entry No.");
                                AvailabilityEntry_FinalAvailability.Validate("Available Qty. (actual)", EarlierAvailabilityQty);
                                AvailabilityEntry_FinalAvailability.Applied := true;
                                AvailabilityEntry_FinalAvailability.Modify();
                            until (AvailabilityEntry_EarlierAvailability.Next(-1) = 0) or (FinalAvailabilityQty = 0);


                        // 2. Trial on quantities available later
                        if FinalAvailabilityQty < 0 then begin
                            AvailabilityEntry_LaterAvailability.Reset();
                            AvailabilityEntry_LaterAvailability.SetCurrentKey("Item No.", "Variant Code", Date);
                            AvailabilityEntry_LaterAvailability.SetRange("Item No.", AvailabilityEntry_NegativeAvailability."Item No.");
                            AvailabilityEntry_LaterAvailability.SetRange("Variant Code", AvailabilityEntry_NegativeAvailability."Variant Code");
                            AvailabilityEntry_LaterAvailability.SetFilter(Date, '>%1', AvailabilityEntry_NegativeAvailability.Date);
                            AvailabilityEntry_LaterAvailability.SetFilter("Available Qty. (actual)", '>0');
                            if AvailabilityEntry_LaterAvailability.Find('-') then
                                repeat
                                    LaterAvailabilityQty := AvailabilityEntry_LaterAvailability."Available Qty. (actual)";

                                    if TempAvailabilityParameter."Use Avail. Apply Entries" then
                                        AvailabilityEntryMgt.CreateAvailabilityApplicationEntry(AvailabilityEntry_NegativeAvailability,
                                                                                                     AvailabilityEntry_LaterAvailability,
                                                                                                     FinalAvailabilityQty,
                                                                                                     LaterAvailabilityQty,
                                                                                                     AvailabilityApplyEntry,
                                                                                                     NextEntryNo);

                                    if LaterAvailabilityQty + FinalAvailabilityQty > 0 then begin
                                        LaterAvailabilityQty := LaterAvailabilityQty + FinalAvailabilityQty;
                                        FinalAvailabilityQty := 0;
                                    end else begin
                                        FinalAvailabilityQty := LaterAvailabilityQty + FinalAvailabilityQty;
                                        LaterAvailabilityQty := 0;
                                    end;

                                    // Update check table for subsequent availabilities with the calculated "after" value for further/subsequent runs
                                    AvailabilityEntry_LaterAvailability.Validate("Available Qty. (actual)", LaterAvailabilityQty);
                                    AvailabilityEntry_LaterAvailability.Modify();

                                    // Update check table for previous availabilities with the calculated "after" value for further/subsequent runs
                                    AvailabilityEntry_EarlierAvailability.Get(AvailabilityEntry_LaterAvailability."Entry No.");
                                    AvailabilityEntry_EarlierAvailability.Validate("Available Qty. (actual)", LaterAvailabilityQty);
                                    AvailabilityEntry_EarlierAvailability.Modify();

                                    // Update the target table with the calculated "after" value and the residual value
                                    // For entry on which the negative availability occurs
                                    AvailabilityEntry_FinalAvailability.Get(AvailabilityEntry_NegativeAvailability."Entry No.");
                                    AvailabilityEntry_FinalAvailability.Validate("Available Qty. (actual)", FinalAvailabilityQty);
                                    AvailabilityEntry_FinalAvailability.Applied := true;
                                    AvailabilityEntry_FinalAvailability.Modify();

                                    // For entry for which the new "after" value occurs
                                    AvailabilityEntry_FinalAvailability.Get(AvailabilityEntry_LaterAvailability."Entry No.");
                                    AvailabilityEntry_FinalAvailability.Validate("Available Qty. (actual)", LaterAvailabilityQty);
                                    AvailabilityEntry_FinalAvailability.Applied := true;
                                    AvailabilityEntry_FinalAvailability.Modify();
                                until (AvailabilityEntry_LaterAvailability.Next() = 0) or (FinalAvailabilityQty = 0);
                        end;
                    until AvailabilityEntry_NegativeAvailability.Next() = 0;
            until AvailabilityEntry_Variant.Next() = 0;
    end;

    /// <summary>
    /// Creates the VariantBuffer with the variants of the item
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="AvailabilityEntry"></param>
    local procedure CreateVariantBuffer(SalesLine: Record "Sales Line"; var AvailabilityEntry: Record "Availability Entry")
    var
        ItemVariant: Record "Item Variant";
        FashAvailCalcEventBridge: Codeunit "Fash Avail Calc Event Bridge";
        NextEntryNo: Integer;
    begin
        AvailabilityEntry.Reset();
        if not AvailabilityEntry.IsEmpty() then
            AvailabilityEntry.DeleteAll();

        NextEntryNo := 1;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", SalesLine."No.");
        if SalesLine."Variant Code" <> '' then
            ItemVariant.SetRange(Code, SalesLine."Variant Code")
        else begin
            ItemVariant.SetCurrentKey("BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            if SalesLine."BET FN Colour" <> '' then
                ItemVariant.SetRange("BET FN Colour", SalesLine."BET FN Colour");
            if SalesLine."BET FN Size Run" <> '' then
                ItemVariant.SetRange("BET FN Size Run", SalesLine."BET FN Size Run");
        end;

        FashAvailCalcEventBridge.OnCreateVariantBuffer_OnBeforeFindset(SalesLine, ItemVariant);

        if ItemVariant.FindSet(false) then
            repeat
                AvailabilityEntry.Init();
                AvailabilityEntry."Entry No." := NextEntryNo;
                NextEntryNo += 1;
                AvailabilityEntry."Item No." := ItemVariant."Item No.";
                AvailabilityEntry.Colour := ItemVariant."BET FN Colour";
                AvailabilityEntry."Size Run" := ItemVariant."BET FN Size Run";
                AvailabilityEntry.Size := ItemVariant."BET FN Size";
                AvailabilityEntry."Size Sequence" := ItemVariant."BET FN Sequence Size";
                AvailabilityEntry."Variant Code" := ItemVariant.Code;
                AvailabilityEntry."Unit of Measure" := SalesLine."Unit of Measure Code";
                AvailabilityEntry."Qty. per Unit of Measure" := SalesLine."Qty. per Unit of Measure";
                AvailabilityEntry.Insert();
            until ItemVariant.Next() = 0
        else begin
            AvailabilityEntry.Init();
            AvailabilityEntry."Entry No." := NextEntryNo;
            NextEntryNo += 1;
            AvailabilityEntry."Item No." := SalesLine."No.";
            AvailabilityEntry.Colour := SalesLine."BET FN Colour";
            AvailabilityEntry."Size Run" := SalesLine."BET FN Size Run";
            AvailabilityEntry.Size := 'NO SIZE';
            AvailabilityEntry."Size Sequence" := 1;
            AvailabilityEntry."Variant Code" := 'X';
            AvailabilityEntry."Non Variant" := true;
            AvailabilityEntry."Unit of Measure" := SalesLine."Unit of Measure Code";
            AvailabilityEntry."Qty. per Unit of Measure" := SalesLine."Qty. per Unit of Measure";
            AvailabilityEntry.Insert();
        end;
    end;



    /// <summary>
    /// This function is used to get the product planning code and the plan availability date for a given item.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="DateForOverduePositiveAdjustments"></param>
    /// <param name="PlanAvailabilityDate"></param>
    /// <param name="ProductPlanningEntryNo"></param>
    local procedure GetProductPlanning(SalesLine: Record "Sales Line"; DateForOverduePositiveAdjustments: Date; var PlanAvailabilityDate: Date; var ProductPlanningEntryNo: Integer)
    var
        Item: Record Item;
        ProductDeliveryPlan: Record "Product Delivery Planning";
        AvailabilityDocumentHelper: Codeunit "Availability Document Helper";
        ProdDelivPlanningMgt: Codeunit "Prod Deliv Planning Mgt";
    begin
        if (SalesLine."No." <> '') and ((SalesLine."Item Category Code" = '') or (SalesLine."BET FN Division" = '')) then begin
            Item.Get(SalesLine."No.");
            SalesLine."Item Category Code" := Item."Item Category Code";
            SalesLine."BET FN Division" := Item."BET FN Division";
            SalesLine."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
        end;

        // Use new flexible Search Priority logic (Season-based search is obsolete)
        // Note: ICDS Company Name cross-company logic not yet implemented in new system
        AvailabilityDocumentHelper.SetCurrentCompany(SalesLine);

        PlanAvailabilityDate := ProdDelivPlanningMgt.FindAndCalculateDeliveryDate(
             AvailabilityDocumentHelper.GetCurrentCompany(),
            SalesLine."No.",
            SalesLine."BET FN Colour",
            '',  // Vendor No.
            SalesLine."Item Category Code",
            SalesLine."BET FN Division",
            WorkDate(),  // ReferenceDate
            ProductPlanningEntryNo,
            ProductDeliveryPlan
        );

        if PlanAvailabilityDate <> 0D then
            PlanAvailabilityDate := CalcDate('<+CW-2D>', PlanAvailabilityDate);

        if PlanAvailabilityDate < DateForOverduePositiveAdjustments then
            PlanAvailabilityDate := 0D;
    end;

    /// <summary>
    /// This function is used to insert the availability dates into the availability date buffer and clean up the dates.
    /// To write away the actual end date in the final date buffer AvailabilityDate, the end date is set to the start date - 1 of the following date, 
    /// as there may be weeks in which no access is found --> this does not create a gap
    /// Example:
    /// Positive Adjustments in week 10,11,13 and 15
    /// End date of the date buffer for week 10 is start date week 11 - 1D
    /// End date of the date buffer for CW 11 is start date CW 13 - 1D
    /// End date of the date buffer for week 13 is start date week 15 - 1D
    /// </summary>
    /// <param name="AvailabilityEntry_CollectedDate"></param>
    /// <param name="AvailabilityEntry_Date"></param>
    local procedure InsertAndCleanUpAvailabilityDates(var AvailabilityEntry_CollectedDate: Record "Availability Entry"; var AvailabilityEntry_Date: Record "Availability Entry")
    var
        NextEntryNo: Integer;
        NextEndDate: Date;
    begin

        AvailabilityEntry_Date.Reset();
        if not AvailabilityEntry_Date.IsEmpty() then
            AvailabilityEntry_Date.DeleteAll();

        NextEndDate := 0D;

        AvailabilityEntry_CollectedDate.Reset();
        AvailabilityEntry_CollectedDate.SetCurrentKey("Date");
        NextEntryNo := AvailabilityEntry_CollectedDate.Count();
        if AvailabilityEntry_CollectedDate.Find('+') then
            repeat
                AvailabilityEntry_Date.Init();
                AvailabilityEntry_Date := AvailabilityEntry_CollectedDate;
                AvailabilityEntry_Date."Entry No." := NextEntryNo;
                NextEntryNo -= 1;
                if NextEndDate = 0D then
                    AvailabilityEntry_Date."End Date" := CalcDate('<+CW>', AvailabilityEntry_Date."Date")
                else
                    AvailabilityEntry_Date."End Date" := NextEndDate;
                AvailabilityEntry_Date.Insert();

                NextEndDate := CalcDate('<-1D>', AvailabilityEntry_Date."Start Date");
            until AvailabilityEntry_CollectedDate.Next(-1) = 0;

        // Clear start date of first entry and end date of last entry
        AvailabilityEntry_Date.Reset();

        AvailabilityEntry_Date.FindFirst();
        AvailabilityEntry_Date."Start Date" := 0D;
        AvailabilityEntry_Date.Modify();

        AvailabilityEntry_Date.FindLast();
        AvailabilityEntry_Date."End Date" := 0D;
        AvailabilityEntry_Date.Modify();
    end;


    /// <summary>
    /// Calculates the item journal line quantity for the given item and location
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CompanyName"></param>
    /// <param name="PositiveAdjustment"></param>
    /// <returns></returns>
    local procedure GetItemJournalLineQty(AvailabilityEntry: Record "Availability Entry";
                                             LocationCode: Code[10];
                                             CompanyName: Text[30];
                                             PositiveAdjustment: Boolean): Decimal
    var
        ItemJournalLine: Record "Item Journal Line";
        FashAvailCalcEventBridge: Codeunit "Fash Avail Calc Event Bridge";
    begin
        ItemJournalLine.Reset();
        ItemJournalLine.ChangeCompany(CompanyName);
        ItemJournalLine.SetRange("Entry Type", ItemJournalLine."Entry Type"::Transfer);
        ItemJournalLine.SetRange("Item No.", AvailabilityEntry."Item No.");
        if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
            ItemJournalLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
        else begin
            if AvailabilityEntry.Colour <> '' then
                ItemJournalLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
            if AvailabilityEntry."Size Run" <> '' then
                ItemJournalLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
        end;
        if PositiveAdjustment then
            ItemJournalLine.SetRange("New Location Code", LocationCode)
        else
            ItemJournalLine.SetRange("Location Code", LocationCode);

        FashAvailCalcEventBridge.OnGetItemJournalLineQty_OnBeforeCalcSums(AvailabilityEntry, LocationCode, CompanyName, PositiveAdjustment, ItemJournalLine);

        ItemJournalLine.CalcSums("Quantity (Base)");
        exit(ItemJournalLine."Quantity (Base)");
    end;


    local procedure CheckSetDocumentLinesForFieldNo(AvailabilityEntry: Record "Availability Entry"; FieldNo: Integer; CurrDocumentType: Enum "Avail Doc Document Type"): Boolean
    begin
        // Get Documents
        case FieldNo of
            // 1.1. Negative adjustments
            AvailabilityEntry.FieldNo("Negative Adjmt. Qty."):
                begin
                    if AvailabilityEntry."Negative Adjmt. Qty." = 0 then
                        exit(false);

                    if not (CurrDocumentType in [
                        CurrDocumentType::"Sales Order",
                        CurrDocumentType::"Block Order",
                        CurrDocumentType::"Transfer Shpmt.",
                        CurrDocumentType::"Assembly Neg. Adjmt.",
                        CurrDocumentType::"Production Order Component"
                    ]) then
                        exit(false);
                end;
            // 1.2. Sales Orders
            AvailabilityEntry.FieldNo("Sales Order Qty."):
                begin
                    if AvailabilityEntry."Sales Order Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Sales Order"]) then
                        exit(false);
                end;
            // 1.3. Block Sales Orders
            AvailabilityEntry.FieldNo("Block Order Qty."):
                begin
                    if AvailabilityEntry."Block Order Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Block Order"]) then
                        exit(false);
                end;
            // 1.3. Warehouse Shipment
            AvailabilityEntry.FieldNo("Warehouse Shipment Qty"):
                begin
                    if AvailabilityEntry."Warehouse Shipment Qty" = 0 then
                        exit;
                    if not (CurrDocumentType in [CurrDocumentType::"Warehouse Shpmt."]) then
                        exit(false);
                end;
            // 1.4. Assemblies --> Negative adjustments of Ingredients
            AvailabilityEntry.FieldNo("Ass. Neg. Adjmt. Qty."):
                begin
                    if AvailabilityEntry."Ass. Neg. Adjmt. Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Assembly Neg. Adjmt."]) then
                        exit(false);
                end;
            // 1.5. Production Components --> Negative adjustments of Ingredients
            AvailabilityEntry.FieldNo("Production Order Comp. Qty."):
                begin
                    if AvailabilityEntry."Production Order Comp. Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Production Order Component"]) then
                        exit(false);
                end;
            // 1.6. Transfer Shipments
            AvailabilityEntry.FieldNo("Transfer Shpmt. Qty."):
                begin
                    if AvailabilityEntry."Transfer Shpmt. Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Transfer Rcpt."]) then
                        exit(false);
                end;

            // --------------------------------------------------------------

            // 1.7. All positive adjustments
            AvailabilityEntry.FieldNo("Positive Adjmt. Qty."):
                begin
                    if AvailabilityEntry."Positive Adjmt. Qty." = 0 then
                        exit(false);

                    if not (CurrDocumentType in [
                        CurrDocumentType::"Purchase Order",
                        CurrDocumentType::Advice,
                        CurrDocumentType::"Transfer Rcpt.",
                        CurrDocumentType::"Assembly Pos. Adjmt.",
                        CurrDocumentType::"Production Order"
                    ]) then
                        exit(false);
                end;
            // 1.8. Purchase Orders
            AvailabilityEntry.FieldNo("Purchase Order Qty."):
                begin
                    if AvailabilityEntry."Purchase Order Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Purchase Order"]) then
                        exit(false);
                end;
            // 1.9. Advices
            AvailabilityEntry.FieldNo("Advice Qty."):
                begin
                    if AvailabilityEntry."Advice Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::Advice]) then
                        exit(false);
                end;
            // 1.10. Assemblies --> Positive adjustments of Item
            AvailabilityEntry.FieldNo("Ass. Pos. Adjmt. Qty."):
                begin
                    if AvailabilityEntry."Ass. Pos. Adjmt. Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Assembly Pos. Adjmt."]) then
                        exit(false);
                end;
            // 1.11. Production Order --> Positive adjustments of Item
            AvailabilityEntry.FieldNo("Production Order Qty."):
                begin
                    if AvailabilityEntry."Production Order Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Production Order"]) then
                        exit(false);
                end;
            // 1.12. Transfer Receipts
            AvailabilityEntry.FieldNo("Transfer Rcpt. Qty."):
                begin
                    if AvailabilityEntry."Transfer Rcpt. Qty." = 0 then
                        exit;

                    if not (CurrDocumentType in [CurrDocumentType::"Transfer Rcpt."]) then
                        exit(false);
                end;
        end;

        exit(true);
    end;

}