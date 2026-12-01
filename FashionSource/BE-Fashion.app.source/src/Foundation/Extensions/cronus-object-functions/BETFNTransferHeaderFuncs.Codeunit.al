/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079405 "BET FN Transfer Header Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Identification Card" = r,
        tabledata "Inventory Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Transfer Line" = rmi;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    /// <summary>
    /// FillFNFieldsOnInitRecord.
    /// </summary>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure FillFNFieldsOnInitRecord(var TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup_LC: Codeunit "BET FN Helpers - Setup";
    begin
        // FN Felder füllen bei InitRecord() auf Transfer Header
        // Erstellt durch
#pragma warning disable AL0432
        TransferHeader_PT."BET FN Creation From User" := BETFNHelpersGeneral.ReturnUserId();
        TransferHeader_PT."BET FN Creation Date" := WorkDate();
        TransferHeader_PT."BET FN Creation Time" := Time();
#pragma warning restore AL0432
        // Geschäftsbuchungsgruppe Umlagerung
        BETFNHelpersSetup_LC.GetFashionSetup(FashionSetup_LT);
        TransferHeader_PT."BET FN General Bus Post Gr" := FashionSetup_LT."Gen. Bus. Posting Group Tr.";
    end;

    /// <summary>
    /// CheckDirectTransfer.
    /// </summary>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure CheckDirectTransfer(var TransferHeader_PT: Record "Transfer Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        InventorySetup_LT: Record "Inventory Setup";
        Location_LT: Record Location;
        IsHandled: Boolean;
    begin
        // "Direkte Umlagerung" automatisch setzen, wenn kein Transitlagerort angegeben ist
        if (TransferHeader_PT."Transfer-from Code" = '') or (TransferHeader_PT."Transfer-to Code" = '') then
            exit;

        if (TransferHeader_PT."In-Transit Code" <> '') or TransferHeader_PT."Direct Transfer" then
            exit;

        // Prüfe Bedingungen für Direct Transfer
        Location_LT.Get(TransferHeader_PT."Transfer-from Code");
        if Location_LT."Require Pick" or Location_LT."Require Shipment" then begin
            // Analog zur Prüfung im "OnValidate" des Felds "Direct Shipment"
            InventorySetup_LT.Get();
            if InventorySetup_LT."Direct Transfer Posting Type" <> InventorySetup_LT."Direct Transfer Posting Type"::"Direct Transfer" then
                exit;
        end;

        Location_LT.Get(TransferHeader_PT."Transfer-to Code");
        if Location_LT."Require Put-away" or Location_LT."Require Receive" then begin
            // Analog zur Prüfung im "OnValidate" des Felds "Direct Shipment"
            InventorySetup_LT.Get();
            if InventorySetup_LT."Direct Transfer Posting Type" <> InventorySetup_LT."Direct Transfer Posting Type"::"Direct Transfer" then
                exit;
        end;

        if not FashionSetup_LT.Get() then
            exit;
        IsHandled := false;
        OnCheckDirectTransferOnBeforeCheckFNDirTransfer(TransferHeader_PT, FashionSetup_LT, IsHandled);
        if IsHandled then
            exit;
        if FashionSetup_LT."Post direct Transfer with FN" then
            TransferHeader_PT.Validate("Direct Transfer", true);
    end;

    procedure AllowDirectTransferWithFN(): Boolean
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if not FashionSetup.Get() then
            exit(false);

        exit(FashionSetup."Post direct Transfer with FN");
    end;

    /// <summary>
    /// DisableDirectTransfer.
    /// </summary>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure DisableDirectTransfer(var TransferHeader_PT: Record "Transfer Header")
    var
        InTransitCode: Code[10];
    begin
        // "Direkte Umlagerung" deaktivieren, wenn ein Transitlagerort angegeben ist
        if TransferHeader_PT."No." <> '' then
            if (TransferHeader_PT."In-Transit Code" <> '') and TransferHeader_PT."Direct Transfer" then begin
                // BC29 subcontracting reloads route defaults when disabling direct transfer.
                InTransitCode := TransferHeader_PT."In-Transit Code";
                TransferHeader_PT.Validate("Direct Transfer", false);
                if TransferHeader_PT."In-Transit Code" <> InTransitCode then
                    TransferHeader_PT.Validate("In-Transit Code", InTransitCode);
            end;
    end;

    /// <summary>
    /// UpdateGenBusPostingGroupInLines.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="FieldID_P">Integer.</param>
    procedure UpdateGenBusPostingGroupInLines(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header"; FieldID_P: Integer)
    begin
        // Geschäftsbuchungsgruppe auf Zeilen aktualisieren
        case FieldID_P of
            TransferHeader_PT.FieldNo(TransferHeader_PT."BET FN General Bus Post Gr"):
                TransferLine_PT.Validate("BET FN General Bus Post Gr", TransferHeader_PT."BET FN General Bus Post Gr");
        end;
    end;

    /// <summary>
    /// CopyFromTransHeaderToTransShipHeader.
    /// </summary>
    /// <param name="TransferShipmentHeader">VAR Record "Transfer Shipment Header".</param>
    /// <param name="TransferHeader">Record "Transfer Header".</param>
    procedure CopyFromTransHeaderToTransShipHeader(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    begin
        TransferShipmentHeader."BET FN Source Type" := TransferHeader."BET FN Source Type";
        TransferShipmentHeader."BET FN Source Type2" := TransferHeader."BET FN Source Type2";
        TransferShipmentHeader."BET FN Source Subtype" := TransferHeader."BET FN Source Subtype";
        TransferShipmentHeader."BET FN Source No" := TransferHeader."BET FN Source No";

        TransferShipmentHeader."BET FN General Bus Post Gr" := TransferHeader."BET FN General Bus Post Gr";
        TransferShipmentHeader."BET FN Transfer-from Company" := TransferHeader."BET FN Transfer-from Company";
        TransferShipmentHeader."BET FN Transfer-to Company" := TransferHeader."BET FN Transfer-to Company";
        TransferShipmentHeader."Direct Transfer" := TransferHeader."Direct Transfer";
        TransferShipmentHeader."BET FN Return Reason Code" := TransferHeader."BET FN Return Reason Code";
    end;

    /// <summary>
    /// CopyFromTransHeaderToTransRecHeader.
    /// </summary>
    /// <param name="TransferReceiptHeader">VAR Record "Transfer Receipt Header".</param>
    /// <param name="TransferHeader">Record "Transfer Header".</param>
    procedure CopyFromTransHeaderToTransRecHeader(var TransferReceiptHeader: Record "Transfer Receipt Header"; TransferHeader: Record "Transfer Header")
    begin
        TransferReceiptHeader."BET FN Source Type" := TransferHeader."BET FN Source Type";
        TransferReceiptHeader."BET FN Source Type2" := TransferHeader."BET FN Source Type2";
        TransferReceiptHeader."BET FN Source Subtype" := TransferHeader."BET FN Source Subtype";
        TransferReceiptHeader."BET FN Source No" := TransferHeader."BET FN Source No";

        TransferReceiptHeader."BET FN General Bus Post Gr" := TransferHeader."BET FN General Bus Post Gr";
        TransferReceiptHeader."BET FN Transfer-from Company" := TransferHeader."BET FN Transfer-from Company";
        TransferReceiptHeader."BET FN Transfer-to Company" := TransferHeader."BET FN Transfer-to Company";
        TransferReceiptHeader."Direct Transfer" := TransferHeader."Direct Transfer";
        TransferReceiptHeader."BET FN Return Reason Code" := TransferHeader."BET FN Return Reason Code";

    end;

    /// <summary>
    /// CopyFromTransHeaderToDirectTransHeader.
    /// </summary>
    /// <param name="DirectTransHeader">VAR Record "Direct Trans. Header".</param>
    /// <param name="TransferHeader">Record "Transfer Header".</param>
    internal procedure CopyFromTransHeaderToDirectTransHeader(var DirectTransHeader: Record "Direct Trans. Header"; TransferHeader: Record "Transfer Header")
    begin
        DirectTransHeader."BET FN Source Type" := TransferHeader."BET FN Source Type";
        DirectTransHeader."BET FN Source Type2" := TransferHeader."BET FN Source Type2";
        DirectTransHeader."BET FN Source Subtype" := TransferHeader."BET FN Source Subtype";
        DirectTransHeader."BET FN Source No" := TransferHeader."BET FN Source No";
    end;

    /// <summary>Returns the scanned transfer line if it should be shown and still exists on the document.</summary>
    /// <param name="TransferHeader">The document containing the scanned line.</param>
    /// <param name="TransferLine">The scanned line, refreshed if it can be shown.</param>
    /// <returns>True if the scanned line should be shown.</returns>
    internal procedure GetScannedTransferLineToFocus(TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line"): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        TransferLine.Reset();
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if not BETFNFashionSetup."Focus Scanned Line" or (TransferLine."Line No." = 0) or
           (TransferLine."Document No." <> TransferHeader."No.")
        then
            exit(false);

        if not TransferLine.Get(TransferLine."Document No.", TransferLine."Line No.") then
            exit(false);
        exit(TransferLine."Derived From Line No." = 0);
    end;

    procedure GetLastScannInformation(TransferHeader: Record "Transfer Header"; GTIN: Code[50]; var LastScanItemNo: Code[20]; var LastScanItemDescription: Text[50]; var LastScanSize: Code[10]; var LastScanColour: Code[35]; var LastScanColourText: Text[50]; var LastGTIN: Code[50]; var QtyScannedLastSKU: Decimal; var QtyTotalScanned: Decimal)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        ItemVariant: Record "Item Variant";
        Item: Record Item;
        TransferLine: Record "Transfer Line";
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        VariantCode: Code[10];
        ItemNo: Code[20];
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
    begin
        // Aufruf in Transfer Belegen wo gescannt werden kann
        BETFNBarcodeScanSource := BETFNBarcodeScanMgt.CheckBarcodeEx(CopyStr(GTIN, 1, 20), ItemNo, VariantCode);

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
            exit;

        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::"Identification Card":
                begin
                    BETFNIdentificationCard.Get(CopyStr(GTIN, 1, MaxStrLen(BETFNIdentificationCard."No.")));
                    LastScanItemNo := BETFNIdentificationCard."Item No.";
                    LastScanItemDescription := CopyStr(BETFNIdentificationCard.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := BETFNIdentificationCard.Size;
                    LastScanColour := BETFNIdentificationCard.Colour;
                    LastGTIN := BETFNIdentificationCard."No.";
                end;

            BETFNBarcodeScanSource::"Item Identifier",
            BETFNBarcodeScanSource::"Item Reference",
            BETFNBarcodeScanSource::GTIN:
                if ItemVariant.Get(ItemNo, VariantCode) then begin
                    Item.Get(ItemNo);   // must exist
                    LastScanItemNo := ItemVariant."Item No.";
                    LastScanItemDescription := CopyStr(Item.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := ItemVariant."BET FN Size";
                    LastScanColour := ItemVariant."BET FN Colour";
                    LastGTIN := GTIN;
                end;
        end;

        BETFNColoursAssigned.Get(LastScanItemNo, LastScanColour);
        LastScanColourText := BETFNColoursAssigned."Colour Description";

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Item No.", ItemNo);
        TransferLine.SetRange("Variant Code", VariantCode);
        TransferLine.CalcSums(Quantity);
        QtyScannedLastSKU := TransferLine.Quantity;

        TransferLine.SetRange("Item No.");
        TransferLine.SetRange("Variant Code");
        TransferLine.CalcSums(Quantity);
        QtyTotalScanned := TransferLine.Quantity;
    end;

    /// <summary>
    /// GetCompletlyInventory_FN.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="Confirm_P">Boolean.</param>
    procedure GetCompletlyInventory_FN(TransferHeader_PT: Record "Transfer Header"; Confirm_P: Boolean)
    var
        Item_LT: Record Item;
        TransferLine_LT: Record "Transfer Line";
        ConfirmManagement: Codeunit "Confirm Management";
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
        Window_L: Dialog;
        NextLineNo_L: Integer;
        CalculateInventoryLbl: Label 'Calculate Inventory';
        CancelledByUserErr: Label 'Canceled by User.';
        FinishedMsg: Label 'Finished.';
        LinesAreAlreadyExistingErr: Label 'Lines are already existing.';
        PasteCompleteInventoryToTransferOrderQst: Label 'Do you want to paste the complete inventory of the location %1 to a transfer order? \Continue.', Comment = '%1';
    begin
        TransferHeader_PT.TestField("Transfer-from Code");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            Error(LinesAreAlreadyExistingErr);

        if Confirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(PasteCompleteInventoryToTransferOrderQst, TransferHeader_PT."Transfer-from Code"), true) then
                Error(CancelledByUserErr);
        Clear(InventoryPerLocation_LQ);
        // statt:
        // InventoryPerLocation_LQ.SetRange(Location_Filter,TransferHeader_PT."Transfer-from Code");
        InventoryPerLocation_LQ.SetFilter(LocationCode, TransferHeader_PT."Transfer-from Code");
        InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
        InventoryPerLocation_LQ.Open();
        NextLineNo_L := 10000;

        if GuiAllowed() then
            Window_L.Open(CalculateInventoryLbl);

        while InventoryPerLocation_LQ.Read() do begin
            if InventoryPerLocation_LQ.InventoryQty_Sum > 0 then begin
                TransferLine_LT.Init();
                TransferLine_LT."Document No." := TransferHeader_PT."No.";
                TransferLine_LT."Line No." := NextLineNo_L;
                TransferLine_LT.Validate("Item No.", InventoryPerLocation_LQ.ItemNo);
                TransferLine_LT.Validate("Variant Code", InventoryPerLocation_LQ.VariantCode);
                TransferLine_LT.Validate(Quantity, InventoryPerLocation_LQ.InventoryQty_Sum);
                TransferLine_LT.Insert(true);
            end;

            NextLineNo_L += 10000;
        end;

        if GuiAllowed() then
            Window_L.Close();

        if Confirm_P then
            Message(FinishedMsg);
    end;

    /// <summary>
    /// GetAvailableQuantityWithItemFilter_FN.
    /// Creates transfer lines with the available quantity for all item variants matching the filters
    /// entered on the item filter page. Item+Variant combinations already present in the
    /// transfer order are skipped.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    procedure GetAvailableQuantityWithItemFilter_FN(TransferHeader_PT: Record "Transfer Header")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ExistingTransferLine_LT: Record "Transfer Line";
        TransferLine_LT: Record "Transfer Line";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        FilterPageBuilder_L: FilterPageBuilder;
        AvailQty_L: Decimal;
        NextLineNo_L: Integer;
        CalculateInventoryLbl: Label 'Calculate Inventory';
        EnterMinOneFilterErr: Label 'Please, give minimum one Filter.';
        FinishedMsg: Label 'Finished.';
        ItemFilterCaptionLbl: Label 'Item';
        NoItemsFoundMsg: Label 'No items found for the specified filters.';
        PasteInventoryIntoTransferOrderQst: Label 'Do you want to paste the complete inventory of the location %1 into a transfer order? \Continue.', Comment = '%1';
        SetItemFilterCaptionLbl: Label 'Set Item Filter';
    begin
        TransferHeader_PT.TestField("Transfer-from Code");

        if not ConfirmManagement.GetResponse(StrSubstNo(PasteInventoryIntoTransferOrderQst, TransferHeader_PT."Transfer-from Code"), true) then
            exit;

        FilterPageBuilder_L.PageCaption(SetItemFilterCaptionLbl);
        FilterPageBuilder_L.AddRecord(ItemFilterCaptionLbl, Item_LT);
        FilterPageBuilder_L.AddField(ItemFilterCaptionLbl, Item_LT."No.");
        FilterPageBuilder_L.AddField(ItemFilterCaptionLbl, Item_LT."No. 2");
        FilterPageBuilder_L.AddField(ItemFilterCaptionLbl, Item_LT."Item Category Code");
        FilterPageBuilder_L.AddField(ItemFilterCaptionLbl, Item_LT."BET FN Main Waregroup");
        FilterPageBuilder_L.AddField(ItemFilterCaptionLbl, Item_LT."BET FN Season");
        FilterPageBuilder_L.AddField(ItemFilterCaptionLbl, Item_LT."BET FN Collection");
        if not FilterPageBuilder_L.RunModal() then
            exit;
        Item_LT.SetView(FilterPageBuilder_L.GetView(ItemFilterCaptionLbl, false));
        if Item_LT.GetFilters() = '' then
            Error(EnterMinOneFilterErr);

        Item_LT.SetLoadFields("No.");
        if not Item_LT.FindSet() then begin
            Message(NoItemsFoundMsg);
            exit;
        end;

        NextLineNo_L := 10000;
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if TransferLine_LT.FindLast() then
            NextLineNo_L := TransferLine_LT."Line No." + 10000;

        ExistingTransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");

        ItemVariant_LT.SetLoadFields("Item No.", Code, "BET FN Colour", "BET FN Size Run", "BET FN Size");

        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(Item_LT.Count(), CalculateInventoryLbl);
        repeat
            DialogMgt_LC.UpdateDialog(0);
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            if ItemVariant_LT.FindSet() then
                repeat
                    ExistingTransferLine_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                    ExistingTransferLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    if ExistingTransferLine_LT.IsEmpty() then begin
                        Clear(AvailabilityCalcMgt_LC);
                        AvailQty_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT, WorkDate(), TransferHeader_PT."Transfer-from Code");
                        if AvailQty_L > 0 then begin
                            TransferLine_LT.Init();
                            TransferLine_LT."Document No." := TransferHeader_PT."No.";
                            TransferLine_LT."Line No." := NextLineNo_L;
                            TransferLine_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                            TransferLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                            TransferLine_LT.Validate(Quantity, AvailQty_L);
                            TransferLine_LT.Insert(true);

                            NextLineNo_L += 10000;
                        end;
                    end;
                until ItemVariant_LT.Next() = 0;
        until Item_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();

        Message(FinishedMsg);
    end;

    /// <summary>
    /// InsertTransferLineFromItemNo2_FN.
    /// </summary>
    /// <param name="ItemNo2_P">Code[20].</param>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="OpenMatrix_P">Boolean.</param>
    /// <param name="ItemNo_P">Code[20].</param>
#pragma warning disable AA0150
    procedure InsertTransferLineFromItemNo2_FN(var ItemNo2_P: Code[20]; TransferHeader_PT: Record "Transfer Header"; OpenMatrix_P: Boolean; ItemNo_P: Code[20])
#pragma warning restore AA0150
    var
        Item_LT: Record Item;
        TransferLine_LT: Record "Transfer Line";
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
        TransferLineMatrix_LP: Page "BET FN Transfer Line Matrix";
        NextLineNo_L: Integer;
    begin


        TransferHeader_PT.TestField(Status, TransferHeader_PT.Status::Open);


        if ItemNo_P <> '' then
            Item_LT.Get(ItemNo_P)
        else begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", ItemNo2_P);

            if Item_LT.IsEmpty() then begin
                if not Item_LT.Get(ItemNo2_P) then
                    exit;
            end else
                Item_LT.FindFirst();
        end;

        ItemNo_P := '';

        TransferLine_LT.Reset();

        TransferLine_LT.SetCurrentKey("Document No.", "Line No.");
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if TransferLine_LT.FindLast() then
            NextLineNo_L := TransferLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        TransferLine_LT.Init();
        TransferLine_LT."Document No." := TransferHeader_PT."No.";
        TransferLine_LT."Line No." := NextLineNo_L;
        TransferLine_LT.Insert(true);

        TransferLine_LT.Validate("Item No.", Item_LT."No.");
        // TransferLine_LT.GetSingleFashionAttributes_FN(TransferLine_LT);
        TransferLineFunctions_LC.GetSingleFashionAttributes_FN(TransferLine_LT);
        TransferLine_LT.Modify();

        if OpenMatrix_P then begin
            Commit(); // persist the current changes before opening the page
            TransferLineMatrix_LP.SetTransferLine(TransferLine_LT);
            TransferLineMatrix_LP.RunModal();
        end;
    end;

    /// <summary>
    /// CheckIfShouldDeleteTransferOrder.
    /// </summary>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    /// <param name="ShouldDelete">VAR Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure CheckIfShouldDeleteTransferOrder(var TransferLine: Record "Transfer Line"; var ShouldDelete: Boolean; var IsHandled: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        if not FashionSetup_LT.Get() then
            exit;
        IsHandled := true;

        if TransferLine.Find('-') then
            repeat
                if FashionSetup_LT."Complete Transfer Order" then begin
                    if (TransferLine."Quantity Shipped" <> TransferLine."Quantity Received") or
                       (TransferLine."Qty. Shipped (Base)" <> TransferLine."Qty. Received (Base)")
                    then begin
                        ShouldDelete := false;
                        exit;
                    end;
                end else
                    if (TransferLine.Quantity <> TransferLine."Quantity Shipped") or
                       (TransferLine.Quantity <> TransferLine."Quantity Received") or
                       (TransferLine."Quantity (Base)" <> TransferLine."Qty. Shipped (Base)") or
                       (TransferLine."Quantity (Base)" <> TransferLine."Qty. Received (Base)") or
                       (TransferLine."Quantity Shipped" <> TransferLine."Quantity Received") or
                       (TransferLine."Qty. Shipped (Base)" <> TransferLine."Qty. Received (Base)")
                    then begin
                        ShouldDelete := false;
                        exit;
                    end;
            until TransferLine.Next() = 0;

        ShouldDelete := true;
    end;

    /// <summary>
    /// DrillDownSourceNo.
    /// </summary>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="SourceType">Enum "BET FN Trans Order Source Type".</param>
    procedure DrillDownSourceNo(SourceNo: Code[20]; SourceType: Enum "BET FN Trans Order Source Type")
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        PageManagement: Codeunit "Page Management";
        IsHandled: Boolean;
    begin
        case SourceType of
            SourceType::"Item Request":
                begin
                    BETFNItemRequestHeader.Reset();
                    BETFNItemRequestHeader.SetRange("No.", SourceNo);
                    Page.Run(PageManagement.GetDefaultLookupPageIDByVar(BETFNItemRequestHeader), BETFNItemRequestHeader);
                end;
            else begin
                IsHandled := false;
                OnElseDrillDownSourceNo(SourceNo, SourceType, IsHandled);
                if IsHandled then
                    exit;
            end;
        end;
    end;

    /// <summary>
    /// Validates whether a transfer is between shadow locations and sets the appropriate posting group.
    /// </summary>
    /// <param name="TransferHeader">VAR Record "Transfer Header".</param>
    procedure CheckIfShadowTransfer(var TransferHeader: Record "Transfer Header")
    var
        FromLocation: Record Location;
        ToLocation: Record Location;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ShadowLocationErr: Label 'You can not transfer from a shadow location to a non shadow location.';
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if FromLocation.Get(TransferHeader."Transfer-from Code") and ToLocation.Get(TransferHeader."Transfer-to Code") then begin
            if FromLocation."BET FN Shadow Location" and ToLocation."BET FN Shadow Location" then
                TransferHeader."BET FN General Bus Post Gr" := BETFNFashionSetup."Transfer Shadow Posting Group";
            if (FromLocation."BET FN Shadow Location" <> ToLocation."BET FN Shadow Location") then
                Error(ShadowLocationErr);
        end;
    end;


    #region error handling
    /// <summary>
    /// OpenTransferRoutes.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo.</param>
    procedure OpenTransferRoutes(ReceivedErr: ErrorInfo)
    var
        TransferRoutes: Page "Transfer Routes";
    begin
        TransferRoutes.Run();
    end;
    #endregion error handling

    [IntegrationEvent(false, false)]
    local procedure OnElseDrillDownSourceNo(SourceNo: Code[20]; SourceType: Enum "BET FN Trans Order Source Type"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckDirectTransferOnBeforeCheckFNDirTransfer(var TransferHeader: Record "Transfer Header"; BETFNFashionSetup: Record "BET FN Fashion Setup"; var IsHandeled: Boolean)
    begin
    end;
}
