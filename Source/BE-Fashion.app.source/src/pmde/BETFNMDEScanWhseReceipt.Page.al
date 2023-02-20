/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407674 "BET FN MDE Scan Whse Receipt"
{
    // beterna SFI 06.04.20 initialisiert
    // beterna SFI 30.06.20 #1425
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Scan Whse. Receipt';
    PageType = Document;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            usercontrol(BETADDFocusHandler; "BET ADD FocusHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(BETADDButton; "BET ADD Button")
            {
                ApplicationArea = All;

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
                ApplicationArea = All;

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
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializeToggleSwitch();
                end;

                trigger OnValidate(Value: Boolean)
                begin
                    ValidateToggleSwitch(Value);
                end;
            }
            field(Location; FirstLine_G)
            {
                ApplicationArea = All;
                Caption = 'Location / Whse. Receipt';
                Editable = false;
                ToolTip = 'Specifies the current Location and Whse. Receipt No.';
            }
            field(Qty; TempMDEProcess_GTT.Quantity)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Last Scan (EAN | Quantity)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastScanItem; TempMDEProcess_GTT."Last Scan Text 2")
            {
                ApplicationArea = All;
                Caption = 'Last Item';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastScanQty; TempMDEProcess_GTT."Last Scan Text 3")
            {
                ApplicationArea = All;
                Caption = 'Quantity Last Item';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Picture)
            {
                ApplicationArea = All;
                Caption = 'Picture';
                Tooltip = 'Picture';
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
            action(Statistik)
            {
                ApplicationArea = All;
                Caption = 'Statistik';
                Tooltip = 'Statistik';
                Image = Line;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22620 Pending removal - action will be replaced by new action Statistics';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    MDEWhseReceiptProcessMgt_LC: Codeunit "BET FN MDE Whse Rcpt Procs Mgt";
                begin
                    MDEWhseReceiptProcessMgt_LC.ShowWhsereceiptStatistic(TempMDEProcess_GTT);
                end;
            }
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
                Image = Line;

                trigger OnAction()
                var
                    MDEWhseReceiptProcessMgt_LC: Codeunit "BET FN MDE Whse Rcpt Procs Mgt";
                begin
                    MDEWhseReceiptProcessMgt_LC.ShowWhsereceiptStatistic(TempMDEProcess_GTT);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Picture_Promoted; Picture)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(Statistik_Promoted; Statistik)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22620 Pending removal - action will be replaced by new action Statistics';
                    ObsoleteTag = '21.3';
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
            }
        }
    }

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        WarehouseEmployee_GT: Record "Warehouse Employee";
        WarehouseReceiptHeader_GT: Record "Warehouse Receipt Header";
        ScanCheckHeader_GT: Record "BET FN Scan Check Header";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEWhseReceiptProcessMgt_GC: Codeunit "BET FN MDE Whse Rcpt Procs Mgt";
        MDEPostDocuments_GC: Codeunit "BET FN MDE Post Documents";
        ErrorOption_G: Option "Ungültiger Wert",Lagerort,"Fehler in CU",Wareneingang;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        DeactivateScan_G: Boolean;
        FirstLine_G: Text;
        ValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        EnterADecimalErr: Label 'Put a decimal number.';
        ScanValueNotImplementedErr: Label 'Scan Value %1 not implemented.', Comment = '%1';
        NodeValueNotImplementedErr: Label 'Node id %1 not implemented.', Comment = '%1';
        RecordWhseReceiptLbl: Label 'Record Whs. Receipt';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel';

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
        CurrPage.BETADDButton.Text(RecordWhseReceiptLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    var
        FirstLineCapLbl: Label '%1 %2 (%3 | %4)', Comment = '%1 %2 %3 %4';
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        if TempMDEProcess_GTT."Location Code" = '' then begin
            if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, '') then begin
                TempMDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            end;
        end else begin
            Clear(WarehouseReceiptHeader_GT);
            TempMDEProcess_GTT."Whse. Receipt No." := '';
            if MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WarehouseReceiptHeader_GT, '', TempMDEProcess_GTT."Location Code") then begin
                TempMDEProcess_GTT."Whse. Receipt No." := WarehouseReceiptHeader_GT."No.";
                TempMDEProcess_GTT."Bin Code" := WarehouseReceiptHeader_GT."Bin Code";
                MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(TempMDEProcess_GTT);
            end;
        end;
        UpdatePutBox();

        UpdateStatistic();

        FirstLine_G := StrSubstNo(FirstLineCapLbl, WarehouseEmployee_GT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(ScanLocationLbl);
        CurrPage.BETFNScanField.Create();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        FirstLineCapLbl: Label '%1 %2 (%3 | %4)', Comment = '%1 %2 %3 %4';
        HasError_L: Boolean;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        if (not DeactivateScan_G) then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if not HasError_L then
                    BETFNMDEScannedValue := MDEGeneralMgt_GC.WhatIsScanned(Value);
                if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::EAN, BETFNMDEScannedValue::Location, BETFNMDEScannedValue::Quantity, BETFNMDEScannedValue::"Whse. Receipt"]) then begin // beterna SFI 30.06.20
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    HasError_L := true;
                end;

                if not HasError_L then begin
                    case BETFNMDEScannedValue of
                        BETFNMDEScannedValue::Location:
                            ScanLocation(TempMDEProcess_GTT, WarehouseEmployee_GT, HasError_L, Value);
                        BETFNMDEScannedValue::"Whse. Receipt":
                            ScanWhseReceipt(TempMDEProcess_GTT, WarehouseReceiptHeader_GT, HasError_L, Value);
                        BETFNMDEScannedValue::Quantity:
                            ScanQuantity(TempMDEProcess_GTT, Value);
                        BETFNMDEScannedValue::EAN:
                            ScanEAN(TempMDEProcess_GTT, WarehouseReceiptHeader_GT, HasError_L, ErrorOption_G, Value);
                        else begin
                            if Value <> '' then begin
                                ClearPutBox();
                                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ScanValueNotImplementedErr, Value));
                            end;
                        end;
                    end;
                end;
                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueIsNotValidErr, Value, MDEWhseReceiptProcessMgt_GC.GetWhseReceiptCaption()));
                end else
                    PlaySound(Enum::"BET ADD AudioType"::Success, '');
            end;
        end else begin
            PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(ValueIsNotValidErr, Value, MDEWhseReceiptProcessMgt_GC.GetWhseReceiptCaption()));
        end;

        UpdateStatistic();

        FirstLine_G := StrSubstNo(FirstLineCapLbl, WarehouseEmployee_GT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
        ClearPutBox();
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Caption(ActivateCancelLbl);
        CurrPage.BETADDToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    var
        FirstLineCapLbl: Label '%1 %2 (%3 | %4)', Comment = '%1 %2 %3 %4';
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        TempMDEProcess_GTT."Is Cancel" := not TempMDEProcess_GTT."Is Cancel";

        UpdateStatistic();

        FirstLine_G := StrSubstNo(FirstLineCapLbl, WarehouseEmployee_GT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        ScanValueIsNotValidErr: Label 'Invalid value scanned.';
        ChooseLocationErr: Label 'Select Location.';
        ChooseWhseReceiptErr: Label 'Wareneingang muss angegeben werden.';
    begin
        if MDEGeneralMgt_LC.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        case ErrorOption_G of
            ErrorOption_G::"Ungültiger Wert":
                Message_P := ScanValueIsNotValidErr;
            ErrorOption_G::Lagerort:
                Message_P := ChooseLocationErr;
            ErrorOption_G::"Fehler in CU":
                Message_P := GetLastErrorText;
            ErrorOption_G::Wareneingang:
                Message_P := ChooseWhseReceiptErr;
        end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_LC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            CurrPage.BETFNScanField.Enable();
        end else begin
            DeactivateScan_G := Activate_P;
            CurrPage.BETFNScanField.Disable();
        end;
    end;

    local procedure UpdatePutBox()
    begin
        case true of
            WarehouseReceiptHeader_GT."No." = '':
                CurrPage.BETFNScanField.Caption('Scanne/Erfasse Wareneingang');
            else
                CurrPage.BETFNScanField.Caption('Scanne/Menge/Barcode');
        end;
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


        ScanCheckHeader_GT.CalcFields("Qty. Expected", "Qty. Recorded");
    end;

    #region Scan Process

    local procedure ScanLocation(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseEmployee_PT: Record "Warehouse Employee"; var HasError_P: Boolean; Value_P: Text)
    begin
        if not MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_PT, Value_P) then
            HasError_P := true;
        if not HasError_P then begin
            MDEProcess_PTT."Location Code" := WarehouseEmployee_PT."Location Code";
            MDEProcess_PTT."Whse. Receipt No." := '';
            UpdatePutBox();
        end;
    end;

    local procedure ScanWhseReceipt(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var HasError_P: Boolean; Value_P: Text)
    begin
        TempMDEProcess_GTT.TestField("Location Code");
        if not MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WarehouseReceiptHeader_GT, Value_P, TempMDEProcess_GTT."Location Code") then
            HasError_P := true;
        if not HasError_P then begin
            MDEProcess_PTT."Whse. Receipt No." := WarehouseReceiptHeader_PT."No.";
            MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(MDEProcess_PTT);
        end;
    end;

    local procedure ScanQuantity(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; Value_P: Text)
    begin
        Evaluate(MDEProcess_PTT.Quantity, Value_P);
    end;

    local procedure ScanEAN(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var HasError_P: Boolean; var ErrorOption_P: Option "Ungültiger Wert",Lagerort,"Fehler in CU",Wareneingang; Value_P: Text)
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
            MDEProcess_PTT."Scan Input" := Value_P;
            if not MDEPostDocuments_GC.Run(TempMDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_P := ErrorOption_P::"Fehler in CU";
            end;

        end;
        if not MDEProcess_PTT."Is Cancel" then begin
            CurrPage.BETADDToggleSwitch.Caption('Storno');
            CurrPage.BETADDToggleSwitch.Enable();
            CurrPage.BETADDToggleSwitch.State(false);
        end;
    end;

    #endregion
}

