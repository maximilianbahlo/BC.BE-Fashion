/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079295 "BET FN Item Request Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Generic Matrix" = d,
        tabledata "BET FN Identification Card" = r,
        tabledata "BET FN Item Request Head Arch" = ri,
        tabledata "BET FN Item Request Header" = rmi,
        tabledata "BET FN Item Request Line" = rmid,
        tabledata "BET FN Item Request Line Arch" = i,
        tabledata "BET FN Item Request Setup" = r,
        tabledata "BET FN Item Search" = r,
        tabledata "Item Reference" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        OpenMatrix: Boolean;

    /// <summary>
    /// Opens the Item Search Page and creates a new Item Request Line.
    /// </summary>
    /// /// <param name="BETFNItemRequestLine">The selected Item Request Line</param>
    procedure CallItemSearch(var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        BETFNItemSearch: Record "BET FN Item Search";
        BETFNItemSearchPage: Page "BET FN Items Search";
        DocumentNo: Code[20];
    begin
        DocumentNo := BETFNItemRequestLine."Document No.";

        BETFNItemSearchPage.SetTableView(BETFNItemSearch);
        BETFNItemSearchPage.SetRecord(BETFNItemSearch);
        BETFNItemSearchPage.LookupMode(true);
        if BETFNItemSearchPage.RunModal() = Action::LookupOK then begin
            BETFNItemSearchPage.GetRecord(BETFNItemSearch);
            CreateItemRequestLineFromItemSearch(BETFNItemSearch, DocumentNo);
        end;
    end;
    /// <summary>
    /// Opens a Matrix in modal mode and saves the selected records in the Item Request lines.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The selected Item Request Line</param>
    /// <param name="ItemNo">The number of the item</param>
    procedure OpenMatrixFromItemRequestLine(var BETFNItemRequestLine: Record "BET FN Item Request Line"; ItemNo: Code[20])
    var
        BETFNGenericMatrixSaveSelection: Record "BET FN Generic Matrix";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNGenericMatrixPage: Page "BET FN Generic Matrix";
    begin
        BETFNItemRequestSetup.Get();
        Clear(BETFNGenericMatrixPage);

        BETFNGenericMatrixPage.LookupMode(true);
        BETFNGenericMatrixPage.CallCreateMatrix(BETFNItemRequestSetup."Availability Location Group", ItemNo, BETFNItemRequestLine."Size Run", BETFNItemRequestLine.Colour, WorkDate(), BETFNItemRequestLine."Location Code");
        BETFNGenericMatrixPage.InsertSelectionInMatrix(BETFNItemRequestLine."Document No.");

        if BETFNGenericMatrixPage.RunModal() = Action::LookupOK then begin
            BETFNGenericMatrixSaveSelection.DeleteAll();
            BETFNGenericMatrixPage.InsertSelectionInItemRequest(BETFNItemRequestLine."Document No.");
        end;
    end;

    /// <summary>
    /// Opens a Matrix in modal mode and saves the selected records in the Item Request lines.
    /// </summary>
    /// <param name="BETFNItemRequestHeader">The selected Item Request Header</param>
    procedure OpenMatrixFromItemRequestHeader(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNGenericMatrixPage: Page "BET FN Generic Matrix";
    begin
        BETFNItemRequestSetup.Get();
        Clear(BETFNGenericMatrixPage);

        BETFNGenericMatrixPage.CallCreateMatrix(BETFNItemRequestSetup."Availability Location Group", BETFNItemRequestHeader."Item No.", BETFNItemRequestHeader."Size Run", BETFNItemRequestHeader.Colour, WorkDate(), BETFNItemRequestHeader."Location Code");
        BETFNGenericMatrixPage.InsertSelectionInMatrix(BETFNItemRequestHeader."No.");

        BETFNGenericMatrixPage.LookupMode(true);
        if BETFNGenericMatrixPage.RunModal() = Action::LookupOK then
            BETFNGenericMatrixPage.InsertSelectionInItemRequest(BETFNItemRequestHeader."No.");
    end;

    procedure SearchContact(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        TempBETFNCustomerSearch: Record "BET FN Customer Search" temporary;
        SearchCustomerPage: Page "BET FN Cust Search";
    begin
        TempBETFNCustomerSearch.Reset();
        SearchCustomerPage.SetRecord(TempBETFNCustomerSearch);
        SearchCustomerPage.SetTableView(TempBETFNCustomerSearch);
        SearchCustomerPage.LookupMode(true);
        if SearchCustomerPage.RunModal() = Action::LookupOK then begin
            SearchCustomerPage.GetRecord(TempBETFNCustomerSearch);
            BETFNItemRequestHeader.Validate("Contact No.", TempBETFNCustomerSearch."Customer No.");
        end;
    end;

    procedure RefreshCustomerData(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    begin
        BETFNItemRequestHeader.TestField("Contact No.");
        BETFNItemRequestHeader.Validate("Contact No.");
    end;

    // -------------------------------------- Item Scanning --------------------------------------

    internal procedure ProcessItemRequestScan(BETFNItemRequestHeader: Record "BET FN Item Request Header"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
        OnBeforeProcessItemRequestScan(BETFNItemRequestHeader, TempScanDocumentBuffer);
        if TempScanDocumentBuffer.Barcode = '' then
            exit;

        SetOpenMatrix(TempScanDocumentBuffer."Open Matrix");
        CreateItemRequestFromScanfield(TempScanDocumentBuffer.Barcode, BETFNItemRequestHeader, TempScanDocumentBuffer.Cancel);
        OnAfterProcessItemRequestScan(BETFNItemRequestHeader, TempScanDocumentBuffer);
    end;

    procedure CreateItemRequestFromScanfield(var Barcode: Code[20]; BETFNItemRequestHeader: Record "BET FN Item Request Header"; IsCancel: Boolean)
    begin
        if Barcode = '' then
            exit;
        BETFNItemRequestHeader.TestStatusOpen();
        InsertEANFromBarcodeToItemRequest(Barcode, BETFNItemRequestHeader, IsCancel);
    end;

    local procedure InsertEANFromBarcodeToItemRequest(var Barcode: Code[20]; BETFNItemRequestHeader: Record "BET FN Item Request Header"; IsCancel: Boolean)
    var
        BETFNIdentCard: Record "BET FN Identification Card";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNIdentNoMgt: Codeunit "BET FN Identification No Mgt";
        VariantCode: Code[10];
        ItemNo: Code[20];
        NextLineNo: Integer;
        SourceTable: Integer;
        CancellationNotPossibleErr: Label 'Cancelation not possible.';
        NoMasterDataFoundErr: Label 'No master data found for barcode %1.', Comment = '%1';
    begin
        BETFNItemRequestHeader.TestStatusOpen();

        SourceTable := CheckBarcode(Barcode, ItemNo, VariantCode);
        if SourceTable = 0 then
            Error(NoMasterDataFoundErr, Barcode);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");

        BETFNItemRequestLine.SetRange(Type, BETFNItemRequestLine.Type::Item);
        BETFNItemRequestLine.SetRange("Item No.", ItemNo);
        BETFNItemRequestLine.SetRange("Variant Code", VariantCode);

        BETFNItemRequestLine.ReadIsolation(BETFNItemRequestHeader.ReadIsolation::UpdLock);
        if BETFNItemRequestLine.FindFirst() then begin
            if not IsCancel then begin
                if not OpenMatrix then
                    BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity + 1);
            end else begin
                if (SourceTable = Database::"BET FN Identification Card") then begin
                    BETFNIdentCard.Get(Barcode);
                    BETFNIdentNoMgt.ReduceReservationEntry(BETFNItemRequestLine, BETFNIdentCard);
                end;
                if BETFNItemRequestLine.Quantity > 0 then
                    BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            end;
            BETFNItemRequestLine.Modify();

            if BETFNItemRequestLine.Quantity = 0 then
                BETFNItemRequestLine.Delete(true);

            if (BETFNItemRequestLine."Item No." <> '') and OpenMatrix then begin
                Commit(); // persist the updated item request line before opening the matrix
                OpenMatrixFromItemRequestLine(BETFNItemRequestLine, ItemNo);
            end;
        end else begin
            if IsCancel then
                Error(CancellationNotPossibleErr);

            BETFNItemRequestLine.Reset();
            BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
            BETFNItemRequestLine.ReadIsolation(BETFNItemRequestLine.ReadIsolation::UpdLock);

            if BETFNItemRequestLine.FindLast() then
                NextLineNo := BETFNItemRequestLine."Line No." + 10000
            else
                NextLineNo := 10000;

            BETFNItemRequestLine.Init();
            BETFNItemRequestLine."Document No." := BETFNItemRequestHeader."No.";
            BETFNItemRequestLine."Line No." := NextLineNo;

            BETFNItemRequestLine.Validate(Type, BETFNItemRequestLine.Type::Item);
            BETFNItemRequestLine.Validate("Item No.", ItemNo);
            BETFNItemRequestLine.Validate("Variant Code", VariantCode);
            if SourceTable = Database::"Item Reference" then
                BETFNItemRequestLine."GTIN Code" := Barcode;
            if not OpenMatrix then
                BETFNItemRequestLine.Validate(Quantity, 1);

            BETFNItemRequestLine.Insert(true);

            if OpenMatrix then begin
                Commit(); // persist the inserted item request line before opening the matrix
                OpenMatrixFromItemRequestLine(BETFNItemRequestLine, ItemNo);
            end;
        end;
        if not OpenMatrix and (SourceTable = Database::"BET FN Identification Card") then
            if (BETFNItemRequestLine.Quantity <> 0) and not IsCancel then begin
                BETFNIdentCard.Get(Barcode);
                BETFNIdentNoMgt.InsertReservationEntry(BETFNItemRequestLine, BETFNIdentCard, 1);
            end;
        Barcode := '';
    end;

    local procedure CheckBarcode(Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]): Integer
    var
        IdentCard_LT: Record "BET FN Identification Card";
        ItemReference: Record "Item Reference";
    begin
        ItemNo := '';
        VariantCode := '';

        if Barcode = '' then
            exit(0);

        ItemReference.Reset();
        ItemReference.SetRange("Reference No.", Barcode);
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        if ItemReference.FindFirst() then begin
            ItemNo := ItemReference."Item No.";
            VariantCode := ItemReference."Variant Code";
            exit(Database::"Item Reference");
        end;

        if IdentCard_LT.Get(Barcode) then begin
            ItemNo := IdentCard_LT."Item No.";
            VariantCode := IdentCard_LT."Variant Code";
            exit(Database::"BET FN Identification Card");
        end;

        exit(0);
    end;

    procedure SetOpenMatrix(IsOpenMatrix: Boolean)
    begin
        OpenMatrix := IsOpenMatrix;
    end;

    procedure GetLastScanInformation(BETFNItemRequestHeader: Record "BET FN Item Request Header"; EANCode: Code[20]; var LastScanItemNo: Code[20]; var LastScanItemDescription: Text[50]; var LastScanSize: Code[10]; var LastScanSizeRun: Code[10]; var LastScanColour: Code[35]; var LastScanColourText: Text[50]; var LastEAN: Code[20]; var QtyScannedLastSKU: Decimal; var QtyTotalScanned: Decimal)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        BETFNIdentCard: Record "BET FN Identification Card";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        VariantCode: Code[10];
        ItemNo: Code[20];
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
    begin
        BETFNBarcodeScanSource := BETFNBarcodeScanMgt.CheckBarcodeEx(EANCode, ItemNo, VariantCode);
        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
            exit;

        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::GTIN:
                begin
                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", EANCode);
                    ItemReference.FindFirst();  // must exist

                    LastScanItemNo := ItemReference."Item No.";
                    LastScanItemDescription := CopyStr(ItemReference.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSizeRun := ItemReference."BET FN Size Run";
                    LastScanSize := ItemReference."BET FN Size";
                    LastScanColour := ItemReference."BET FN Colour";

                    LastEAN := EANCode;
                end;

            BETFNBarcodeScanSource::"Identification Card":
                begin
                    BETFNIdentCard.Get(EANCode);
                    LastScanItemNo := BETFNIdentCard."Item No.";
                    LastScanItemDescription := CopyStr(BETFNIdentCard.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := BETFNIdentCard.Size;
                    LastScanColour := BETFNIdentCard.Colour;
                    LastEAN := BETFNIdentCard."No.";
                end;
        end;
        BETFNColoursAssigned.Get(LastScanItemNo, LastScanColour);

        LastScanColourText := BETFNColoursAssigned."Colour Description";

        BETFNItemRequestLine.Reset();

        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");

        BETFNItemRequestLine.SetRange(Type, BETFNItemRequestLine.Type::Item);
        BETFNItemRequestLine.SetRange("Item No.", ItemNo);
        BETFNItemRequestLine.SetRange("Variant Code", VariantCode);
        BETFNItemRequestLine.CalcSums(Quantity);
        QtyScannedLastSKU := BETFNItemRequestLine.Quantity;

        BETFNItemRequestLine.SetRange("Item No.");
        BETFNItemRequestLine.SetRange("Variant Code");
        BETFNItemRequestLine.CalcSums(Quantity);
        QtyTotalScanned := BETFNItemRequestLine.Quantity;
    end;

    internal procedure GetLastScanInformation(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; EANCode: Code[20]; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    var
        LastEAN: Code[20];
    begin
        LastEAN := CopyStr(TempScanDocumentBuffer."Last Barcode", 1, MaxStrLen(LastEAN));
        GetLastScanInformation(BETFNItemRequestHeader, EANCode, BETFNItemRequestHeader."Item No.",
#pragma warning disable AA0139
            BETFNItemRequestHeader."Item Description",
#pragma warning restore AA0139
            BETFNItemRequestHeader.Size, BETFNItemRequestHeader."Size Run", BETFNItemRequestHeader.Colour,
            TempScanDocumentBuffer."Last Colour Text", LastEAN, TempScanDocumentBuffer."Last Variant Quantity", TempScanDocumentBuffer."Total Quantity");

        TempScanDocumentBuffer."Last Item No." := BETFNItemRequestHeader."Item No.";
        TempScanDocumentBuffer."Last Item Description" := CopyStr(BETFNItemRequestHeader."Item Description", 1, MaxStrLen(TempScanDocumentBuffer."Last Item Description"));
        TempScanDocumentBuffer."Last Size" := BETFNItemRequestHeader.Size;
        TempScanDocumentBuffer."Last Colour" := BETFNItemRequestHeader.Colour;
        TempScanDocumentBuffer."Last Barcode" := LastEAN;
    end;

    // -------------------------------------- Archive Mgt. --------------------------------------

    /// <summary>
    /// Archive the item request document.
    /// </summary>
    /// <param name="BETFNItemRequestHeader">The document to be archived</param>
    procedure ArchiveItemRequest(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        BETFNItemRequestSetup.Get();
        if BETFNItemRequestSetup."Archive Document" = true then
            ArchiveItemRequestDocument(BETFNItemRequestHeader);
    end;

    /// <summary>
    /// Archive the item request document.
    /// </summary>
    /// <param name="BETFNItemRequestHeader">The document to be archived</param>
    procedure ArchiveItemRequestDocument(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestHeaderArchive: Record "BET FN Item Request Head Arch";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNItemRequestLineArchive: Record "BET FN Item Request Line Arch";
        RecordLinkManagement: Codeunit "Record Link Management";
        Notification: Notification;
        ArchiveSuccessfullMsg: Label 'Item request %1 successfully archived.', Comment = '%1 = ItemRequestNo';
    begin
        // Archive Header
        BETFNItemRequestHeaderArchive.Init();
        BETFNItemRequestHeaderArchive.TransferFields(BETFNItemRequestHeader);
        BETFNItemRequestHeaderArchive."Archived By" := BETFNHelpersGeneral.ReturnUserId();
        BETFNItemRequestHeaderArchive."Date Archived" := WorkDate();
        BETFNItemRequestHeaderArchive."Time Archived" := Time();
        BETFNItemRequestHeaderArchive."Version No." := GetNextVersionNo(BETFNItemRequestHeader."No.", BETFNItemRequestHeader."Doc. No. Occurrence");

        RecordLinkManagement.CopyLinks(BETFNItemRequestHeader, BETFNItemRequestHeaderArchive);
        BETFNItemRequestHeaderArchive.Insert();

        // Archive Lines
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLineArchive.Init();
                BETFNItemRequestLineArchive.TransferFields(BETFNItemRequestLine);
                BETFNItemRequestLineArchive."Doc. No. Occurrence" := BETFNItemRequestHeader."Doc. No. Occurrence";
                BETFNItemRequestLineArchive."Version No." := BETFNItemRequestHeaderArchive."Version No.";
                RecordLinkManagement.CopyLinks(BETFNItemRequestLine, BETFNItemRequestLineArchive);
                BETFNItemRequestLineArchive.Insert();
            until BETFNItemRequestLine.Next() = 0;

        Notification.Scope(NotificationScope::LocalScope);
        Notification.Message(StrSubstNo(ArchiveSuccessfullMsg, BETFNItemRequestHeader."No."));
        Notification.Send();
    end;

    /// <summary>
    /// Get the next version for the archived document of the Item Request.
    /// </summary>
    /// <param name="DocNo">The number of the document.</param>
    /// <param name="DocNoOccurrence">The number of the document occurence.</param>
    /// <returns>The version number</returns>
    local procedure GetNextVersionNo(DocNo: Code[20]; DocNoOccurrence: Integer): Integer
    var
        BETFNItemRequestHeadArch: Record "BET FN Item Request Head Arch";
    begin
        BETFNItemRequestHeadArch.ReadIsolation(BETFNItemRequestHeadArch.ReadIsolation::UpdLock);
        BETFNItemRequestHeadArch.SetRange("No.", DocNo);
        BETFNItemRequestHeadArch.SetRange("Doc. No. Occurrence", DocNoOccurrence);
        if BETFNItemRequestHeadArch.FindLast() then
            exit(BETFNItemRequestHeadArch."Version No." + 1);
        exit(1);
    end;

    /// <summary>
    /// Get the next occurrence no. for the archived document of the Item Request.
    /// </summary>
    /// <param name="DocNo">The number of the document.</param>
    /// <returns>The occurence number</returns>
    procedure GetNextOccurrenceNo(DocNo: Code[20]) OccurenceNo: Integer
    var
        BETFNItemRequestHeaderArchive: Record "BET FN Item Request Head Arch";
    begin
        BETFNItemRequestHeaderArchive.ReadIsolation(BETFNItemRequestHeaderArchive.ReadIsolation::UpdLock);

        BETFNItemRequestHeaderArchive.SetRange("No.", DocNo);
        if BETFNItemRequestHeaderArchive.FindLast() then
            exit(BETFNItemRequestHeaderArchive."Doc. No. Occurrence" + 1);
        exit(1);
    end;

    local procedure CreateItemRequestLineFromItemSearch(var BETFNItemSearch: Record "BET FN Item Search"; DocumentNo: Code[20])
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
        ItemRequestLine: Record "BET FN Item Request Line";
        NextLineNo: Integer;
    begin
        if (BETFNItemSearch."Item No." = '') then
            exit;

        ItemRequestHeader.Get(DocumentNo);
        NextLineNo := GetNextItemRequestLineNo(ItemRequestHeader."No.");

        ItemRequestLine.Init();
        ItemRequestLine."Document No." := ItemRequestHeader."No.";
        ItemRequestLine."Line No." := NextLineNo;
        ItemRequestLine.Validate("Item No.", BETFNItemSearch."Item No.");
        ItemRequestLine.Insert();
    end;

    procedure CreateItemRequestFromItemSearchSelection(var BETFNItemSearch: Record "BET FN Item Search"; DocumentNo: Code[20])
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
        ItemRequestLine: Record "BET FN Item Request Line";
        ItemRequestPage: Page "BET FN Item Request";
        NextLineNo: Integer;
        FindItemsFirstErr: Label 'Please search and find items you want to include in the Item Request first';
    begin
        if (BETFNItemSearch.IsEmpty()) then
            Error(FindItemsFirstErr);

        InitItemRequestHeader(ItemRequestHeader);
        NextLineNo := GetNextItemRequestLineNo(ItemRequestHeader."No.");

        if BETFNItemSearch.FindSet() then
            repeat
                Clear(ItemRequestLine);
                ItemRequestLine.Init();
                ItemRequestLine."Document No." := ItemRequestHeader."No.";
                ItemRequestLine."Line No." := NextLineNo;
                NextLineNo += 10000;
                ItemRequestLine.Validate("Item No.", BETFNItemSearch."Item No.");
                ItemRequestLine.Insert();
            until BETFNItemSearch.Next() = 0;

        ItemRequestPage.SetRecord(ItemRequestHeader);
        ItemRequestPage.Run();
    end;

    local procedure GetNextItemRequestLineNo(DocumentNo: Code[20]): Integer
    var
        ItemRequestLine: Record "BET FN Item Request Line";
    begin
        ItemRequestLine.Reset();
        ItemRequestLine.SetRange("Document No.", DocumentNo);
        ItemRequestLine.ReadIsolation(ItemRequestLine.ReadIsolation::UpdLock);

        if not ItemRequestLine.FindLast() then
            exit(10000)
        else
            exit(ItemRequestLine."Line No." + 10000);
    end;

    local procedure InitItemRequestHeader(var ItemRequestHeader: Record "BET FN Item Request Header")
    begin
        ItemRequestHeader.Init();
        ItemRequestHeader.Validate("No.");
        ItemRequestHeader.Insert(true);
    end;

    /// <summary>
    /// Checks if an Item Request Line exists, based on a source type, subtype, no. and line no.
    /// </summary>
    /// <param name="SourceType">The Source Type of the Item Request Line.</param>
    /// <param name="SourceSubtype">The Source Subtype of the Item Request Line.</param>
    /// <param name="SourceNo">The Source No. of the Item Request Line.</param>
    /// <param name="SourceLineNo">The Source Line No. of the Item Request Line.</param>
    /// <returns>Returns true if an Item Request Line was found, otherwise returns false.</returns>
    procedure ItemRequestLineExists(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; SourceLineNo: Integer): Boolean
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Source Type", SourceType);
        BETFNItemRequestLine.SetRange("Source Subtype", SourceSubtype);
        BETFNItemRequestLine.SetRange("Source No.", SourceNo);
        BETFNItemRequestLine.SetRange("Source Line No.", SourceLineNo);
        exit(not BETFNItemRequestLine.IsEmpty());
    end;

    /// <summary>
    /// Creates an Item Request Line for a Sales Line and a requested quantity. Creates a new Item Request Header if necessary.
    /// </summary>
    /// <param name="SalesHeader">The Sales Header of the Sales Line.</param>
    /// <param name="SalesLine">The Sales Line for which to create the Item Request Line.</param>
    /// <param name="Quantity">The requested quantity.</param>
    /// <param name="BETFNItemRequestLine">The created Item Request Line.</param>
    procedure CreateItemRequestLineFromSalesLine(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; Quantity: Decimal; var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        NextLineNo: Integer;
    begin
        BETFNItemRequestHeader.Reset();
        BETFNItemRequestHeader.SetRange("Source Type", Database::"Sales Line");
        BETFNItemRequestHeader.SetRange("Source Subtype", SalesLine."Document Type");
        BETFNItemRequestHeader.SetRange("Source No.", SalesLine."Document No.");
        BETFNItemRequestHeader.SetRange(Status, "BET FN Item Request Status"::Open);
        if not BETFNItemRequestHeader.FindFirst() then begin
            SalesHeader.TestField("Sell-to Contact No.");

            BETFNItemRequestHeader.Init();
            BETFNItemRequestHeader.Insert(true);

            BETFNItemRequestHeader."Order Date" := WorkDate();
            BETFNItemRequestHeader."Location Code" := SalesLine."Location Code";
            BETFNItemRequestHeader.Validate("Contact No.", SalesHeader."Sell-to Contact No.");
            BETFNItemRequestHeader."Source Type" := Database::"Sales Line";
            BETFNItemRequestHeader."Source Subtype" := SalesLine."Document Type".AsInteger();
            BETFNItemRequestHeader."Source No." := SalesLine."Document No.";
            BETFNItemRequestHeader.Modify(false);
        end;

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.ReadIsolation(BETFNItemRequestLine.ReadIsolation::UpdLock);

        if BETFNItemRequestLine.FindLast() then
            NextLineNo := BETFNItemRequestLine."Line No." + 10000
        else
            NextLineNo := 10000;

        BETFNItemRequestLine.Init();
        BETFNItemRequestLine."Document No." := BETFNItemRequestHeader."No.";
        BETFNItemRequestLine."Line No." := NextLineNo;

        BETFNItemRequestLine.Validate(Type, BETFNItemRequestLine.Type::Item);
        BETFNItemRequestLine.Validate("Item No.", SalesLine."No.");
        BETFNItemRequestLine.Validate("Variant Code", SalesLine."Variant Code");
        BETFNItemRequestLine.Validate(Quantity, 1);

        BETFNItemRequestLine."Source Type" := Database::"Sales Line";
        BETFNItemRequestLine."Source Subtype" := SalesLine."Document Type".AsInteger();
        BETFNItemRequestLine."Source No." := SalesLine."Document No.";
        BETFNItemRequestLine."Source Line No." := SalesLine."Line No.";

        BETFNItemRequestLine.Insert(true);
    end;

    procedure CreateItemRequestFromSelectedRejectedItems(var BETFNItemRequestLine: Record "BET FN Item Request Line"; LocationCode: Code[10]) BETFNItemRequestHeader: Record "BET FN Item Request Header"
    var
        BETFNItemRequestHeaderOld: Record "BET FN Item Request Header";
        BETFNItemRequestLineNew: Record "BET FN Item Request Line";
        NextLineNo: Integer;
    begin
        NextLineNo := 10000;
        InitItemRequestHeader(BETFNItemRequestHeader);

        BETFNItemRequestHeader.Validate("Source Type", Database::"BET FN Item Request Line");
        BETFNItemRequestHeader.Validate("Source Subtype", 0);
        BETFNItemRequestHeader.Validate("Source No.", '');
        BETFNItemRequestHeader.Validate("Location Code", LocationCode);
        BETFNItemRequestHeader.Modify();

        BETFNItemRequestLine.MarkedOnly();
        if BETFNItemRequestLine.FindSet(true) then
            repeat
                BETFNItemRequestLineNew.Init();
                BETFNItemRequestLineNew.TransferFields(BETFNItemRequestLine);
                BETFNItemRequestLineNew.Validate("Source No.", BETFNItemRequestLine."Document No.");
                BETFNItemRequestLineNew.Validate("Source Line No.", BETFNItemRequestLine."Line No.");
                BETFNItemRequestLineNew.Validate("Source Type", Database::"BET FN Item Request Line");
                BETFNItemRequestLineNew.Validate("Source Subtype", 0);

                BETFNItemRequestLineNew.Validate("Document No.", BETFNItemRequestHeader."No.");
                BETFNItemRequestLineNew.Validate("Line No.", NextLineNo);
                BETFNItemRequestLineNew.Validate(Quantity, BETFNItemRequestLine."Canceled Quantity");
                BETFNItemRequestLineNew.Validate("Outstanding Quantity", BETFNItemRequestLine."Canceled Quantity");
                BETFNItemRequestLineNew.Validate("Transfer-from Code", '');
                BETFNItemRequestLineNew.Validate(Canceled, false);
                BETFNItemRequestLineNew.Validate("Canceled Quantity", 0);
                BETFNItemRequestLineNew.Validate("Cancel Reason Code", '');
                BETFNItemRequestLineNew.Validate("Expected Receipt Date", 0D);
                BETFNItemRequestLineNew.Validate("Location Code", LocationCode);
                BETFNItemRequestLineNew.Insert(true);

                // Update old Line and reset Cancel Status
                if BETFNItemRequestHeaderOld.Get(BETFNItemRequestLine."Document No.") then begin
                    if BETFNItemRequestHeaderOld.Status = BETFNItemRequestHeaderOld.Status::Released then begin
                        BETFNItemRequestHeaderOld.Status := BETFNItemRequestHeaderOld.Status::Open;
                        BETFNItemRequestHeaderOld.Modify();
                    end;
                    BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity");
                    BETFNItemRequestLine.Validate("Outstanding Quantity", BETFNItemRequestLine.Quantity);
                    BETFNItemRequestLine."Cancel Reason Code" := '';
                    BETFNItemRequestLine."Canceled Quantity" := 0;
                    BETFNItemRequestLine.Canceled := false;
                    BETFNItemRequestLine.Modify(false);

                    BETFNItemRequestHeaderOld.Status := BETFNItemRequestHeaderOld.Status::Released;
                    BETFNItemRequestHeaderOld.Modify();
                end;

                // TransferLine.Reset();
                // TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
                // TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
                // TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
                // if TransferLine.FindFirst() then begin
                //     TransferLine.Validate("BET FN Source No", BETFNItemRequestLineNew."Document No.");
                //     TransferLine.Validate("BET FN Source Type", Database::"BET FN Item Request Line");
                //     TransferLine.Validate("BET FN Source Line No", BETFNItemRequestLineNew."Line No.");
                // end;

                NextLineNo += 10000;
            // BETFNItemRequestLine.Delete(true);
            until BETFNItemRequestLine.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessItemRequestScan(BETFNItemRequestHeader: Record "BET FN Item Request Header"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessItemRequestScan(BETFNItemRequestHeader: Record "BET FN Item Request Header"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
    end;
}