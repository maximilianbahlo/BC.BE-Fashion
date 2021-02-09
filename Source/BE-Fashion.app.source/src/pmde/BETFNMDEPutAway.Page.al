/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407676 "BET FN MDE Put Away"
{
    // //Offen ist die Umbuchung, eigene Funktion oder Standard!?!?
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Put Away';
    PageType = Document;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            usercontrol(FocusHandler; "BET FN FocusHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(SoundHandler; "BET FN SoundHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(Button; "BET FN Button")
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
            usercontrol(ScanField; "BET FN ScanField")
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
            usercontrol(ToggleSwitch; "BET FN ToggleSwitch")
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
            field("WarehouseEmployee_GT.""Location Code"""; WarehouseEmployee_GT."Location Code")
            {
                ApplicationArea = All;
                Caption = 'Location';
                Editable = false;
                ToolTip = 'Specifies the scanfield for the MDE. ';
            }
            field("MDEProcess_GTT.Barcode"; MDEProcess_GTT.Barcode)
            {
                ApplicationArea = All;
                Caption = 'Barcode';
                Editable = false;
                ToolTip = 'Specifies the current Barcode';
            }
            field("MDEProcess_GTT.""Item Description"" + ' ' + MDEProcess_GTT.""Colour Description"" + ' ' + MDEProcess_GTT.Size"; MDEProcess_GTT."Item Description" + ' ' + MDEProcess_GTT."Colour Description" + ' ' + MDEProcess_GTT.Size)
            {
                ApplicationArea = All;
                Caption = 'Item Desc.';
                Editable = false;
                ToolTip = 'Specifies the current Item incl. FN Attributes.';
            }
            field("MDEProcess_GTT.""First Bin Text"""; MDEProcess_GTT."First Bin Text")
            {
                ApplicationArea = All;
                Caption = 'Stellplatz Vorschlag';
                Editable = false;
                ToolTip = 'Specifies the current Bin. Additional bin are displayed. All associated bins can be displayed via functions.';
            }
            field("MDEProcess_GTT.Quantity"; MDEProcess_GTT.Quantity)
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
            field("MDEProcess_GTT.""Last Scan Text"""; MDEProcess_GTT."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'Last Scan (EAN | Quantity | Bin)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field("MDEProcess_GTT.""Last Item Description Scanned"""; MDEProcess_GTT."Last Item Description Scanned")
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
                    if not MDEGeneralMgt_LC.SKUInformationShowBinsFromItemVariant(MDEProcess_GTT."Item No.", MDEProcess_GTT."Variant Code") then begin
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
                    Item_LT.Get(MDEProcess_GTT."Item No.");
                    MDEPicturePreview_LP.SetItem(Item_LT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
        }
    }

    var
        MDEProcess_GTT: Record "BET FN MDE Process" temporary;
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEPutAwayMgt_GC: Codeunit "BET FN MDE Put Away Mgt";
        ScannedValueIs_G: Option Fehler,WAH,Bin,EAN,Lagerort,Quantity;
        ErrorOption_G: Option "Ungültiger Wert",Lagerort,"Fehler in CU";
        DeactivateScan_G: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.';
        EnterADecimalErr: Label 'Put a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        PutAwayLbl: Label 'Put Away';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel Activate/Cancel Deactivate';

    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.Button.Create();
        CurrPage.Button.Text(PutAwayLbl);
        CurrPage.Button.Width('100%');
        // ID: Format(NodeID_G::GuidingButtonID)
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    var
        Value_P: Text;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        CurrPage.Button.Color(Enum::"BET FN Controladdin Color"::Blue);
        if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then begin
            MDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEPutAwayMgt_GC.InitMDEProcessForPutAwayFromReceipt(MDEProcess_GTT);
        end;
        UpdatePutBox();
    end;

    /// <summary>
    /// Initializes the ScanField controladdin.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.ScanField.Create();
        CurrPage.ScanField.Title(ScanLocationLbl);
        // Format(NodeID_G::PutBoxID), '', 'value:,icon:keyboard,keypressevent:true,disabled:true,scanActive:true');
    end;

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value_P">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value_P: Text)
    var
        HasError_P: Boolean;
    begin
        // TODO: change = OnValidate, keypress = ?
        if (not DeactivateScan_G) /*and (EventName_P in ['change', 'keypress'])*/ then begin
            if Value_P <> '' then begin
                HasError_P := StrLen(Value_P) > 20;
                if not HasError_P then
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value_P);
                if not (ScannedValueIs_G in [ScannedValueIs_G::Bin, ScannedValueIs_G::EAN, ScannedValueIs_G::Lagerort, ScannedValueIs_G::Quantity]) then begin
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    HasError_P := true;
                end;

                if not HasError_P then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::Lagerort:
                            ScanLocation(Value_P, HasError_P);
                        ScannedValueIs_G::Quantity:
                            ScanQuantity(Value_P);
                        ScannedValueIs_G::Bin:
                            ScanEANandBIN(Value_P, HasError_P);
                        ScannedValueIs_G::EAN:
                            ScanEANandBIN(Value_P, HasError_P);
                    end;
                    UpdatePutBox();
                end;
                if HasError_P then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET FN BET FN AudioType"::ErrorScan, StrSubstNo(ScanValueIsNotValidErr, Value_P, MDEPutAwayMgt_GC.GetPutAwayCaption));
                end;
            end;
        end else begin
            PlaySound(Enum::"BET FN BET FN AudioType"::Error, StrSubstNo(ScanValueIsNotValidErr, Value_P, MDEPutAwayMgt_GC.GetPutAwayCaption));
        end;
        ClearPutBox();
    end;

    /// <summary>
    /// Initializes the ToggleSwitch controladdin.
    /// </summary>
    local procedure InitializeToggleSwitch()
    begin
        CurrPage.ToggleSwitch.Create();
        CurrPage.ToggleSwitch.Text(ActivateCancelLbl);
        // ID: Format(NodeID_G::ToggleSwitch)
    end;

    /// <summary>
    /// Validates the ToggleSwitch controladdin.
    /// </summary>
    /// <param name="Value">The new value of the ToggleSwitch.</param>
    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;
        MDEProcess_GTT."Is Cancel" := not MDEProcess_GTT."Is Cancel";
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.ScanField.Text('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET FN BET FN AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        CurrPage.SoundHandler.Play(BETFNAudioType);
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
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::PutBoxID),
            //   'keypressevent',
            //   'false')
        end else begin
            DeactivateScan_G := Activate_P;
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::PutBoxID),
            //   'keypressevent',
            //   'true');
        end;
    end;

    local procedure UpdatePutBox()
    begin
        if MDEProcess_GTT.Barcode = '' then begin
            CurrPage.ScanField.Title('Scanne/Erfasse Barcode');
        end else begin
            CurrPage.ScanField.Title('Scanne/Erfasse Stellplatz');
        end;
    end;

    local procedure SetScanFactor()
    begin
        DeactivateScan_G := true;
        MDEProcess_GTT.Quantity := MDEGeneralMgt_GC.LookupNumpad(MDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    begin
        if not MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then
            HasError_P := true;
        if not HasError_P then begin
            MDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEPutAwayMgt_GC.InitMDEProcessForPutAwayFromReceipt(MDEProcess_GTT);
        end;
    end;

    local procedure ScanQuantity(Value_P: Text)
    begin
        Evaluate(MDEProcess_GTT.Quantity, Value_P);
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
            MDEProcess_GTT."Scan Input" := Value_P;
            if not MDEPostDocuments_LC.Run(MDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_G := ErrorOption_G::"Fehler in CU";
            end;
        end;

        if not MDEProcess_GTT."Is Cancel" then begin
            CurrPage.ToggleSwitch.Text('Storno Aktiviert/Storno Deaktiviert');
        end;
    end;
}

