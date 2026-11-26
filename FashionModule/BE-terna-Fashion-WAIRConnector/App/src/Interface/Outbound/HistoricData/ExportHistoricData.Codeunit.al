namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Finance.VAT.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Wair.Connector.Api.Sales;
using Wair.Connector.Api.Stock;

codeunit 5241083 "Export Historic Data" implements "IExport Historic Data Handler"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN IN SLSRPT Statistic Ent" = r,
        tabledata "Fashion-WAIR Setup" = rm,
        tabledata Item = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Sales Order Line WRG" = d,
        tabledata "Sales Order WRG" = rd,
        tabledata "Stock Mutation WRG" = rid,
#pragma warning disable AC0032
        tabledata "Value Entry" = r, // needed since read operation triggered within Value Entry table
#pragma warning restore AC0032
        tabledata "VAT Posting Setup" = r;

    #region SalesOrders

    /// <summary>
    ///DeleteSales Deletes historic sales data in the WAIR integration.
    /// </summary>
    procedure DeleteSales()
    var
        WAIREventLog: Record "WAIR Event Log";
        SalesApiHandlerWRG: Codeunit "Sales Api Handler WRG";
        IsSuccessful: Boolean;
        FailedDeletionErr: Label 'Sales deletion failed!';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Historical Data", WAIRDataType::Sales, WAIRTransactionType::"Delete Data");

        IsSuccessful := SalesApiHandlerWRG.Delete();

        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, 0);
        if not IsSuccessful then
            Message(FailedDeletionErr);
    end;

    /// <summary>
    /// ExportSalesILE exports historic sales data in the WAIR integration.
    /// </summary>
    /// <param name="SplitTransmission">Indicates whether the data should be split into multiple transmissions.</param>
    procedure ExportSalesILE(SplitTransmission: Boolean)
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        FromEntryNo: Integer;
        LastEntryNo: Integer;
        EntryNoConsistencyErr: Label 'Inconsistent entry numbers. Please check the last exported entry number and try again.';
    begin
        FashionWAIRSetup.SetLoadFields("Chunk Size Sales", "Last ILE No. Historic Sales");
        GetWAIRSetup(FashionWAIRSetup);
        if SplitTransmission then
            FashionWAIRSetup.TestField("Chunk Size Sales");

        GetFromItemLedgerEntryNo(FashionWAIRSetup, ItemLedgerEntry, FromEntryNo);
        if not GetLastItemLedgerEntryNo(ItemLedgerEntry, FromEntryNo, LastEntryNo) then
            exit;

        if FromEntryNo > LastEntryNo then
            Error(EntryNoConsistencyErr);

        if not SplitTransmission then
            ExportSalesItemLedgerEntriesBatch(FromEntryNo, 0, 1, 1)
        else
            ExportSalesItemLedgerEntriesBatchLoop(FashionWAIRSetup, FromEntryNo, LastEntryNo);
    end;

    local procedure ExportSalesItemLedgerEntriesBatchLoop(var FashionWAIRSetup: Record "Fashion-WAIR Setup"; var FromEntryNo: Integer; LastEntryNo: Integer)
    var
        ToEntryNo: Integer;
        CurrBatch: Integer;
        TotalBatches: Integer;
        IsSuccessful: Boolean;
        FailedSendErr: Label 'Sales export failed!';
    begin
        CurrBatch := 1;
        TotalBatches := (LastEntryNo - FromEntryNo) div FashionWAIRSetup."Chunk Size Sales" + 1;
        ToEntryNo := FromEntryNo + FashionWAIRSetup."Chunk Size Sales" - 1;

        repeat
            Clear(IsSuccessful);
            IsSuccessful := ExportSalesItemLedgerEntriesBatch(FromEntryNo, ToEntryNo, CurrBatch, TotalBatches);

            FromEntryNo := ToEntryNo + 1;
            ToEntryNo := FromEntryNo + FashionWAIRSetup."Chunk Size Sales" - 1;
            CurrBatch += 1;
        until (FromEntryNo > LastEntryNo) or not IsSuccessful;

        if not IsSuccessful and (CurrBatch <> TotalBatches) then
            Message(FailedSendErr);
    end;

    local procedure GetFromItemLedgerEntryNo(var FashionWAIRSetup: Record "Fashion-WAIR Setup"; var ItemLedgerEntry: Record "Item Ledger Entry"; var FromEntryNo: Integer)
    begin
        if FashionWAIRSetup."Last ILE No. Historic Sales" > 0 then
            FromEntryNo := FashionWAIRSetup."Last ILE No. Historic Sales" + 1
        else begin
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetFilter("Entry No.", '>=%1', FromEntryNo);
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
            ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::" "); // Retail only
            ItemLedgerEntry.SetLoadFields("Document Type", "Entry No.", "Entry Type");
            if ItemLedgerEntry.FindFirst() then
                FromEntryNo := ItemLedgerEntry."Entry No."
        end;
    end;

    local procedure GetLastItemLedgerEntryNo(var ItemLedgerEntry: Record "Item Ledger Entry"; FromEntryNo: Integer; var LastEntryNo: Integer): Boolean
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetFilter("Entry No.", '>=%1', FromEntryNo);
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
        ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::" "); // Retail only
        ItemLedgerEntry.SetLoadFields("Document Type", "Entry No.", "Entry Type");
        if ItemLedgerEntry.FindLast() then
            LastEntryNo := ItemLedgerEntry."Entry No."
        else
            exit(false);

        exit(true);
    end;

    local procedure ExportSalesItemLedgerEntriesBatch(FromEntryNo: Integer; ToEntryNo: Integer; CurrBatch: Integer; TotalBatches: Integer): Boolean
    var
        WAIREventLog: Record "WAIR Event Log";
        ItemLedgerEntry: Record "Item Ledger Entry";
        TempSalesOrderWRG: Record "Sales Order WRG";
        TempSalesOrderLineWRG: Record "Sales Order Line WRG";
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        SalesApiHandlerWRG: Codeunit "Sales Api Handler WRG";
        IsSuccessful: Boolean;
        IsHandled: Boolean;
        TotalRecords: Integer;
        ExportingSalesLbl: Label 'Exporting Sales (Batch %1 of %2)...', Comment = '%1 is the current batch number, %2 is the total number of batches.';
        FailedSendErr: Label 'Sales export failed!';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Historical Data", WAIRDataType::Sales, WAIRTransactionType::"Add Data");

        ClearExportContainer(TempSalesOrderWRG, TempSalesOrderLineWRG);

        FashionWAIRSetup.ReadIsolation(IsolationLevel::UpdLock);
        GetWAIRSetup(FashionWAIRSetup);

        OnBeforeExportSalesILE2(ItemLedgerEntry, IsHandled, TempSalesOrderWRG, TempSalesOrderLineWRG);
        if not IsHandled then begin
            // Sales data from Item Ledger Entries for own stores and ecom (no wholesale)
            SalesItemLedgerEntriesSetFilters(FromEntryNo, ToEntryNo, ItemLedgerEntry);
            ItemLedgerEntry.SetAutoCalcFields("Cost Amount (Actual)", "Cost Amount (Expected)", "BET FN Realized Gs Sales Amt");
            OnExportSalesOnBeforeFindItemLedgerEntries(ItemLedgerEntry);
            if ItemLedgerEntry.FindSet() then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(ItemLedgerEntry.Count(), StrSubstNo(ExportingSalesLbl, CurrBatch, TotalBatches));
                repeat
                    CreateSalesWRGFromItemLedgerEntry(ItemLedgerEntry, TempSalesOrderWRG, TempSalesOrderLineWRG);
                    BETFNDialogMgt.UpdateDialog(0);
                until ItemLedgerEntry.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempSalesOrderWRG.Count();
        if TotalRecords > 0 then begin
            IsSuccessful := SalesApiHandlerWRG.Send(TempSalesOrderWRG, TempSalesOrderLineWRG);

            if IsSuccessful and (ItemLedgerEntry."Entry No." >= FashionWAIRSetup."Last ILE No. Historic Sales") then begin
                FashionWAIRSetup.Validate("Last ILE No. Historic Sales", ItemLedgerEntry."Entry No.");
                FashionWAIRSetup.Modify(true);
            end;
        end else
            IsSuccessful := true; // if there is no data to send, consider it as successful

        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, CurrBatch = TotalBatches, FailedSendErr);
        exit(IsSuccessful);
    end;

    local procedure SalesItemLedgerEntriesSetFilters(FromEntryNo: Integer; ToEntryNo: Integer; var ItemLedgerEntry: Record "Item Ledger Entry")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        ItemLedgerEntry.Reset();
        if ToEntryNo > 0 then
            ItemLedgerEntry.SetRange("Entry No.", FromEntryNo, ToEntryNo)
        else
            ItemLedgerEntry.SetFilter("Entry No.", '>=%1', FromEntryNo);

        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
        ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::" "); // Retail only

        BETFNFashionSetup.SetLoadFields("Neg.Adj.Shadow Inv.PostingGrp");
        GetFNSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp" <> '' then
            ItemLedgerEntry.SetFilter("BET FN Inventory Posting Group", '<>%1', BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp"); // Shadow posting via SLSRPT;
    end;

    local procedure CreateSalesWRGFromItemLedgerEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderWRG: Record "Sales Order WRG"; var SalesOrderLineWRG: Record "Sales Order Line WRG")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnExportSalesOnBeforeProcessItemLedgerEntry2(ItemLedgerEntry, SalesOrderWRG, SalesOrderLineWRG, IsHandled);
        if not IsHandled then begin
            CreateSalesOrderBuffer(ItemLedgerEntry, SalesOrderWRG);
            CreateSalesOrderLineBuffer(ItemLedgerEntry, SalesOrderLineWRG);
        end;
    end;

    /// <summary>
    /// ExportSalesSLSRPT exports historic sales data based on SLSRPT statistics in the WAIR integration. This is for wholesale and consignment sales which are not captured in Item Ledger Entries.
    /// </summary>
    /// <param name="SplitTransmission">Indicates whether the data should be split into multiple transmissions.</param>
    procedure ExportSalesSLSRPT(SplitTransmission: Boolean)
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        FromEntryNo: Integer;
        LastEntryNo: Integer;
        EntryNoConsistencyErr: Label 'Inconsistent entry numbers. Please check the last exported entry number and try again.';
    begin
        FashionWAIRSetup.SetLoadFields("Chunk Size Sales", "Last SlsRpt Stat Historic Sls");
        GetWAIRSetup(FashionWAIRSetup);
        if SplitTransmission then
            FashionWAIRSetup.TestField("Chunk Size Sales");

        FromEntryNo := FashionWAIRSetup."Last SlsRpt Stat Historic Sls" + 1;
        if not GetLastSLSRPTEntryNo(FromEntryNo, LastEntryNo) then
            exit;

        if FromEntryNo > LastEntryNo then
            Error(EntryNoConsistencyErr);

        if not SplitTransmission then
            ExportSalesSLSRPTEntriesBatch(FromEntryNo, 0, 1, 1)
        else
            ExportSalesSLSRPTEntriesBatchLoop(FashionWAIRSetup, FromEntryNo, LastEntryNo);
    end;

    local procedure ExportSalesSLSRPTEntriesBatchLoop(var FashionWAIRSetup: Record "Fashion-WAIR Setup"; var FromEntryNo: Integer; LastEntryNo: Integer)
    var
        ToEntryNo: Integer;
        CurrBatch: Integer;
        TotalBatches: Integer;
        IsSuccessful: Boolean;
        FailedSendErr: Label 'Sales export failed!';
    begin
        CurrBatch := 1;
        TotalBatches := (LastEntryNo - FromEntryNo) div FashionWAIRSetup."Chunk Size Sales" + 1;
        ToEntryNo := FromEntryNo + FashionWAIRSetup."Chunk Size Sales" - 1;

        repeat
            Clear(IsSuccessful);
            IsSuccessful := ExportSalesSLSRPTEntriesBatch(FromEntryNo, ToEntryNo, CurrBatch, TotalBatches);

            FromEntryNo := ToEntryNo + 1;
            ToEntryNo := FromEntryNo + FashionWAIRSetup."Chunk Size Sales" - 1;
            CurrBatch += 1;
        until (FromEntryNo > LastEntryNo) or not IsSuccessful;

        if not IsSuccessful and (CurrBatch <> TotalBatches) then
            Message(FailedSendErr);
    end;

    local procedure ExportSalesSLSRPTEntriesBatch(FromEntryNo: Integer; ToEntryNo: Integer; CurrBatch: Integer; TotalBatches: Integer): Boolean
    var
        WAIREventLog: Record "WAIR Event Log";
        TempSalesOrderWRG: Record "Sales Order WRG";
        TempSalesOrderLineWRG: Record "Sales Order Line WRG";
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        SalesApiHandlerWRG: Codeunit "Sales Api Handler WRG";
        IsSuccessful: Boolean;
        IsHandled: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Sales export failed!';
        ExportingSLSRPTLbl: Label 'Exporting SLSRPT (Batch %1 of %2)...', Comment = '%1 is the current batch number, %2 is the total number of batches.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Historical Data", WAIRDataType::Sales, WAIRTransactionType::"Add Data");

        ClearExportContainer(TempSalesOrderWRG, TempSalesOrderLineWRG);

        FashionWAIRSetup.ReadIsolation(IsolationLevel::UpdLock);
        GetWAIRSetup(FashionWAIRSetup);

        OnBeforeExportSalesSLSRPT2(BETFNINSLSRPTStatisticEnt, IsHandled, TempSalesOrderWRG, TempSalesOrderLineWRG);
        if not IsHandled then begin
            // SLSRPT Statistic with summarized sales data from foreign areas and consignment
            SLSRPTStatisticEntriesSetFilters(FromEntryNo, ToEntryNo, BETFNINSLSRPTStatisticEnt);
            OnExportSalesOnBeforeFindSLSRPTStatisticEntries(BETFNINSLSRPTStatisticEnt);
            if BETFNINSLSRPTStatisticEnt.FindSet() then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(BETFNINSLSRPTStatisticEnt.Count(), StrSubstNo(ExportingSLSRPTLbl, CurrBatch, TotalBatches));
                repeat
                    CreateSalesWRGFromSLSRPRTStatisticEntry(TempSalesOrderWRG, TempSalesOrderLineWRG, BETFNINSLSRPTStatisticEnt, IsHandled);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNINSLSRPTStatisticEnt.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempSalesOrderWRG.Count();
        if TotalRecords > 0 then begin
            IsSuccessful := SalesApiHandlerWRG.Send(TempSalesOrderWRG, TempSalesOrderLineWRG);

            StoreLastExportedSLSRPTStatisticEntryNo(FashionWAIRSetup, BETFNINSLSRPTStatisticEnt, IsSuccessful);
        end else
            IsSuccessful := true; // if there is no data to send, consider it as successful

        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, CurrBatch = TotalBatches, FailedSendErr);
        exit(IsSuccessful);
    end;

    local procedure StoreLastExportedSLSRPTStatisticEntryNo(var FashionWAIRSetup: Record "Fashion-WAIR Setup"; var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; IsSuccessful: Boolean)
    begin
        if IsSuccessful and (BETFNINSLSRPTStatisticEnt."Entry No." >= FashionWAIRSetup."Last SlsRpt Stat Historic Sls") then begin
            FashionWAIRSetup.Validate("Last SlsRpt Stat Historic Sls", BETFNINSLSRPTStatisticEnt."Entry No.");
            FashionWAIRSetup.Modify(true);
        end;
    end;

    local procedure SLSRPTStatisticEntriesSetFilters(FromEntryNo: Integer; ToEntryNo: Integer; var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent")
    begin
        BETFNINSLSRPTStatisticEnt.Reset();
        if ToEntryNo > 0 then
            BETFNINSLSRPTStatisticEnt.SetRange("Entry No.", FromEntryNo, ToEntryNo)
        else
            BETFNINSLSRPTStatisticEnt.SetFilter("Entry No.", '>=%1', FromEntryNo);
    end;

    local procedure CreateSalesWRGFromSLSRPRTStatisticEntry(var SalesOrderWRG: Record "Sales Order WRG"; var SalesOrderLineWRG: Record "Sales Order Line WRG"; var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var IsHandled: Boolean)
    begin
        IsHandled := false;
        OnExportSalesOnBeforeProcessSLSRPTEntry2(BETFNINSLSRPTStatisticEnt, SalesOrderWRG, SalesOrderLineWRG, IsHandled);
        if not IsHandled then begin
            CreateSalesOrderBuffer(BETFNINSLSRPTStatisticEnt, SalesOrderWRG);
            CreateSalesOrderLineBuffer(BETFNINSLSRPTStatisticEnt, SalesOrderLineWRG);
        end;
    end;

    local procedure CreateSalesOrderBuffer(var ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderWRG: Record "Sales Order WRG" temporary)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesOrderBufferFromILE(ItemLedgerEntry, SalesOrderWRG, IsHandled);
        if IsHandled then
            exit;

        SalesOrderWRG.Init();
        SalesOrderWRG.Validate("Sales Order Id", ItemLedgerEntry.SystemId);
        SalesOrderWRG.Validate(Code, Format(ItemLedgerEntry."Entry No."));
        SalesOrderWRG.Validate("Sales DateTime", CreateDateTime(ItemLedgerEntry."Posting Date", 120000T));
        SalesOrderWRG.Validate("Currency Code", CurrCodeLblTok);
        SalesOrderWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(ItemLedgerEntry."Location Code"));
        OnCreateSalesOrderBufferFromILEOnBeforeInsertBuffer(ItemLedgerEntry, SalesOrderWRG);
        SalesOrderWRG.Insert(true);
    end;

    local procedure CreateSalesOrderBuffer(var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderWRG: Record "Sales Order WRG" temporary)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesOrderBufferFromSLSRPT(BETFNINSLSRPTStatisticEnt, SalesOrderWRG, IsHandled);
        if IsHandled then
            exit;

        SalesOrderWRG.Init();
        SalesOrderWRG.Validate("Sales Order Id", BETFNINSLSRPTStatisticEnt.SystemId);
        SalesOrderWRG.Validate(Code, Format(BETFNINSLSRPTStatisticEnt."Entry No."));
        SalesOrderWRG.Validate("Sales DateTime", CreateDateTime(BETFNINSLSRPTStatisticEnt."Posting Date", 120000T));
        SalesOrderWRG.Validate("Currency Code", CurrCodeLblTok);
        SalesOrderWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(BETFNINSLSRPTStatisticEnt."Location Code"));
        OnCreateSalesOrderBufferFromSLSRPTOnBeforeInsertBuffer(BETFNINSLSRPTStatisticEnt, SalesOrderWRG);
        SalesOrderWRG.Insert(true);
    end;

    local procedure CreateSalesOrderLineBuffer(var ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary)
    begin
        SalesOrderLineWRG.Init();
        SalesOrderLineWRG.Validate("Sales Order Id", ItemLedgerEntry.SystemId);
        SalesOrderLineWRG.Validate("Sales Order Line Id", ItemLedgerEntry.SystemId);
        SalesOrderLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code"));
        SalesOrderLineWRG.Validate("Line Number", ItemLedgerEntry."Entry No.");
        SalesOrderLineWRG.Validate("Original Sales Amt. Incl. VAT", -(ItemLedgerEntry."BET FN Gross Sales Price LCY" * ItemLedgerEntry.Quantity));
        SalesOrderLineWRG.Validate("Sales Amount Incl. VAT", ItemLedgerEntry."BET FN Realized Gs Sales Amt");
        SalesOrderLineWRG.Validate("Vat Percentage", GetVATPostingFromItemLedgerEntry(ItemLedgerEntry));
        SalesOrderLineWRG.Validate("Cost Price", (ItemLedgerEntry."Cost Amount (Expected)" + ItemLedgerEntry."Cost Amount (Actual)") / ItemLedgerEntry.Quantity);
        SalesOrderLineWRG.Validate("Quantity Sold", -ItemLedgerEntry.Quantity);
        SalesOrderLineWRG.Validate("Quantity Transferred", SalesOrderLineWRG."Quantity Sold"); //will be deprecated
        SalesOrderLineWRG.Validate("Quantity Cancelled", 0); //will be deprecated
        OnCreateSalesOrderLineBufferFromILEOnBeforeInsertBuffer(ItemLedgerEntry, SalesOrderLineWRG);
        SalesOrderLineWRG.Insert(true);
    end;

    local procedure GetVATPostingFromItemLedgerEntry(ItemLedgerEntry: Record "Item Ledger Entry"): Decimal
    var
        Item: Record Item;
        ValueEntry: Record "Value Entry";
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        ValueEntry.FindFirstValueEntryByItemLedgerEntryNo(ItemLedgerEntry."Entry No.");
        if (ValueEntry."BET FN VAT Bus Posting Gr Pr" <> '') and (ValueEntry."BET FN VAT Prod Posting Group" <> '') then begin
            VATPostingSetup.SetLoadFields("VAT %");
#pragma warning disable AC0030
            VATPostingSetup.Get(ValueEntry."BET FN VAT Bus Posting Gr Pr", ValueEntry."BET FN VAT Prod Posting Group"); // must exist
#pragma warning restore AC0030
            exit(VATPostingSetup."VAT %")
        end else begin
            Item.SetLoadFields("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group");
            VATPostingSetup.SetLoadFields("VAT %");
#pragma warning disable AC0030
            Item.Get(ItemLedgerEntry."Item No."); // must exist
            VATPostingSetup.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group"); // must exist
#pragma warning restore AC0030
            exit(VATPostingSetup."VAT %");
        end;
    end;

    local procedure CreateSalesOrderLineBuffer(var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary)
    var
        Item: Record Item;
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        SalesOrderLineWRG.Init();
        SalesOrderLineWRG.Validate("Sales Order Id", BETFNINSLSRPTStatisticEnt.SystemId);
        SalesOrderLineWRG.Validate("Sales Order Line Id", BETFNINSLSRPTStatisticEnt.SystemId);
        SalesOrderLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(BETFNINSLSRPTStatisticEnt."Item No.", BETFNINSLSRPTStatisticEnt."Variant Code"));
        SalesOrderLineWRG.Validate("Line Number", BETFNINSLSRPTStatisticEnt."Entry No.");
        SalesOrderLineWRG.Validate("Original Sales Amt. Incl. VAT", BETFNINSLSRPTStatisticEnt."Original Sales Price (LCY)" * BETFNINSLSRPTStatisticEnt."Sales Quantity");
        SalesOrderLineWRG.Validate("Sales Amount Incl. VAT", BETFNINSLSRPTStatisticEnt."Realized Sales Price (LCY)" * BETFNINSLSRPTStatisticEnt."Sales Quantity");
        Item.SetLoadFields("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group");
        if Item.Get(BETFNINSLSRPTStatisticEnt."Item No.") then begin
            VATPostingSetup.SetLoadFields("VAT %");
#pragma warning disable AC0030
            VATPostingSetup.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group"); // must exist
#pragma warning restore AC0030
            SalesOrderLineWRG.Validate("Vat Percentage", VATPostingSetup."VAT %");
        end;
        SalesOrderLineWRG.Validate("Cost Price", 0); //we don't have cost info
        SalesOrderLineWRG.Validate("Quantity Sold", BETFNINSLSRPTStatisticEnt."Sales Quantity");
        SalesOrderLineWRG.Validate("Quantity Transferred", SalesOrderLineWRG."Quantity Sold"); //will be deprecated
        SalesOrderLineWRG.Validate("Quantity Cancelled", 0); //will be deprecated
        OnCreateSalesOrderLineBufferFromSLSRPTOnBeforeInsertBuffer(BETFNINSLSRPTStatisticEnt, SalesOrderLineWRG);
        SalesOrderLineWRG.Insert(true);
    end;

    local procedure ClearExportContainer(var SalesOrderWRG: Record "Sales Order WRG"; var SalesOrderLineWRG: Record "Sales Order Line WRG")
    begin
        SalesOrderWRG.Reset();
        SalesOrderWRG.DeleteAll(false);
        SalesOrderLineWRG.Reset();
        SalesOrderLineWRG.DeleteAll(false);
    end;
    #endregion SalesOrders

    #region Stock Mutations
    /// <summary>
    /// DeleteStockMutations deletes historic stock mutation data in the WAIR system.
    /// </summary>
    procedure DeleteStockMutations()
    var
        WAIREventLog: Record "WAIR Event Log";
        StockMutationApiHandlerWRG: Codeunit "Stock Mutation Api Handler WRG";
        IsSuccessful: Boolean;
        FailedDeletionErr: Label 'Stock mutation deletion failed!';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Historical Data", WAIRDataType::"Stock Mutations", WAIRTransactionType::"Delete Data");

        IsSuccessful := StockMutationApiHandlerWRG.Delete();

        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, 0);
        if not IsSuccessful then
            Message(FailedDeletionErr);
    end;

    /// <summary>
    /// ExportStockMutations exports historic stock mutation data in the WAIR integration.
    /// </summary>
    /// <param name="SplitTransmission">Indicates whether the data should be split into multiple transmissions.</param>
    procedure ExportStockMutations(SplitTransmission: Boolean)
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        FromEntryNo: Integer;
        LastEntryNo: Integer;
        CurrBatch: Integer;
        TotalBatches: Integer;
        IsSuccessful: Boolean;
        EntryNoConsistencyErr: Label 'Inconsistent entry numbers. Please check the last exported entry number and try again.';
    begin
        FashionWAIRSetup.SetLoadFields("Chunk Size Stock Mutations", "Last ILE No. Stock Mutations");
        GetWAIRSetup(FashionWAIRSetup);
        if SplitTransmission then
            FashionWAIRSetup.TestField("Chunk Size Stock Mutations");

        FromEntryNo := FashionWAIRSetup."Last ILE No. Stock Mutations" + 1;
        LastEntryNo := ItemLedgerEntry.GetLastEntryNo();

        if FromEntryNo > LastEntryNo then
            Error(EntryNoConsistencyErr);

        if not SplitTransmission then
            ExportStockMutationBatch(FromEntryNo, 0, 1, 1)
        else
            ExportStockMutationBatchLoop(FashionWAIRSetup, FromEntryNo, LastEntryNo, CurrBatch, TotalBatches, IsSuccessful);
    end;

    local procedure ExportStockMutationBatchLoop(var FashionWAIRSetup: Record "Fashion-WAIR Setup"; var FromEntryNo: Integer; LastEntryNo: Integer; var CurrBatch: Integer; var TotalBatches: Integer; var IsSuccessful: Boolean)
    var
        ToEntryNo: Integer;
        FailedSendErr: Label 'Stock mutation export failed!';
    begin
        CurrBatch := 1;
        TotalBatches := (LastEntryNo - FromEntryNo) div FashionWAIRSetup."Chunk Size Stock Mutations" + 1;
        ToEntryNo := FromEntryNo + FashionWAIRSetup."Chunk Size Stock Mutations" - 1;

        repeat
            Clear(IsSuccessful);
            IsSuccessful := ExportStockMutationBatch(FromEntryNo, ToEntryNo, CurrBatch, TotalBatches);

            FromEntryNo := ToEntryNo + 1;
            ToEntryNo := FromEntryNo + FashionWAIRSetup."Chunk Size Stock Mutations" - 1;
            CurrBatch += 1;
        until (FromEntryNo > LastEntryNo) or not IsSuccessful;

        if not IsSuccessful and (CurrBatch <> TotalBatches) then
            Message(FailedSendErr);
    end;

    local procedure ExportStockMutationBatch(FromEntryNo: Integer; ToEntryNo: Integer; CurrBatch: Integer; TotalBatches: Integer): Boolean
    var
        WAIREventLog: Record "WAIR Event Log";
        ItemLedgerEntry: Record "Item Ledger Entry";
        TempStockMutationWRG: Record "Stock Mutation WRG";
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        StockMutationApiHandlerWRG: Codeunit "Stock Mutation Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Stock mutation export failed!';
        ExportingStockMutationsLbl: Label 'Exporting Stock mutations (Batch %1 of %2)...', Comment = '%1 is the current batch number, %2 is the total number of batches.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Historical Data", WAIRDataType::"Stock Mutations", WAIRTransactionType::"Add Data");

        TempStockMutationWRG.Reset();
        TempStockMutationWRG.DeleteAll(false);

        FashionWAIRSetup.ReadIsolation(IsolationLevel::UpdLock);
        GetWAIRSetup(FashionWAIRSetup);

        OnBeforeExportStockMutations(ItemLedgerEntry, IsHandled, TempStockMutationWRG);
        if not IsHandled then begin
            ItemLedgerEntry.Reset();
            if ToEntryNo > 0 then
                ItemLedgerEntry.SetRange("Entry No.", FromEntryNo, ToEntryNo)
            else
                ItemLedgerEntry.SetFilter("Entry No.", '>=%1', FromEntryNo);

            OnExportStockMutationsOnBeforeFindItemLedgerEntries(ItemLedgerEntry);
            if ItemLedgerEntry.FindSet() then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(ItemLedgerEntry.Count(), StrSubstNo(ExportingStockMutationsLbl, CurrBatch, TotalBatches));

                repeat
                    FillStockMutationFromItemLedgerEntry(ItemLedgerEntry, TempStockMutationWRG);
                    OnExportStockMutationsOnBeforeInsertBuffer(ItemLedgerEntry, TempStockMutationWRG);
                    TempStockMutationWRG.Insert(true);

                    BETFNDialogMgt.UpdateDialog(0);
                until ItemLedgerEntry.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempStockMutationWRG.Count();
        if TotalRecords > 0 then begin
            IsSuccessful := StockMutationApiHandlerWRG.Send(TempStockMutationWRG);

            StoreLastExportedItemLedgerEntryNo(ItemLedgerEntry, FashionWAIRSetup, IsSuccessful);
        end else
            IsSuccessful := true; // if there is no data to send, consider it as successful

        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, CurrBatch = TotalBatches, FailedSendErr);
        exit(IsSuccessful);
    end;

    local procedure StoreLastExportedItemLedgerEntryNo(var ItemLedgerEntry: Record "Item Ledger Entry"; var FashionWAIRSetup: Record "Fashion-WAIR Setup"; IsSuccessful: Boolean)
    begin
        if IsSuccessful and (ItemLedgerEntry."Entry No." >= FashionWAIRSetup."Last ILE No. Stock Mutations") then begin
            FashionWAIRSetup.Validate("Last ILE No. Stock Mutations", ItemLedgerEntry."Entry No.");
            FashionWAIRSetup.Modify(true);
        end;
    end;

    local procedure MapDocumentType(ItemLedgerEntryType: Enum "Item Ledger Entry Type") WairDocumentType: Enum Wair.Connector.Api.Stock."Document Type WRG"
    begin
        case ItemLedgerEntryType of
            ItemLedgerEntryType::Purchase:
                WairDocumentType := WairDocumentType::Purchase;
            ItemLedgerEntryType::Sale:
                WairDocumentType := WairDocumentType::Sales;
            ItemLedgerEntryType::"Positive Adjmt.", ItemLedgerEntryType::"Negative Adjmt.", ItemLedgerEntryType::Consumption,
                    ItemLedgerEntryType::Output, ItemLedgerEntryType::"Assembly Consumption", ItemLedgerEntryType::"Assembly Output":
                WairDocumentType := WairDocumentType::"Stock Adjustment";
            ItemLedgerEntryType::Transfer:
                WairDocumentType := WairDocumentType::Transfer;
            ItemLedgerEntryType::" ":
                WairDocumentType := WairDocumentType::Other;
        end;
    end;

    local procedure FillStockMutationFromItemLedgerEntry(ItemLedgerEntry: Record "Item Ledger Entry"; var StockMutationWRG: Record "Stock Mutation WRG" temporary)
    begin
        StockMutationWRG.Init();
        StockMutationWRG.Validate("Stock Mutation Id", ItemLedgerEntry.SystemId);
        StockMutationWRG.Validate(Code, Format(ItemLedgerEntry."Entry No."));
        StockMutationWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(ItemLedgerEntry."Location Code"));
        StockMutationWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(ItemLedgerEntry."Item No.", ItemLedgerEntry."Variant Code"));
        StockMutationWRG.Validate("Stock Mutation DateTime", CreateDateTime(ItemLedgerEntry."Posting Date", 120000T));
        StockMutationWRG.Validate("Document Type", MapDocumentType(ItemLedgerEntry."Entry Type"));
        StockMutationWRG.Validate(Quantity, ItemLedgerEntry.Quantity);
    end;
    #endregion Stock Mutations

    local procedure GetWAIRSetup(var FashionWAIRSetup: Record "Fashion-WAIR Setup")
    var
        SetupMissingErr: Label 'Fashion-WAIR Connector not set up. Please run the setup wizard first.';
    begin
        if not FashionWAIRSetup.Get() then
            Error(SetupMissingErr);
    end;

    local procedure GetFNSetup(var FashionSetup: Record "BET FN Fashion Setup")
    var
        SetupMissingErr: Label 'Fashion not set up. Please run the setup wizard first.';
    begin
        if not FashionSetup.Get() then
            Error(SetupMissingErr);
    end;

    local procedure CommitAndLogExport(var WAIREventLog: Record "WAIR Event Log"; IsSuccessful: Boolean; TotalRecords: Integer; ShowMessage: Boolean; ExportFailedMessage: Text)
    var
        SuppressCommit: Boolean;
    begin
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);

        OnBeforeCommitExport(SuppressCommit, ShowMessage);
        if not SuppressCommit then
            Commit(); // commit to save progress
        if not IsSuccessful and ShowMessage then
            Message(ExportFailedMessage);
    end;

    local procedure GetLastSLSRPTEntryNo(FromEntryNo: Integer; var LastEntryNo: Integer): Boolean
    var
        SLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
    begin
        SLSRPTStatisticEnt.Reset();
        SLSRPTStatisticEnt.SetFilter("Entry No.", '>=%1', FromEntryNo);
        SLSRPTStatisticEnt.SetLoadFields("Entry No.");
        if SLSRPTStatisticEnt.FindLast() then
            LastEntryNo := SLSRPTStatisticEnt."Entry No."
        else
            exit(false);

        exit(true);
    end;


    var
        WAIRManagement: Codeunit "WAIR Management";
        WAIRInterfaceType: Enum "WAIR Interface Type";
        WAIRTransactionType: Enum "WAIR Transaction Type";
        WAIREventType: Enum "WAIR Event Type";
        WAIRDataType: Enum "WAIR Data Type";
        WAIRResult: Enum "WAIR Result";
        CurrCodeLblTok: Label 'LOCAL', Locked = true;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnBeforeExportSalesSLSRPT(var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var IsHandled: Boolean; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary; var DiscountWRG: Record "Discount WRG" temporary)
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportSalesSLSRPT2(var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var IsHandled: Boolean; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary)
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnBeforeExportSalesILE(var ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary; var DiscountWRG: Record "Discount WRG" temporary)
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportSalesILE2(var ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportStockMutations(var ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean; var StockMutationWRG: Record "Stock Mutation WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesOrderLineBufferFromSLSRPTOnBeforeInsertBuffer(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesOrderLineBufferFromILEOnBeforeInsertBuffer(ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesOrderBufferFromSLSRPTOnBeforeInsertBuffer(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderWRG: Record "Sales Order WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesOrderBufferFromILEOnBeforeInsertBuffer(ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderWRG: Record "Sales Order WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportStockMutationsOnBeforeFindItemLedgerEntries(var ItemLedgerEntry: Record "Item Ledger Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportStockMutationsOnBeforeInsertBuffer(ItemLedgerEntry: Record "Item Ledger Entry"; var StockMutationWRG: Record "Stock Mutation WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportSalesOnBeforeFindItemLedgerEntries(var ItemLedgerEntry: Record "Item Ledger Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportSalesOnBeforeFindSLSRPTStatisticEntries(var BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrderBufferFromILE(ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderWRG: Record "Sales Order WRG" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrderBufferFromSLSRPT(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderWRG: Record "Sales Order WRG" temporary; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnExportSalesOnBeforeProcessSLSRPTEntry(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary; var DiscountWRG: Record "Discount WRG" temporary; var IsHandled: Boolean)
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportSalesOnBeforeProcessSLSRPTEntry2(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnExportSalesOnBeforeProcessItemLedgerEntry(ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary; var DiscountWRG: Record "Discount WRG" temporary; var IsHandled: Boolean)
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportSalesOnBeforeProcessItemLedgerEntry2(ItemLedgerEntry: Record "Item Ledger Entry"; var SalesOrderWRG: Record "Sales Order WRG" temporary; var SalesOrderLineWRG: Record "Sales Order Line WRG" temporary; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnBeforeCreateSalesOrderDiscountBufferFromILE(ItemLedgerEntry: Record "Item Ledger Entry"; var DiscountWRG: Record "Discount WRG" temporary; var IsHandled: Boolean)
#pragma warning restore AL0432
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrderDiscountBufferOnBeforeGetDefaultDiscountReasonILE(ItemLedgerEntry: Record "Item Ledger Entry"; var WAIRDiscountReason: Record "WAIR Discount Reason"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnBeforeCreateSalesOrderDiscountBufferFromSLSRPT(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var DiscountWRG: Record "Discount WRG" temporary; var IsHandled: Boolean)
#pragma warning restore AL0432
    begin
    end;

    [Obsolete('Pending removal - Deprecated in WAIR Api(will be removed in [31.1])', '29.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrderDiscountBufferOnBeforeGetDefaultDiscountReasonSLSRPT(BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent"; var WAIRDiscountReason: Record "WAIR Discount Reason"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCommitExport(var SuppressCommit: Boolean; var ShowMessage: Boolean)
    begin
    end;
}