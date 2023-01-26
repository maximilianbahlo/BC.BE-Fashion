/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407676 "BET FN MDE Put Away"
{
    Caption = 'MDE Put Away';
    PageType = Document;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            usercontrol(BETFNFocusHandler; "BET ADD FocusHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(BETFNSoundHandler; "BET ADD SoundHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(BETFNButton; "BET ADD Button")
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
            usercontrol(BETFNToggleSwitch; "BET ADD ToggleSwitch")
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
            field(Location; WarehouseEmployee."Location Code")
            {
                ApplicationArea = All;
                Caption = 'Location Code';
                Editable = false;
                ToolTip = 'Specifies the scanfield for the MDE.';
            }
            field("MDEProcess_GTT.Barcode"; TempBETFNMDEProcess.Barcode)
            {
                ApplicationArea = All;
                Caption = 'Barcode';
                Editable = false;
                ToolTip = 'Specifies the current Barcode.';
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
                Caption = 'Bin Proposal';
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
            field(LastScanValue; TempBETFNMDEProcess."Last Item Description Scanned")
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

                trigger OnAction()
                begin
                    if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then
                        BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
                end;
            }
            action(Picture)
            {
                ApplicationArea = All;
                Caption = 'Picture';
                Tooltip = 'Picture';
                Image = Picture;

                trigger OnAction()
                var
                    Item: Record Item;
                    BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
                begin
                    Item.Get(TempBETFNMDEProcess."Item No.");
                    BETFNMDEPicturePreview.SetItem(Item);
                    BETFNMDEPicturePreview.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(ShowBinContent_Promoted; ShowBinContent)
                {
                }
                actionref(Picture_Promoted; Picture)
                {
                }
            }
        }
    }

    var
        WarehouseEmployee: Record "Warehouse Employee";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        DeactivateScan: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1, %2';
        EnterADecimalErr: Label 'Put a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        PutAwayLbl: Label 'Put Away';

    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.BETFNButton.Text(PutAwayLbl);
        CurrPage.BETFNButton.Width('100%');
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    var
        Value: Text;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan then
            exit;

        if BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, Value) then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            BETFNMDEPutAwayMgt.InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
        end;
        UpdateXpansionControlls();
    end;

    /// <summary>
    /// Initializes the ScanField controladdin.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEGeneralMgt.GetScanLocationLabel());
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value: Text)
    var
        ErrorText: Text;
    begin
        if (not DeactivateScan) then begin
            DeactivateScan := true;
            if not BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, Value, ErrorText) then
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText)
            else
                PlaySound(Enum::"BET ADD AudioType"::Success, '');

        end;
        ClearPutBox();
        UpdateXpansionControlls();
        DeactivateScan := false;
    end;

    /// <summary>
    /// Initializes the ToggleSwitch controladdin.
    /// </summary>
    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETFNToggleSwitch.Caption(BETFNMDEGeneralMgt.GetCancelLabel());
        CurrPage.BETFNToggleSwitch.Create();
    end;

    /// <summary>
    /// Validates the ToggleSwitch controladdin.
    /// </summary>
    /// <param name="Value">The new value of the ToggleSwitch.</param>
    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan then
            exit;
        TempBETFNMDEProcess."Is Cancel" := not TempBETFNMDEProcess."Is Cancel";
        ClearPutBox();
        UpdateXpansionControlls();
    end;

    /// <summary>
    /// Clear Put Box after scan input is processed
    /// </summary>
    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    /// <summary>
    /// Play sound and show user message on MDE Page
    /// </summary>
    /// <param name="BETFNAudioType">Audio Type</param>
    /// <param name="Message">Message Text</param>
    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message: Text)
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgt.ShowErrorText(Message);
        end;
    end;

    /// <summary>
    /// Enables or disables scan field during scan processing
    /// </summary>
    /// <param name="Activate">Activate Scanfield</param>
    local procedure ActivateScan(Activate: Boolean)
    begin
        if Activate then begin
            DeactivateScan := not Activate;
            CurrPage.BETFNScanField.Enable();
        end else begin
            DeactivateScan := Activate;
            CurrPage.BETFNScanField.Disable();
        end;
    end;

    /// <summary>
    /// Update Put Box Label depending on scan state
    /// </summary>
    local procedure UpdateXpansionControlls()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEPutAwayMgt.GetPutBoxCaption(TempBETFNMDEProcess));
        CurrPage.BETFNToggleSwitch.State(TempBETFNMDEProcess."Is Cancel");
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// 
    /// </summary>
    local procedure SetScanFactor()
    begin
        DeactivateScan := true;
        TempBETFNMDEProcess.Quantity := BETFNMDEGeneralMgt.LookupNumpad(TempBETFNMDEProcess.Quantity);
        DeactivateScan := false;
        UpdateXpansionControlls();
    end;

}

