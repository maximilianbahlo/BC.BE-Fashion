/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407678 "BET FN MDE Free Put Away"
{
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Free Put-away';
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
            field(LocationTargetBin; WarehouseEmployee."Location Code" + ' | ' + TempBETFNMDEProcess."Transfer Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Target Bin';
                ToolTip = 'Specifies the current Location and the source bin.';
            }
            field("MDEProcess_GTT.Barcode"; TempBETFNMDEProcess.Barcode)
            {
                ApplicationArea = All;
                Caption = 'Barcode';
                Editable = false;
                ToolTip = 'Specifies the current Barcode';
            }
            field(ItemDescription; TempBETFNMDEProcess."Item Description" + ' ' + TempBETFNMDEProcess."Colour Description" + ' ' + TempBETFNMDEProcess.Size)
            {
                ApplicationArea = All;
                Caption = 'Item Desc.';
                Editable = false;
                ToolTip = 'Specifies the current Item incl. FN Attributes.';
            }
            field(FirstBinText; TempBETFNMDEProcess."First Bin Text")
            {
                ApplicationArea = All;
                Caption = 'Stellplatz Vorschlag';
                Editable = false;
                ToolTip = 'Specifies the current Bin. Additional bin are displayed. All associated bins can be displayed via functions.';
            }
            field("MDEProcess_GTT.Quantity"; TempBETFNMDEProcess.Quantity)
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
            field(LastScanText; TempBETFNMDEProcess."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'Last Scan (EAN | Quantity | Bin)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastItemDescriptionScanned; TempBETFNMDEProcess."Last Item Description Scanned")
            {
                ApplicationArea = All;
                Caption = 'Last Item';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ShowBinContent)
            {
                ApplicationArea = All;
                Caption = 'Bins';
                Tooltip = 'Bins';
                Image = Bins;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
                begin
                    if not MDEGeneralMgt_LC.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then begin
                        MDEGeneralMgt_LC.ShowErrorText(GetLastErrorText);
                    end;
                end;
            }
            action(Picture)
            {
                ApplicationArea = All;
                Caption = 'Picture';
                Tooltip = 'Picture';
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                begin
                    Item_LT.Get(TempBETFNMDEProcess."Item No.");
                    MDEPicturePreview_LP.SetItem(Item_LT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
        }
    }

    var
        WarehouseEmployee: Record "Warehouse Employee";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        ErrorOption: Option "Ungültiger Wert",Lagerort,"Fehler in CU";
        DeactivateScan: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        EnterADecimalErr: Label 'Put a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        FreePutAwayLbl: Label 'Free Put Away';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel';

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text(FreePutAwayLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    begin
        if BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, '') then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
            UpdateXpansionControls();
        end;
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(ScanLocationLbl);
        CurrPage.BETFNScanField.Create();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        HasError_L: Boolean;
    begin
        if (not DeactivateScan) then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if not HasError_L then
                    BETFNMDEScannedValue := BETFNMDEGeneralMgt.WhatIsScanned(Value);
                if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::EAN, BETFNMDEScannedValue::Location, BETFNMDEScannedValue::Quantity]) then begin
                    ErrorOption := ErrorOption::"Ungültiger Wert";
                    HasError_L := true;
                end;

                if not HasError_L then begin
                    case BETFNMDEScannedValue of
                        BETFNMDEScannedValue::Location:
                            ScanLocation(Value, HasError_L);
                        BETFNMDEScannedValue::Quantity:
                            ScanQuantity(Value);
                        BETFNMDEScannedValue::EAN:
                            ScanEAN(Value, HasError_L);
                        BETFNMDEScannedValue::Bin:
                            ScanBin(Value, HasError_L);
                    end;
                end;
                UpdateXpansionControls();
                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ScanValueIsNotValidErr, Value, BETFNMDEFreeMovementMgt.GetFreePutAwayCaption()));
                end;
            end;
        end else begin
            PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(ScanValueIsNotValidErr, Value, BETFNMDEFreeMovementMgt.GetFreePutAwayCaption()));
        end;
        ClearPutBox();
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Caption(ActivateCancelLbl);
        CurrPage.BETADDToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        TempBETFNMDEProcess."Is Cancel" := not TempBETFNMDEProcess."Is Cancel";
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

        case ErrorOption of
            ErrorOption::"Ungültiger Wert":
                Message_P := ScanValueIsNotValidErr;
            ErrorOption::Lagerort:
                Message_P := ChooseLocationErr;
            ErrorOption::"Fehler in CU":
                Message_P := GetLastErrorText;
        end;

        if Message_P <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not MDEGeneralMgt_LC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan := not Activate_P;
            CurrPage.BETFNScanField.Enable();
        end else begin
            DeactivateScan := Activate_P;
            CurrPage.BETFNScanField.Disable();
        end;
    end;

    local procedure UpdateXpansionControls()
    begin
        if TempBETFNMDEProcess."Transfer Bin Code" = '' then begin
            CurrPage.BETFNScanField.Caption('Scanne/Erfasse Quell-Stellplatz');
        end else
            if TempBETFNMDEProcess.Barcode = '' then begin
                CurrPage.BETFNScanField.Caption('Scanne/Erfasse Barcode');
            end else begin
                CurrPage.BETFNScanField.Caption('Scanne/Erfasse Ziel-Stellplatz');
            end;
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan := true;
        TempBETFNMDEProcess.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempBETFNMDEProcess.Quantity);
        DeactivateScan := false;
    end;

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    begin
        if not BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, Value_P) then
            HasError_P := true;
        if not HasError_P then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
            UpdateXpansionControls();
        end;
    end;

    local procedure ScanQuantity(Value_P: Text)
    begin
        Evaluate(TempBETFNMDEProcess.Quantity, Value_P);
    end;

    local procedure ScanEAN(Value_P: Text; var HasError_P: Boolean)
    begin
        ScanEANandBIN(Value_P, HasError_P);
    end;

    local procedure ScanBin(Value_P: Text; var HasError_P: Boolean)
    begin
        ScanEANandBIN(Value_P, HasError_P);
    end;

    local procedure ScanEANandBIN(Value_P: Text; var HasError_P: Boolean)
    var
        MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
    begin
        if WarehouseEmployee."Location Code" = '' then begin
            ErrorOption := ErrorOption::Lagerort;
            HasError_P := true;
        end;

        if not HasError_P then begin
            TempBETFNMDEProcess."Scan Input" := Value_P;
            if not MDEPostDocuments_LC.Run(TempBETFNMDEProcess) then begin
                HasError_P := true;
                ErrorOption := ErrorOption::"Fehler in CU";
            end;
        end;

        if not TempBETFNMDEProcess."Is Cancel" then begin
            CurrPage.BETADDToggleSwitch.Caption('Storno');
            CurrPage.BETADDToggleSwitch.State(false);
            CurrPage.BETADDToggleSwitch.Enable();
        end;
    end;
}

