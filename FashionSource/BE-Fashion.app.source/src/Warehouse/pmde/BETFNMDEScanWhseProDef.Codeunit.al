codeunit 5407873 "BET FN MDE Scan Whse Pro Def" implements BETFNScanProcessDefinition
{
    Permissions = tabledata "BET FN Scan Check Header" = r,
        tabledata "Item" = r;
    Access = Public;

    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        ScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNMDEWhseRcptProcsMgt: Codeunit "BET FN MDE Whse Rcpt Procs Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LocationWhseReceiptCaptionLbl: Label 'Location / Whse. Receipt';
        LastScanEanCaptionLbl: Label 'Last Scan (GTIN | Quantity)';
        LastItemCaptionLbl: Label 'Last Item';
        LastScanQtyCaptionLbl: Label 'Quantity Last Item';
        SelectLocationButtonLbl: Label 'Scan/Choose Location';
        RecordWhseReceiptLbl: Label 'Record Whs. Receipt';
        ScanLocationFieldLbl: Label 'Scan/Record Location';
        FirstLineCaptionLbl: Label '%1 / %2 (%3 | %4)', Locked = true, Comment = '%1 = Location Code, %2 = Warehouse Receipt No., %3 = Qty. Recorded, %4 = Qty. Expected';
        ProcessInitialized: Boolean;
        ScanFieldCaptionRequestedOnce: Boolean;

    procedure Process(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; ScanValue: Text; var ErrorText: Text): Boolean
    begin
        if ScanValue = '' then begin
            if TempBETFNMDEProcess."Location Code" = '' then
                exit(BETFNMDEWhseRcptProcsMgt.SelectLocationForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader));
            BETFNMDEWhseRcptProcsMgt.SelectWhseReceiptForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader);
            exit(true);
        end;
        exit(BETFNMDEWhseRcptProcsMgt.HandleScanFieldValidateReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader, ScanValue, ErrorText));
    end;

    procedure GetButtonCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(SelectLocationButtonLbl);
        exit(RecordWhseReceiptLbl);
    end;

    procedure IsButtonRelevant(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    begin
        exit(true);
    end;

    procedure GetScanFieldCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if not ScanFieldCaptionRequestedOnce then begin
            ScanFieldCaptionRequestedOnce := true;
            if TempBETFNMDEProcess."Location Code" = '' then
                exit(ScanLocationFieldLbl);
        end;
        exit(BETFNMDEWhseRcptProcsMgt.GetPutBoxCaptionReceipt(WarehouseReceiptHeader));
    end;

    procedure IsFieldRelevant(FieldNo: Integer): Boolean
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        exit(FieldNo = TempBETFNMDEProcess.FieldNo(Quantity));
    end;

    procedure IsDisplayFieldRelevant(SlotNo: Integer): Boolean
    begin
        exit(SlotNo in [1, 2, 3, 4]);
    end;

    procedure GetDisplayFieldCaption(SlotNo: Integer): Text
    begin
        case SlotNo of
            1:
                exit(LocationWhseReceiptCaptionLbl);
            2:
                exit(LastScanEanCaptionLbl);
            3:
                exit(LastItemCaptionLbl);
            4:
                exit(LastScanQtyCaptionLbl);
        end;
    end;

    procedure GetDisplayFieldValue(SlotNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if SlotNo = 1 then begin
            InitializeProcessOnce(TempBETFNMDEProcess);
            RefreshStatistic();
        end;

        case SlotNo of
            1:
                exit(StrSubstNo(FirstLineCaptionLbl, TempBETFNMDEProcess."Location Code", WarehouseReceiptHeader."No.", ScanCheckHeader."Qty. Recorded", ScanCheckHeader."Qty. Expected"));
            2:
                exit(Format(TempBETFNMDEProcess."Last Scan Text"));
            3:
                exit(Format(TempBETFNMDEProcess."Last Scan Text 2"));
            4:
                exit(Format(TempBETFNMDEProcess."Last Scan Text 3"));
        end;
    end;

    procedure IsActionRelevant(ActionNo: Integer): Boolean
    begin
        exit(ActionNo in [2, 3, 4]);
    end;

    procedure ExecuteAction(ActionNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        case ActionNo of
            2:
                ShowPicture(TempBETFNMDEProcess);
            3:
                ChangeLocation(TempBETFNMDEProcess);
            4:
                ShowStatistics(TempBETFNMDEProcess);
        end;
    end;

    local procedure ShowPicture(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        Item: Record Item;
        BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
    begin
        if TempBETFNMDEProcess."Last Item No. Scanned" = '' then
            exit;
        Item.Get(TempBETFNMDEProcess."Last Item No. Scanned");
        BETFNMDEPicturePreview.SetItem(Item);
        BETFNMDEPicturePreview.RunModal();
    end;

    local procedure ShowStatistics(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        BETFNMDEWhseRcptProcsMgt.ShowWhsereceiptStatistic(TempBETFNMDEProcess);
    end;

    local procedure ChangeLocation(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        BETFNMDEWhseRcptProcsMgt.SelectLocationForReceipt(TempBETFNMDEProcess, WarehouseReceiptHeader, ScanCheckHeader);
    end;

    local procedure InitializeProcessOnce(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        if ProcessInitialized then
            exit;
        ProcessInitialized := true;

        if not TryGetUserLocation(TempBETFNMDEProcess."Location Code") then
            Clear(TempBETFNMDEProcess."Location Code");
        BETFNMDEWhseRcptProcsMgt.InitMDEProcessForReceipt(TempBETFNMDEProcess);
    end;

    [TryFunction]
    local procedure TryGetUserLocation(var LocationCode: Code[20])
    begin
        LocationCode := BETFNMDEGeneralMgt.GetUserLocation();
    end;

    local procedure RefreshStatistic()
    var
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
    begin
        if WarehouseReceiptHeader."No." = '' then begin
            Clear(ScanCheckHeader);
            exit;
        end;
        if ScanCheckHeader."Document No." = '' then
            ScanCheckHeader.Get(BETFNScanCheckMgt.CreateScanDocument(WarehouseReceiptHeader, false));
        if ScanCheckHeader."Document No." <> '' then
            ScanCheckHeader.CalcFields("Qty. Expected", "Qty. Recorded");
    end;
}
