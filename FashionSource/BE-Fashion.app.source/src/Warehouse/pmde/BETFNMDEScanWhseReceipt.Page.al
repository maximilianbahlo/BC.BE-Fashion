/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407674 "BET FN MDE Scan Whse Receipt"
{

    Caption = 'MDE Scan Whse. Receipt';
    PageType = Document;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Scan Check Header" = r,
        tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDFocusHandler; "BET ADD FocusHandler")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#39783 Pending removal - unused control addin (will be removed on version 30)';
                ObsoleteTag = '27.0';
            }
            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
            }
            usercontrol(BETADDButton; "BET ADD Button")
            {

                trigger OnReady()
                begin
                    InitializeButton();
                end;

                trigger OnValidate()
                begin
                    ValidateButton();
                end;
            }
            usercontrol(BETFNScanField; "BET ADD ScanField")
            {

                trigger OnReady()
                begin
                    InitializeScanField();
                end;

                trigger OnValidate(Value: Text)
                begin
                    ValidateScanField(Value);
                end;
            }
            usercontrol(BETADDToggleSwitch; "BET ADD ToggleSwitch")
            {

                trigger OnReady()
                begin
                    InitializeToggleSwitch();
                end;

                trigger OnValidate(Value: Boolean)
                begin
                    ValidateToggleSwitch();
                end;
            }
            field(Location; FirstLine_G)
            {
                Caption = 'Location / Whse. Receipt';
                Editable = false;
                ToolTip = 'Specifies the current Location and Whse. Receipt No.';
            }
            field(Qty; TempMDEProcess_GTT.Quantity)
            {
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                ToolTip = 'Specifies the quantity for recording. Start with Quantity =1.';

                trigger OnAssistEdit()
                begin
                    SetScanFactor();
                end;

                trigger OnDrillDown()
                begin
                    SetScanFactor();
                end;
            }
            field(LastScanEan; TempMDEProcess_GTT."Last Scan Text")
            {
                Caption = 'Last Scan (GTIN | Quantity)';
                Editable = false;
            }
            field(LastScanItem; TempMDEProcess_GTT."Last Scan Text 2")
            {
                Caption = 'Last Item';
                Editable = false;
            }
            field(LastScanQty; TempMDEProcess_GTT."Last Scan Text 3")
            {
                Caption = 'Quantity Last Item';
                Editable = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Picture)
            {
                Caption = 'Picture';
                ToolTip = 'Picture';
                Image = Picture;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                begin
                    Item_LT.Get(TempMDEProcess_GTT."Last Item No. Scanned");
                    MDEPicturePreview_LP.SetItem(Item_LT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
            action(Statistics)
            {
                Caption = 'Statistics';
                ToolTip = 'Statistics';
                Image = Line;

                trigger OnAction()
                var
                    MDEWhseReceiptProcessMgt_LC: Codeunit "BET FN MDE Whse Rcpt Procs Mgt";
                begin
                    MDEWhseReceiptProcessMgt_LC.ShowWhsereceiptStatistic(TempMDEProcess_GTT);
                end;
            }
            action(ChangeLocation)
            {
                Caption = 'Change Location';
                ToolTip = 'Change Location';
                Image = ChangeStatus;

                trigger OnAction()
                begin
                    SelectLocation();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(ChangeLocation_Promoted; ChangeLocation)
                {
                }
                actionref(Picture_Promoted; Picture)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(Statistics_Promoted; Statistics)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not TryGetUserLocation(TempMDEProcess_GTT."Location Code") then
            Clear(TempMDEProcess_GTT."Location Code");
        MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(TempMDEProcess_GTT);
        FirstLine_G := StrSubstNo(FirstLineCapLbl, TempMDEProcess_GTT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
    end;

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        ScanCheckHeader_GT: Record "BET FN Scan Check Header";
        WarehouseReceiptHeader_GT: Record "Warehouse Receipt Header";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEPostDocuments_GC: Codeunit "BET FN MDE Post Documents";
        MDEWhseReceiptProcessMgt_GC: Codeunit "BET FN MDE Whse Rcpt Procs Mgt";
        DeactivateScan_G: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ActivateCancelLbl: Label 'Cancel';
        RecordWhseReceiptLbl: Label 'Record Whs. Receipt';
        SelectLocationLbl: Label 'Scan/Choose Location';
        ScanLocationLbl: Label 'Scan/Record Location';
        ScanValueNotImplementedErr: Label 'Scan Value %1 not implemented.', Comment = '%1';
        ValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        ErrorOption_G: Option "Ungültiger Wert",Lagerort,"Fehler in CU",Wareneingang;
        FirstLine_G: Text;
        FirstLineCapLbl: Label '%1 / %2 (%3 | %4)', Locked = true;

    [TryFunction]
    local procedure TryGetUserLocation(var LocationCode: Code[20])
    begin
        LocationCode := MDEGeneralMgt_GC.GetUserLocation();
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan_G := true;
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Width('100%');
        UpdateButton();
    end;

    local procedure UpdateButton()
    begin
        if TempMDEProcess_GTT."Location Code" = '' then
            CurrPage.BETADDButton.Text(SelectLocationLbl)
        else
            CurrPage.BETADDButton.Text(RecordWhseReceiptLbl);
    end;

    local procedure ValidateButton()
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        if TempMDEProcess_GTT."Location Code" = '' then begin
            SelectLocation();
            exit;
        end;
        Clear(WarehouseReceiptHeader_GT);
        TempMDEProcess_GTT."Whse. Receipt No." := '';
        if MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WarehouseReceiptHeader_GT, '', CopyStr(TempMDEProcess_GTT."Location Code", 1, 10)) then begin
            TempMDEProcess_GTT."Whse. Receipt No." := WarehouseReceiptHeader_GT."No.";
            TempMDEProcess_GTT."Bin Code" := WarehouseReceiptHeader_GT."Bin Code";
            MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(TempMDEProcess_GTT);
        end;
        UpdatePutBox();

        UpdateStatistic();

        FirstLine_G := StrSubstNo(FirstLineCapLbl, TempMDEProcess_GTT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
        UpdateButton();
        ClearPutBox();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Create();
        if TempMDEProcess_GTT."Location Code" = '' then
            CurrPage.BETFNScanField.Caption(ScanLocationLbl)
        else
            UpdatePutBox();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        WarehouseEmployee_LL: Record "Warehouse Employee";
        WhseReceiptHeader_LL: Record "Warehouse Receipt Header";
        TempScanResult: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
        KnownIdentity: Boolean;
        HasError_L: Boolean;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
        if (not DeactivateScan_G) then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if (TempMDEProcess_GTT."Location Code" <> '') and (TempMDEProcess_GTT."Whse. Receipt No." <> '') then begin
                    HasError_L := not MDEGeneralMgt_GC.ResolveReceiptItemScan(Value, TempMDEProcess_GTT, TempScanResult, KnownIdentity, ErrorText);
                    if not KnownIdentity then
                        if StrLen(Value) <= 20 then begin
                            HasError_L := false;
                            Clear(ErrorText);
                        end;
                end;
                if not HasError_L then begin
                    if TempScanResult."Item No." <> '' then
                        BETFNMDEScannedValue := BETFNMDEScannedValue::EAN
                    else
                        BETFNMDEScannedValue := MDEGeneralMgt_GC.WhatIsScanned(CopyStr(Value, 1, 50));

                    if (TempMDEProcess_GTT."Location Code" = '') and (BETFNMDEScannedValue <> BETFNMDEScannedValue::Location) then
                        if MDEGeneralMgt_GC.LookupWarehouseEmployee(WarehouseEmployee_LL, Value) then
                            BETFNMDEScannedValue := BETFNMDEScannedValue::Location;

                    if (TempMDEProcess_GTT."Location Code" <> '') and (WarehouseReceiptHeader_GT."No." = '') and (BETFNMDEScannedValue <> BETFNMDEScannedValue::"Whse. Receipt") then
                        if MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WhseReceiptHeader_LL, Value, CopyStr(TempMDEProcess_GTT."Location Code", 1, 10)) then
                            BETFNMDEScannedValue := BETFNMDEScannedValue::"Whse. Receipt";
                end;

                if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::EAN, BETFNMDEScannedValue::Location, BETFNMDEScannedValue::Quantity, BETFNMDEScannedValue::"Whse. Receipt"]) then begin
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    HasError_L := true;
                end;

                if not HasError_L then
                    case BETFNMDEScannedValue of
                        BETFNMDEScannedValue::Location:
                            ScanLocation(TempMDEProcess_GTT, HasError_L, Value);
                        BETFNMDEScannedValue::"Whse. Receipt":
                            ScanWhseReceipt(TempMDEProcess_GTT, WarehouseReceiptHeader_GT, HasError_L, Value);
                        BETFNMDEScannedValue::Quantity:
                            if WarehouseReceiptHeader_GT."No." <> '' then
                                ScanQuantity(TempMDEProcess_GTT, Value)
                            else begin
                                if TempMDEProcess_GTT."Location Code" = '' then
                                    ErrorOption_G := ErrorOption_G::Lagerort
                                else
                                    ErrorOption_G := ErrorOption_G::Wareneingang;
                                HasError_L := true;
                            end;
                        BETFNMDEScannedValue::EAN:
                            ScanEAN(TempMDEProcess_GTT, TempScanResult, HasError_L, ErrorOption_G, Value);
                        else
                            if Value <> '' then begin
                                ClearPutBox();
                                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ScanValueNotImplementedErr, Value));
                            end;
                    end;

                if HasError_L then begin
                    ClearPutBox();
                    if ErrorText = '' then
                        ErrorText := StrSubstNo(ValueIsNotValidErr, Value, MDEWhseReceiptProcessMgt_GC.GetWhseReceiptCaption());
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);
                end else
                    PlaySound(Enum::"BET ADD AudioType"::Success, '');
            end;
        end else
            PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(ValueIsNotValidErr, Value, MDEWhseReceiptProcessMgt_GC.GetWhseReceiptCaption()));

        UpdateStatistic();

        FirstLine_G := StrSubstNo(FirstLineCapLbl, TempMDEProcess_GTT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
        UpdateButton();
        ClearPutBox();
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Caption(ActivateCancelLbl);
        CurrPage.BETADDToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch()
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        TempMDEProcess_GTT."Is Cancel" := not TempMDEProcess_GTT."Is Cancel";

        UpdateStatistic();

        FirstLine_G := StrSubstNo(FirstLineCapLbl, TempMDEProcess_GTT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        ChooseLocationErr: Label 'Select Location.';
        ChooseWhseReceiptErr: Label 'Wareneingang muss angegeben werden.';
        ScanValueIsNotValidErr: Label 'Invalid value scanned.';
    begin
        if MDEGeneralMgt_LC.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if (BETFNAudioType <> BETFNAudioType::Success) then
            case ErrorOption_G of
                ErrorOption_G::"Ungültiger Wert":
                    Message_P := ScanValueIsNotValidErr;
                ErrorOption_G::Lagerort:
                    Message_P := ChooseLocationErr;
                ErrorOption_G::"Fehler in CU":
                    Message_P := GetLastErrorText();
                ErrorOption_G::Wareneingang:
                    Message_P := ChooseWhseReceiptErr;
            end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_LC.ShowErrorText(Message_P);
        end;
    end;

    local procedure UpdatePutBox()
    begin
        case true of
            WarehouseReceiptHeader_GT."No." = '':
                CurrPage.BETFNScanField.Caption('Scanne/Erfasse Wareneingang');
            else
                CurrPage.BETFNScanField.Caption('Scanne Barcode');
        end;
    end;

    local procedure SelectLocation()
    var
        WarehouseEmployee_LT: Record "Warehouse Employee";
    begin
        if MDEGeneralMgt_GC.LookupWarehouseEmployee(WarehouseEmployee_LT, '') then begin
            TempMDEProcess_GTT."Location Code" := WarehouseEmployee_LT."Location Code";
            TempMDEProcess_GTT."Whse. Receipt No." := '';
            Clear(WarehouseReceiptHeader_GT);
            Clear(ScanCheckHeader_GT);
            MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(TempMDEProcess_GTT);
            FirstLine_G := StrSubstNo(FirstLineCapLbl, TempMDEProcess_GTT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
            UpdatePutBox();
        end;
        UpdateButton();
        ClearPutBox();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure UpdateStatistic()
    var
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
    begin
        if WarehouseReceiptHeader_GT."No." = '' then begin
            Clear(ScanCheckHeader_GT);
            exit;
        end;
        if ScanCheckHeader_GT."Document No." = '' then
            ScanCheckHeader_GT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_GT, false));

        if this.ScanCheckHeader_GT."Document No." <> '' then // the document could be empty if the source document setup doesn't allow scan doc without lines
            this.ScanCheckHeader_GT.CalcFields("Qty. Expected", "Qty. Recorded");
    end;

    #region Scan Process

    local procedure ScanLocation(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var HasError_P: Boolean; Value_P: Text)
    var
        WarehouseEmployee_LT: Record "Warehouse Employee";
    begin
        if not MDEGeneralMgt_GC.LookupWarehouseEmployee(WarehouseEmployee_LT, Value_P) then begin
            ErrorOption_G := ErrorOption_G::Lagerort;
            HasError_P := true;
        end;
        if not HasError_P then begin
            MDEProcess_PTT."Location Code" := WarehouseEmployee_LT."Location Code";
            MDEProcess_PTT."Whse. Receipt No." := '';
            Clear(WarehouseReceiptHeader_GT);
            Clear(ScanCheckHeader_GT);
            UpdatePutBox();
            CurrPage.BETFNScanField.Focus();
        end;
    end;

    local procedure ScanWhseReceipt(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var HasError_P: Boolean; Value_P: Text)
    begin
        TempMDEProcess_GTT.TestField("Location Code");
        if not MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WarehouseReceiptHeader_GT, Value_P, CopyStr(TempMDEProcess_GTT."Location Code", 1, 10)) then begin
            ErrorOption_G := ErrorOption_G::Wareneingang;
            HasError_P := true;
        end;
        if not HasError_P then begin
            MDEProcess_PTT."Whse. Receipt No." := WarehouseReceiptHeader_PT."No.";
            MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(MDEProcess_PTT);
            UpdatePutBox(); // to get correct caption for scan field
            CurrPage.BETFNScanField.Focus();
        end;
    end;

    local procedure ScanQuantity(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; Value_P: Text)
    begin
        Evaluate(MDEProcess_PTT.Quantity, Value_P);
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ScanEAN(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; TempScanResult: Record "BET FN MDE Process" temporary; var HasError_P: Boolean; var ErrorOption_P: Option "Ungültiger Wert",Lagerort,"Fehler in CU",Wareneingang; Value_P: Text)
    begin
        if MDEProcess_PTT."Location Code" = '' then begin
            ErrorOption_P := ErrorOption_P::Lagerort;
            HasError_P := true;
        end;
        if MDEProcess_PTT."Whse. Receipt No." = '' then begin
            ErrorOption_P := ErrorOption_P::Wareneingang;
            HasError_P := true;
        end;
        if not HasError_P then begin
            MDEProcess_PTT."Scan Input" := '';
            if TempScanResult."Item No." <> '' then
                MDEPostDocuments_GC.SetReceiptScanResult(TempScanResult)
            else
                MDEProcess_PTT."Scan Input" := CopyStr(Value_P, 1, MaxStrLen(MDEProcess_PTT."Scan Input"));
            if not MDEPostDocuments_GC.Run(TempMDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_P := ErrorOption_P::"Fehler in CU";
            end;
            CurrPage.BETFNScanField.Focus();
        end;
        if not MDEProcess_PTT."Is Cancel" then begin
            CurrPage.BETADDToggleSwitch.Enable();
            CurrPage.BETADDToggleSwitch.State(false);
        end;
    end;

    #endregion
}

