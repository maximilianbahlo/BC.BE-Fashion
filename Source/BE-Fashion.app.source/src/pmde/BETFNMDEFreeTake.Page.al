/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407677 "BET FN MDE Free Take"
{
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Free Take';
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
            usercontrol(BETADDScanField; "BET ADD ScanField")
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
            field(LocationTargetBin; WarehouseEmployee_GT."Location Code" + ' | ' + TempMDEProcess_GTT."Transfer Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Target Bin';
                ToolTip = 'Specifies the current Location and the target bin';
            }
            field(LocationSourceBin; WarehouseEmployee_GT."Location Code" + ' | ' + TempMDEProcess_GTT."Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Source Bin';
                ToolTip = 'Specifies the current Location and the source bin.';
            }
            field("MDEProcess_GTT.Quantity"; TempMDEProcess_GTT.Quantity)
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
            field(LastScanText; TempMDEProcess_GTT."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'Last Scan (Bin | Quantity | EAN)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastItem; TempMDEProcess_GTT."Last Item Description Scanned")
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
                    if not MDEGeneralMgt_LC.SKUInformationShowBinsFromItemVariant(TempMDEProcess_GTT."Last Item No. Scanned", TempMDEProcess_GTT."Last Item Variant Scanned") then begin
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
                    Item_LT.Get(TempMDEProcess_GTT."Last Item No. Scanned");
                    MDEPicturePreview_LP.SetItem(Item_LT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
        }
    }

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEFreeMovementMgt_GC: Codeunit "BET FN MDE Free Movement Mgt";
        ErrorOption_G: Option "Ungültiger Wert",Lagerort,"Fehler in CU";
        ScannedValueIs_G: Option Fehler,WAH,Bin,EAN,Lagerort,Quantity;
        DeactivateScan_G: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        EnterADecimalErr: Label 'Put a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        FreeTakeLbl: Label 'Free Take';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel Activate/Cancel Deactivate';



    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Create();
        CurrPage.BETADDButton.Text(FreeTakeLbl);
        CurrPage.BETADDButton.Width('100%');
        // Format(NodeID_G::GuidingButtonID)
    end;

    local procedure ValidateButton()
    begin
        if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, '') then begin
            TempMDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEFreeMovementMgt_GC.InitMDEProcessForFreeTake(TempMDEProcess_GTT);
        end;
        UpdatePutBox();
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETADDScanField.Create();
        CurrPage.BETADDScanField.Title(ScanLocationLbl);
        CurrPage.BETADDScanField.Disable();
        // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
    end;

    local procedure ValidateScanField(Value: Text)
    var
        HasError_L: Boolean;
    begin
        if (not DeactivateScan_G)/* and (EventName_P in ['change', 'keypress'])*/ then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if not HasError_L then
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value);
                if not (ScannedValueIs_G in [ScannedValueIs_G::Bin, ScannedValueIs_G::EAN, ScannedValueIs_G::Lagerort, ScannedValueIs_G::Quantity]) then begin
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    HasError_L := true;
                end;

                if not HasError_L then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::Lagerort:
                            ScanLocation(Value, HasError_L);
                        ScannedValueIs_G::Bin:
                            ScanBin(Value, HasError_L); //Ziel und Quelle
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value, HasError_L);
                        ScannedValueIs_G::Quantity:
                            ScanQuantity(Value);
                    end;
                end;
                UpdatePutBox();
                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ScanValueIsNotValidErr, Value, MDEFreeMovementMgt_GC.GetFreeTakeCaption()));
                end;
            end;
        end else
            PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(ScanValueIsNotValidErr, Value, MDEFreeMovementMgt_GC.GetFreeTakeCaption()));

        ClearPutBox();
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Create();
        CurrPage.BETADDToggleSwitch.Text(ActivateCancelLbl);
        // Format(NodeID_G::ToggleSwitch)
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        TempMDEProcess_GTT."Is Cancel" := not TempMDEProcess_GTT."Is Cancel";
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

        case ErrorOption_G of
            ErrorOption_G::"Ungültiger Wert":
                Message_P := ScanValueIsNotValidErr;
            ErrorOption_G::Lagerort:
                Message_P := ChooseLocationErr;
            ErrorOption_G::"Fehler in CU":
                Message_P := GetLastErrorText;
        end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_LC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        // if Activate_P then begin
        //     DeactivateScan_G := not Activate_P;
        //     CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'keypressevent', 'false')
        // end else begin
        //     DeactivateScan_G := Activate_P;
        //     CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'keypressevent', 'true');
        // end;
    end;

    local procedure UpdatePutBox()
    begin
        if TempMDEProcess_GTT."Transfer Bin Code" = '' then begin
            CurrPage.BETADDScanField.Title('Scanne/Erfasse Ziel-Stellplatz');
        end else
            if TempMDEProcess_GTT."Bin Code" = '' then begin
                CurrPage.BETADDScanField.Title('Scanne/Erfasse Quell-Stellplatz');
            end else begin
                CurrPage.BETADDScanField.Title('Scanne/Erfasse Barcode (oder Quell-Stellplatz)');
            end;
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan_G := true;
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    #region Scan

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    begin
        if not MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then
            HasError_P := true;
        if not HasError_P then begin
            TempMDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEFreeMovementMgt_GC.InitMDEProcessForFreeTake(TempMDEProcess_GTT);
            UpdatePutBox();
        end;
    end;

    local procedure ScanQuantity(Value_P: Text)
    begin
        Evaluate(TempMDEProcess_GTT.Quantity, Value_P);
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
        if WarehouseEmployee_GT."Location Code" = '' then begin
            ErrorOption_G := ErrorOption_G::Lagerort;
            HasError_P := true;
        end;

        if not HasError_P then begin
            TempMDEProcess_GTT."Scan Input" := Value_P;

            if not MDEPostDocuments_LC.Run(TempMDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_G := ErrorOption_G::"Fehler in CU";
            end;

            if not TempMDEProcess_GTT."Is Cancel" then begin  // IF (NOT HasError_L) AND (ScannedValueIs_G = ScannedValueIs_G::EAN) THEN BEGIN
                CurrPage.BETADDToggleSwitch.Text('Storno Aktiviert/Storno Deaktiviert');
                CurrPage.BETADDToggleSwitch.Enable();
                CurrPage.BETADDToggleSwitch.State(false);
            end;
        end;
    end;

    #endregion
}

