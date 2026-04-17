codeunit 5232597 "BET FN Cons. Cleanup Mgt."
{
    Permissions = tabledata "BET FN Cons. Cleanup Entry" = rmi,
                      tabledata "BET FN EDI Export Entry" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Item Ledger Entry Temp" = rd,
                      tabledata "Item" = r,
                      tabledata "Item Application Entry" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Purch. Cr. Memo Line" = r,
                      tabledata "Purch. Inv. Line" = r,
                      tabledata "Purch. Rcpt. Line" = r,
                      tabledata "Purchase Header" = rmid,
                      tabledata "Purchase Line" = rm,
                      tabledata "Return Shipment Line" = r,
                      tabledata "Vendor Ledger Entry" = r;
    Access = Public;

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Check if the vendor document number is not already used for the given vendor and document type.
    /// </summary>
    /// <param name="VendorNo">the vendor</param>
    /// <param name="DocumentType">the document type (must be invoice oder credit memo</param>
    /// <param name="VendorDocumentNo">the vendor document number</param>
    /// <returns>true if the vendor document number is not already used, false otherwise</returns>
    procedure CheckVendorDocumentNo(VendorNo: Code[20]; DocumentType: Enum "Purchase Document Type"; VendorDocumentNo: Code[20]): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        DocumentTypeMustBeInvoiceOrCrMemoErr: Label 'Document type must be %1 or %2.', Comment = '%1 invoice, %2 credit memo';
        VendorMustNoBeEmptyErr: Label 'Vendor No. must not be empty.';
        VendorDocumentNoMustNoBeEmptyErr: Label 'Vendor Document No. must not be empty.';
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;

        OnBeforeCheckVendorDocumentNo(VendorNo, DocumentType, VendorDocumentNo, Result, IsHandled);

        if IsHandled then
            exit(Result);

        if not (DocumentType in [DocumentType::"Invoice", DocumentType::"Credit Memo"]) then
            Error(DocumentTypeMustBeInvoiceOrCrMemoErr, DocumentType::"Invoice", DocumentType::"Credit Memo");

        if VendorNo = '' then
            Error(VendorMustNoBeEmptyErr);

        if VendorDocumentNo = '' then
            Error(VendorDocumentNoMustNoBeEmptyErr);

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("Document Type", DocumentType);
        PurchaseHeader.SetRange("Buy-from Vendor No.", VendorNo);

        if DocumentType = DocumentType::"Invoice" then
            PurchaseHeader.SetRange("Vendor Invoice No.", VendorDocumentNo)
        else
            PurchaseHeader.SetRange("Vendor Cr. Memo No.", VendorDocumentNo);

        if not PurchaseHeader.IsEmpty() then
            exit(false);

        VendorLedgerEntry.Reset();

        if DocumentType = DocumentType::"Invoice" then
            VendorLedgerEntry.SetRange("Document Type", VendorLedgerEntry."Document Type"::Invoice)
        else
            VendorLedgerEntry.SetRange("Document Type", VendorLedgerEntry."Document Type"::"Credit Memo");

        VendorLedgerEntry.SetRange("Vendor No.", VendorNo);
        VendorLedgerEntry.SetRange("External Document No.", VendorDocumentNo);

        exit(VendorLedgerEntry.IsEmpty());
    end;

    /// <summary>
    /// Finds all item ledger entries to cleanup for the given vendor and posting date.
    /// </summary>
    /// <param name="VendorNo">the vendor no.</param>
    /// <param name="PostingDateFilter">the posting date filter for the item ledger entries</param>
    /// <param name="PostingDate">the posting date for clean up posting</param>
    /// <param name="VendorInvoiceNo">the vendor invoice no. (if a purchase invoice will be created)</param>
    /// <param name="VendorCrMemoNo">the vendor credit memo no. (if a purchase credit memo will be created)</param>
    /// <param name="OpenPage">if true, the created documents will be opened and a message is shown, otherwise the created documents will not be openend</param>
    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; OpenPage: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TempPurchaseHeader: Record "Purchase Header" temporary;
        PurchaseHeader: Record "Purchase Header";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNConsignmentCleanup: Codeunit "BET FN Consignment Cleanup";
        PageManagement: Codeunit "Page Management";
        DocumentsWereCreatedMsg: Label '%1 Documents were created.', Comment = '%1 number of documents';
        NoDocumentWereCreatedMsg: Label 'No documents were created.';
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        BETFNConsignmentCleanup.FindItemLedgerEntriesToCleanup(VendorNo, PostingDateFilter, PostingDate, VendorInvoiceNo, VendorCrMemoNo, TempPurchaseHeader);

        TempPurchaseHeader.Reset();

        if not TempPurchaseHeader.Find('-') then begin
            if OpenPage then
                Message(NoDocumentWereCreatedMsg);

            exit;
        end;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Post Cons. Cleanup Documents" then begin
            Commit();   // don't rollback the document creation
            BETFNConsignmentCleanup.PostPurchaseDocuments(TempPurchaseHeader)
        end else
            if OpenPage then
                repeat
                    PurchaseHeader.Get(TempPurchaseHeader."Document Type", TempPurchaseHeader."No.");   // must exist

                    PageManagement.PageRun(PurchaseHeader);
                until TempPurchaseHeader.Next() = 0;

        if OpenPage then
            Message(DocumentsWereCreatedMsg, TempPurchaseHeader.Count());
    end;

    /// <summary>
    /// Finds all item ledger entries to cleanup for the given vendor and posting date. Creates purchase invoice or credit memo if needed
    /// </summary>
    /// <param name="VendorNo">the vendor no.</param>
    /// <param name="PostingDateFilter">the posting date filter for the item ledger entries</param>
    /// <param name="PostingDate">the posting date for clean up posting</param>
    /// <param name="VendorInvoiceNo">the vendor invoice no. (if a purchase invoice will be created)</param>
    /// <param name="VendorCrMemoNo">the vendor credit memo no. (if a purchase credit memo will be created)</param>
    /// <param name="TempPurchaseHeader"></param>
    /// <param name="PaymentMethodCode"></param>
    /// <returns>true if at least one document was created, otherwise false</returns>
    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; var TempPurchaseHeader: Record "Purchase Header" temporary; PaymentMethodCode: Code[10]): Boolean
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        TempBETFNItemLedgerEntryTemp: Record "BET FN Item Ledger Entry Temp" temporary;
        BETFNFindCCleanupEntr: Query "BET FN Find C. Cleanup Entr.";
        RecordCount: Integer;
        ProgressDialog: Dialog;
        ProgressDialogTxt: Label 'Finding Item Ledger Entries to clean up #1##### ...', Comment = 'progress dialog #1 current record';
    begin
        Clear(BETFNFindCCleanupEntr);
        BETFNFindCCleanupEntr.SetRange(Vendor_No_, VendorNo);
        BETFNFindCCleanupEntr.SetRange(Positive, false);
        BETFNFindCCleanupEntr.SetRange(Open, false);    // if the entry is still open, there will be no full application to check
        BETFNFindCCleanupEntr.SetFilter(Posting_Date, PostingDateFilter);
        BETFNFindCCleanupEntr.SetFilter(Entry_Type, '%1|%2', ItemLedgerEntry."Entry Type"::"Negative Adjmt.", ItemLedgerEntry."Entry Type"::Purchase);
        BETFNFindCCleanupEntr.SetRange(BET_FN_Retail_Consignment_Type, ItemLedgerEntry."BET FN Retail Consignment Type"::"Consignment (Inventory)");
        BETFNFindCCleanupEntr.Open();

        RecordCount := 0;
        ProgressDialog.Open(ProgressDialogTxt, RecordCount);

        while BETFNFindCCleanupEntr.Read() do begin
            RecordCount += 1;
            ProgressDialog.Update(1, RecordCount);

            if IsItemLedgerEntryToCheck(BETFNFindCCleanupEntr) then begin
                ItemLedgerEntry.Get(BETFNFindCCleanupEntr.Entry_No_);   // must exist

                TempBETFNItemLedgerEntryTemp.Reset();
                TempBETFNItemLedgerEntryTemp.DeleteAll();

                FindAllAppliedEntries(ItemLedgerEntry, TempBETFNItemLedgerEntryTemp);

                ProcessItemLedgerEntryAndApplications(VendorNo, PostingDate, VendorInvoiceNo, VendorCrMemoNo, ItemLedgerEntry, TempBETFNItemLedgerEntryTemp, TempPurchaseHeader, PaymentMethodCode);
            end;
        end;

        ProgressDialog.Close();

        TempPurchaseHeader.Reset();

        exit(not TempPurchaseHeader.IsEmpty());
    end;

    /// <summary>
    /// Posts all purchase documents in the given temporary purchase header table. Does a Commit after each document.
    /// </summary>
    /// <param name="TempPurchaseHeader">the documents to post</param>
    procedure PostPurchaseDocuments(var TempPurchaseHeader: Record "Purchase Header" temporary)
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.Find('-');   // must exist

        repeat
            PurchaseHeader.ReadIsolation := PurchaseHeader.ReadIsolation::UpdLock;
            PurchaseHeader.Get(TempPurchaseHeader."Document Type", TempPurchaseHeader."No.");   // must exist

            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
            Commit();  // commit after each document to isolate posting transactions
        until TempPurchaseHeader.Next() = 0;
    end;

    /// <summary>
    /// Starts the consignment cleanup process for the given vendor.
    /// </summary>
    /// <param name="VendorNo">the vendor no. for consignment cleanup (must not be empty)</param>
    /// <param name="OpenPage">if true, the created documents will be opened and a message is shown, otherwise the created documents will not be openend</param>
    procedure StartConsignmentCleanupFromVendor(VendorNo: Code[20]; OpenPage: Boolean)
    var
        Item: Record Item;
        BETFNConsCleanupFilter: Report "BET FN Cons. Cleanup Filter";
        PrevMonthDate: Date;
        FirstOfPrevMonth: Date;
        LastOfPrevMonth: Date;
        PostingDate: Date;
        VendorInvoiceNo: Code[20];
        VendorCrMemoNo: Code[20];
        PostingDateFilter: Text;
        VendorNoMustNoBeEmptyErr: Label 'The Vendor No. must not be empty.';
    begin
        if VendorNo = '' then
            Error(VendorNoMustNoBeEmptyErr);

        PrevMonthDate := CalcDate('<-1M>', WorkDate());
        LastOfPrevMonth := CalcDate('<CM>', PrevMonthDate);
        FirstOfPrevMonth := CalcDate('<-CM>', PrevMonthDate);

        Item.Reset();
        Item.SetRange("Date Filter", FirstOfPrevMonth, LastOfPrevMonth);

        Clear(BETFNConsCleanupFilter);
        BETFNConsCleanupFilter.SetParameters(VendorNo, LastOfPrevMonth, '', '', true);
        BETFNConsCleanupFilter.SetTableView(Item);
        BETFNConsCleanupFilter.RunModal();

        if BETFNConsCleanupFilter.IsCanceled() then
            Error('');

        BETFNConsCleanupFilter.GetData(VendorNo, PostingDate, VendorInvoiceNo, VendorCrMemoNo, PostingDateFilter);
        FindItemLedgerEntriesToCleanup(VendorNo, PostingDateFilter, PostingDate, VendorInvoiceNo, VendorCrMemoNo, OpenPage);
    end;

    /// <summary>
    /// closes the assigned consignment cleanup entry
    /// </summary>
    /// <param name="PurchaseHeader">the purchase header that is posted</param>
    /// <param name="PurchaseLine">the purchase line that is posted</param>
    /// <param name="RecordVariant">must be the created puchase invoice or credit memo line. Any other record will result in an error.</param>
    procedure HandlePurchasePost(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; RecordVariant: Variant)
    var
        PurchInvLine: Record "Purch. Inv. Line";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        BETFNConsCleanupEntry: Record "BET FN Cons. Cleanup Entry";
        RecordRef: RecordRef;
        ConsignmentCleanupEntryNo: Integer;
        DocumentType: Enum "BET FN Cons. Cleanup Doc. Type";
        DocumentNo: Code[20];
        DocumentLineNo: Integer;
        Quantity: Decimal;
        NotAValidRecordErr: Label 'The RecordVariant parameter is not a valid record.';
        InvalidRecordErr: Label 'The RecordVariant contains a %1 record. Only %2 and %3 records are valid.', Comment = '%1 table caption, %2 table caption, %3 table caption';
    begin
        if PurchaseHeader."BET FN Source Type" <> Database::"BET FN Cons. Cleanup Entry" then
            exit;

        if not RecordVariant.IsRecord() then
            Error(NotAValidRecordErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"Purch. Inv. Line":
                begin
                    PurchInvLine := RecordVariant;

                    if PurchInvLine.Type <> PurchInvLine.Type::Item then
                        exit;

                    // only for negative ledger entries we need to close the consignment cleanup entry
                    if PurchInvLine.Quantity >= 0 then
                        exit;

                    PurchInvLine.TestField("BET FN Source Entry No");

                    ConsignmentCleanupEntryNo := PurchInvLine."BET FN Source Entry No";
                    DocumentType := DocumentType::"Purchase Invoice";
                    DocumentNo := PurchInvLine."Document No.";
                    DocumentLineNo := PurchInvLine."Line No.";
                    Quantity := PurchInvLine.Quantity;
                end;

            Database::"Purch. Cr. Memo Line":
                begin
                    PurchCrMemoLine := RecordVariant;

                    if PurchCrMemoLine.Type <> PurchCrMemoLine.Type::Item then
                        exit;

                    // only for negative ledger entries we need to close the consignment cleanup entry
                    if PurchCrMemoLine.Quantity <= 0 then
                        exit;

                    PurchCrMemoLine.TestField("BET FN Source Entry No");

                    ConsignmentCleanupEntryNo := PurchCrMemoLine."BET FN Source Entry No";
                    DocumentType := DocumentType::"Purchase Credit Memo";
                    DocumentNo := PurchCrMemoLine."Document No.";
                    DocumentLineNo := PurchCrMemoLine."Line No.";
                    Quantity := -PurchCrMemoLine.Quantity;
                end;

            else
                Error(InvalidRecordErr, RecordRef.Caption(), PurchInvLine.TableCaption(), PurchCrMemoLine.TableCaption());
        end;

        BETFNConsCleanupEntry.ReadIsolation := BETFNConsCleanupEntry.ReadIsolation::UpdLock;
        BETFNConsCleanupEntry.Get(ConsignmentCleanupEntryNo);   // must exist

        BETFNConsCleanupEntry.TestField("Item Ledger Entry No.");
        BETFNConsCleanupEntry.TestField("Quantity to clean up");
        BETFNConsCleanupEntry.TestField("Quantity Cleaned up", 0);

        BETFNConsCleanupEntry."Document Type" := DocumentType;
        BETFNConsCleanupEntry."Document No." := DocumentNo;
        BETFNConsCleanupEntry."Document Line No." := DocumentLineNo;
        BETFNConsCleanupEntry."Quantity to clean up" := 0;
        BETFNConsCleanupEntry."Quantity Cleaned up" := Quantity;
        BETFNConsCleanupEntry."Posting Date" := PurchaseHeader."Posting Date";
        BETFNConsCleanupEntry.Modify();
    end;


    local procedure ProcessItemLedgerEntryAndApplications(VendorNo: Code[20]; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; ItemLedgerEntry: Record "Item Ledger Entry"; var TempBETFNItemLedgerEntryTemp: Record "BET FN Item Ledger Entry Temp" temporary; var TempPurchaseHeader: Record "Purchase Header" temporary; PaymentMethodCode: Code[10])
    var
        ItemLedgerEntry2: Record "Item Ledger Entry";
        BETFNConsCleanupEntry: Record "BET FN Cons. Cleanup Entry";
        ConsCleanupEntryNo: Integer;
    begin
        ConsCleanupEntryNo := 0;

        // process negative entry first, create a consignment cleanup entry for it
        if ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase then
            ProcessItemLedgerEntry(VendorNo, PostingDate, VendorInvoiceNo, VendorCrMemoNo, ItemLedgerEntry, TempPurchaseHeader, PaymentMethodCode, ItemLedgerEntry.Quantity - ItemLedgerEntry."Invoiced Quantity", ConsCleanupEntryNo)
        else begin
            InsertConsCleanupEntry(BETFNConsCleanupEntry, ItemLedgerEntry, VendorNo, ItemLedgerEntry.Quantity, PostingDate);
            ConsCleanupEntryNo := BETFNConsCleanupEntry."Entry No.";
        end;

        // process all applied ledger entries
        TempBETFNItemLedgerEntryTemp.Reset();
        TempBETFNItemLedgerEntryTemp.Find('-');   // must exist

        repeat
            ItemLedgerEntry2.Get(TempBETFNItemLedgerEntryTemp."Item Ledger Entry No.");   // must exist

            ProcessItemLedgerEntry(VendorNo, PostingDate, VendorInvoiceNo, VendorCrMemoNo, ItemLedgerEntry2, TempPurchaseHeader, PaymentMethodCode, TempBETFNItemLedgerEntryTemp."Applied Quantity", ConsCleanupEntryNo);
        until TempBETFNItemLedgerEntryTemp.Next() = 0;
    end;

    local procedure ProcessItemLedgerEntry(VendorNo: Code[20]; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; ItemLedgerEntry: Record "Item Ledger Entry"; var TempPurchaseHeader: Record "Purchase Header" temporary; PaymentMethodCode: Code[10]; QtyToInvoice: Decimal; var ConsCleanupEntryNo: Integer)
    var
        BETFNConsCleanupEntry: Record "BET FN Cons. Cleanup Entry";
    begin
        if ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt" then
            CreatePurchaseHeader(VendorNo, PostingDate, Enum::"Purchase Document Type"::Invoice, VendorInvoiceNo, PaymentMethodCode, TempPurchaseHeader)
        else begin
            ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Return Shipment");
            CreatePurchaseHeader(VendorNo, PostingDate, Enum::"Purchase Document Type"::"Credit Memo", VendorCrMemoNo, PaymentMethodCode, TempPurchaseHeader);
        end;

        if ConsCleanupEntryNo = 0 then begin
            InsertConsCleanupEntry(BETFNConsCleanupEntry, ItemLedgerEntry, VendorNo, QtyToInvoice, PostingDate);
            ConsCleanupEntryNo := BETFNConsCleanupEntry."Entry No.";
        end;

        CreatePurchInvOrCrMemoLine(TempPurchaseHeader, ItemLedgerEntry, QtyToInvoice, ConsCleanupEntryNo);
    end;

    local procedure CreatePurchInvOrCrMemoLine(PurchaseHeader: Record "Purchase Header"; ItemLedgerEntry: Record "Item Ledger Entry"; Quantity: Decimal; ConsCleanupEntryNo: Decimal)
    var
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        ReturnShipmentLine: Record "Return Shipment Line";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        ItemLedgerEntry.TestField("Entry No.");
        ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
        ItemLedgerEntry.TestField("Document No.");
        ItemLedgerEntry.TestField("Document Line No.");

        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");

        if ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt" then begin
            PurchRcptLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No."); // must exist
            PurchRcptLine.InsertInvLineFromRcptLine(PurchaseLine);
        end else begin
            ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Return Shipment");
            ReturnShipmentLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No."); // must exist
            ReturnShipmentLine.InsertInvLineFromRetShptLine(PurchaseLine);
            Quantity := -Quantity;
        end;

        PurchaseLine.Validate(Quantity, Quantity);

        // make sure to use the current unit price for unit cost calculation, CalcGrossSalesPrice_FN uses the field Expected Receipt Date as the price date
        PurchaseLine."Expected Receipt Date" := PurchaseHeader."Posting Date";
        BETFNPurchaseLineFunctions.CalcGrossSalesPrice_FN(PurchaseLine);

        PurchaseLine."BET FN Source Type" := Database::"BET FN Cons. Cleanup Entry";
        PurchaseLine."BET FN Source Subtype" := 0;
        PurchaseLine."BET FN Source No" := '';
        PurchaseLine."BET FN Source Line No" := 0;
        PurchaseLine."BET FN Source Entry No" := ConsCleanupEntryNo;

        OnCreatePurchInvOrCrMemoLineBeforeModifyPurchaseLine(PurchaseHeader, ItemLedgerEntry, Quantity, ConsCleanupEntryNo, PurchaseLine);

        PurchaseLine.Modify();
    end;

    local procedure InsertConsCleanupEntry(var BETFNConsCleanupEntry: Record "BET FN Cons. Cleanup Entry"; ItemLedgerEntry: Record "Item Ledger Entry"; VendorNo: Code[20]; QtyToCleanUp: Decimal; PostingDate: Date)
    begin
        ItemLedgerEntry.TestField("Entry No.");

        if ItemLedgerEntry."Entry Type" <> ItemLedgerEntry."Entry Type"::"Negative Adjmt." then begin
            ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.TestField("Document No.");
            ItemLedgerEntry.TestField("Document Line No.");
        end else
            ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::"Negative Adjmt.");

        // all other fields are filled upon invoice or cr. memo posting (except for negative adjustments)
        Clear(BETFNConsCleanupEntry);
        BETFNConsCleanupEntry."Item Ledger Entry No." := ItemLedgerEntry."Entry No.";
        BETFNConsCleanupEntry."Vendor No." := VendorNo;

        if ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase then
            BETFNConsCleanupEntry."Quantity to clean up" := QtyToCleanUp
        else begin
            BETFNConsCleanupEntry."Quantity to clean up" := 0;
            BETFNConsCleanupEntry."Quantity Cleaned up" := QtyToCleanUp;
            BETFNConsCleanupEntry."Posting Date" := PostingDate;
        end;

        OnInsertConsCleanupEntryBeforeInsertConsignmentCleanupEntry(ItemLedgerEntry, VendorNo, QtyToCleanUp, PostingDate, BETFNConsCleanupEntry);
        BETFNConsCleanupEntry.Insert();
    end;

    local procedure IsItemLedgerEntryToCheck(BETFNFindCCleanupEntr: Query "BET FN Find C. Cleanup Entr."): Boolean
    var
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        Result: Boolean;
        IsHandled: Boolean;
    begin
        // if the entry is competely invoiced, we do not need to check it
        if (BETFNFindCCleanupEntr.Entry_Type = BETFNFindCCleanupEntr.Entry_Type::Purchase) and (BETFNFindCCleanupEntr.Quantity = BETFNFindCCleanupEntr.Invoiced_Quantity) then
            exit(false);

        // if the entry already has a cleanup entry, we do not need to check it
        if BETFNFindCCleanupEntr.Item_Ledger_Entry_No_ <> 0 then
            exit(false);

        if BETFNFindCCleanupEntr.Entry_Type = BETFNFindCCleanupEntr.Entry_Type::Purchase then begin
            BETFNEDIExportEntry.Reset();
            BETFNEDIExportEntry.SetCurrentKey("Purch. Diff. Ord neg. Entry No", "EDI Export Entry Type");
            BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
            BETFNEDIExportEntry.SetRange("Purch. Diff. Ord neg. Entry No", BETFNFindCCleanupEntr.Entry_No_);

            if not BETFNEDIExportEntry.IsEmpty() then
                // if the entry is part of a customer return posting, we do not need to check it
                exit(false)
            else
                // check the document (if there is any), the field "Purch. Diff. Ord neg. Entry No" may not be filled in older databases
                if not IsItemLedgerEntryToCheckDocument(BETFNFindCCleanupEntr) then
                    exit(false);
        end;

        IsHandled := false;
        Result := false;

        OnAfterIsItemLedgerEntryToCheck(BETFNFindCCleanupEntr, Result, IsHandled);

        if IsHandled then
            exit(Result);

        exit(true);
    end;

    local procedure IsItemLedgerEntryToCheckDocument(BETFNFindCCleanupEntr: Query "BET FN Find C. Cleanup Entr."): Boolean
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        ReturnShipmentLine: Record "Return Shipment Line";
        PurchaseLine: Record "Purchase Line";
        SourceType: Integer;
        SourceEntryNo: Integer;
    begin
        case BETFNFindCCleanupEntr.Document_Type of
            BETFNFindCCleanupEntr.Document_Type::"Purchase Receipt":
                begin
                    if not PurchRcptLine.Get(BETFNFindCCleanupEntr.Document_No_, BETFNFindCCleanupEntr.Document_Line_No_) then
                        exit(true);

                    SourceType := PurchRcptLine."BET FN Source Type";
                    SourceEntryNo := PurchRcptLine."BET FN Source Entry No";
                end;

            BETFNFindCCleanupEntr.Document_Type::"Purchase Return Shipment":
                begin
                    if not ReturnShipmentLine.Get(BETFNFindCCleanupEntr.Document_No_, BETFNFindCCleanupEntr.Document_Line_No_) then
                        exit(true);

                    if ReturnShipmentLine."Return Order No." = '' then
                        exit(true);

                    if not PurchaseLine.Get(PurchaseLine."Document Type"::"Return Order", ReturnShipmentLine."Return Order No.", ReturnShipmentLine."Return Order Line No.") then
                        exit(true);

                    SourceType := PurchaseLine."BET FN Source Type";
                    SourceEntryNo := PurchaseLine."BET FN Source Entry No";
                end;

            else
                exit(true);
        end;

        if (SourceType = Database::"BET FN EDI Export Entry") and (SourceEntryNo <> 0) then
            exit(false);

        exit(true);
    end;

    local procedure FindAllAppliedEntries(ItemLedgerEntry: Record "Item Ledger Entry"; var BETFNItemLedgerEntryTemp: Record "BET FN Item Ledger Entry Temp")
    var
        ItemApplicationEntry: Record "Item Application Entry";
        ItemApplicationEntry2: Record "Item Application Entry";
        InboundItemLedgerEntry: Record "Item Ledger Entry";
        AppliedQuantity: Decimal;
    begin
        ItemLedgerEntry.TestField("Entry No.");
        ItemLedgerEntry.TestField(Positive, false);
        ItemLedgerEntry.TestField(Open, false);

        if not (ItemLedgerEntry."Entry Type" in [ItemLedgerEntry."Entry Type"::"Negative Adjmt.", ItemLedgerEntry."Entry Type"::Purchase]) then
            Error('');

        ItemApplicationEntry.Reset();
        ItemApplicationEntry.SetCurrentKey("Outbound Item Entry No.");
        ItemApplicationEntry.SetRange("Outbound Item Entry No.", ItemLedgerEntry."Entry No.");
        ItemApplicationEntry.SetFilter("Inbound Item Entry No.", '<>0');
        ItemApplicationEntry.FindSet(); // must exist

        repeat
            InboundItemLedgerEntry.Get(ItemApplicationEntry."Inbound Item Entry No.");
            InboundItemLedgerEntry.TestField(Positive, true);

            // see codeunit 5801 "Show Applied Entries"
            if -ItemApplicationEntry.Quantity * InboundItemLedgerEntry.Quantity >= 0 then
                // if there are other applications than Purchase or transfer, we cannot do anything
                case InboundItemLedgerEntry."Entry Type" of
                    InboundItemLedgerEntry."Entry Type"::Purchase:
                        begin
                            InboundItemLedgerEntry.TestField("Document Type", InboundItemLedgerEntry."Document Type"::"Purchase Receipt");

                            if CanItemLedgerEntryBeCleanedUp(InboundItemLedgerEntry) then begin
                                BETFNItemLedgerEntryTemp.Init();
                                BETFNItemLedgerEntryTemp."Item Ledger Entry No." := InboundItemLedgerEntry."Entry No.";
                                BETFNItemLedgerEntryTemp."Applied Quantity" := -ItemApplicationEntry.Quantity;
                                BETFNItemLedgerEntryTemp.Insert();
                            end;
                        end;

                    InboundItemLedgerEntry."Entry Type"::Transfer:
                        begin
                            AppliedQuantity := -ItemApplicationEntry.Quantity;

                            ItemApplicationEntry2.Reset();
                            ItemApplicationEntry2.SetCurrentKey("Item Ledger Entry No.", "Inbound Item Entry No.", "Outbound Item Entry No.");
                            ItemApplicationEntry2.SetRange("Item Ledger Entry No.", InboundItemLedgerEntry."Entry No.");
                            ItemApplicationEntry2.SetRange("Inbound Item Entry No.", InboundItemLedgerEntry."Entry No.");
                            ItemApplicationEntry2.SetFilter("Outbound Item Entry No.", '<>0');
                            ItemApplicationEntry2.FindFirst();
                            ItemApplicationEntry2.TestField("BET FN Fashion Old Entry No");

                            if ItemApplicationEntry2.Quantity < AppliedQuantity then
                                AppliedQuantity := ItemApplicationEntry2.Quantity;

                            repeat
                                ItemApplicationEntry2.Reset();
                                ItemApplicationEntry2.SetCurrentKey("Item Ledger Entry No.", "Inbound Item Entry No.");
                                ItemApplicationEntry2.SetRange("Item Ledger Entry No.", ItemApplicationEntry2."BET FN Fashion Old Entry No");
                                ItemApplicationEntry2.SetRange("Inbound Item Entry No.", ItemApplicationEntry2."BET FN Fashion Old Entry No");
                                ItemApplicationEntry2.FindFirst();

                                if ItemApplicationEntry2.Quantity < AppliedQuantity then
                                    AppliedQuantity := ItemApplicationEntry2.Quantity;
                            until ItemApplicationEntry2."BET FN Fashion Old Entry No" = 0;

                            ItemLedgerEntry.Get(ItemApplicationEntry2."Item Ledger Entry No."); // must exist

                            // if there are other applications than Purchase, we cannot do anything
                            if ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase then
                                if CanItemLedgerEntryBeCleanedUp(ItemLedgerEntry) then begin
                                    ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Receipt");

                                    if not BETFNItemLedgerEntryTemp.Get(ItemLedgerEntry."Entry No.") then begin
                                        BETFNItemLedgerEntryTemp.Init();
                                        BETFNItemLedgerEntryTemp."Item Ledger Entry No." := ItemLedgerEntry."Entry No.";
                                        BETFNItemLedgerEntryTemp."Applied Quantity" := AppliedQuantity;
                                        BETFNItemLedgerEntryTemp.Insert();
                                    end else begin
                                        BETFNItemLedgerEntryTemp."Applied Quantity" += AppliedQuantity;
                                        BETFNItemLedgerEntryTemp.Modify();
                                    end;
                                end;
                        end;
                end;
        until ItemApplicationEntry.Next() = 0;
    end;

    local procedure CanItemLedgerEntryBeCleanedUp(ItemLedgerEntry: Record "Item Ledger Entry"): Boolean
    begin
        ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
        ItemLedgerEntry.TestField(Positive);
        ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Receipt");

        exit(true);
    end;

    local procedure CreatePurchaseHeader(VendorNo: Code[20]; PostingDate: Date; DocumentType: Enum "Purchase Document Type"; VendorDocumentNo: Code[20]; PaymentMethodCode: Code[10]; var TempPurchaseHeader: Record "Purchase Header" temporary)
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InvalidDocumentTypeErr: Label 'The Document Type %1 is invalid.', Comment = '%1 document type';
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.SetRange("Document Type", DocumentType);

        if TempPurchaseHeader.Find('-') then
            exit;

        BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

        if BETFNEDISetup."Def. Order Type Purch. Diff" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("Def. Order Type Purch. Diff"));

        Clear(PurchaseHeader);
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader."Document Type" := DocumentType;
        OnCreatePurchaseHeaderBeforeInsertPurchaseHeader(VendorNo, PostingDate, DocumentType, VendorDocumentNo, PaymentMethodCode, PurchaseHeader);
        PurchaseHeader.Insert(true);

        PurchaseHeader.Validate("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.Validate("Document Date", PostingDate);
        PurchaseHeader.Validate("Posting Date", PostingDate);

        if PaymentMethodCode <> '' then begin
            PurchaseHeader.Validate("Payment Method Code", PaymentMethodCode);
            PurchaseHeader.TestField("Bal. Account No.");
        end;

        PurchaseHeader.Validate("BET FN Order Type Variable", BETFNEDISetup."Def. Order Type Purch. Diff");
        PurchaseHeader.Validate("BET FN Supplier Condition", '');

        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::"Invoice":
                begin
                    PurchaseHeader.Validate("Vendor Invoice No.", VendorDocumentNo);
                    PurchaseHeader.TestField("Vendor Invoice No.");
                end;

            PurchaseHeader."Document Type"::"Credit Memo":
                begin
                    PurchaseHeader.Validate("Vendor Cr. Memo No.", VendorDocumentNo);
                    PurchaseHeader.TestField("Vendor Cr. Memo No.");
                end;

            else
                Error(InvalidDocumentTypeErr, PurchaseHeader."Document Type");
        end;

        PurchaseHeader."BET FN Source Type" := Database::"BET FN Cons. Cleanup Entry";

        OnCreatePurchaseHeaderBeforeModifyPurchaseHeader(VendorNo, PostingDate, DocumentType, VendorDocumentNo, PaymentMethodCode, PurchaseHeader);
        PurchaseHeader.Modify();

        TempPurchaseHeader := PurchaseHeader;
        TempPurchaseHeader.Insert();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckVendorDocumentNo(VendorNo: Code[20]; DocumentType: Enum "Purchase Document Type"; VendorDocumentNo: Code[20]; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchInvOrCrMemoLineBeforeModifyPurchaseLine(PurchaseHeader: Record "Purchase Header"; ItemLedgerEntry: Record "Item Ledger Entry"; Quantity: Decimal; ConsCleanupEntryNo: Decimal; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertConsCleanupEntryBeforeInsertConsignmentCleanupEntry(ItemLedgerEntry: Record "Item Ledger Entry"; VendorNo: Code[20]; QtyToCleanUp: Decimal; PostingDate: Date; var BETFNConsCleanupEntry: Record "BET FN Cons. Cleanup Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterIsItemLedgerEntryToCheck(BETFNFindCCleanupEntr: Query "BET FN Find C. Cleanup Entr."; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseHeaderBeforeInsertPurchaseHeader(VendorNo: Code[20]; PostingDate: Date; DocumentType: Enum "Purchase Document Type"; VendorDocumentNo: Code[20]; PaymentMethodCode: Code[10]; var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseHeaderBeforeModifyPurchaseHeader(VendorNo: Code[20]; PostingDate: Date; DocumentType: Enum "Purchase Document Type"; VendorDocumentNo: Code[20]; PaymentMethodCode: Code[10]; var PurchaseHeader: Record "Purchase Header")
    begin
    end;
}