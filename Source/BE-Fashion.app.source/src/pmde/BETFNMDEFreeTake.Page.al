/// <summary>
/// 
/// 
/// Modules: [pmde]
/// </summary>
page 5407677 "BET FN MDE Free Take"
{
    Caption = 'MDE Free Take';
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
            field(LocationTargetBin; TempBETFNMDEProcess."Location Code" + ' | ' + TempBETFNMDEProcess."Transfer Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Target Bin';
                ToolTip = 'Specifies the current location and the target bin.';
            }
            field(LocationSourceBin; TempBETFNMDEProcess."Location Code" + ' | ' + TempBETFNMDEProcess."Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Source Bin';
                ToolTip = 'Specifies the current location and the source bin.';
            }
            field("TempBETFNMDEProcess.Quantity"; TempBETFNMDEProcess.Quantity)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                ToolTip = 'Specifies the quantity for recording. Start with quantity = 1.';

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
                Caption = 'Last Scan (Bin | Quantity | EAN)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastItem; TempBETFNMDEProcess."Last Item Description Scanned")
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
                var
                    BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
                begin
                    if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Last Item No. Scanned", TempBETFNMDEProcess."Last Item Variant Scanned") then begin
                        BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText);
                    end;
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
                    Item.Get(TempBETFNMDEProcess."Last Item No. Scanned");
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
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        DeactivateScan: Boolean;

    /// <summary>
    /// Initializes the Button.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.BETFNButton.Text(BETFNMDEFreeMovementMgt.GetFreeTakeCaption());
        CurrPage.BETFNButton.Width('100%');
    end;

    /// <summary>
    /// Validates the Button.
    /// </summary>
    local procedure ValidateButton()
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, '') then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            BETFNMDEFreeMovementMgt.InitMDEProcessForFreeTake(TempBETFNMDEProcess);
        end;
        UpdateXpansionControls();
        ClearPutBox();
    end;

    /// <summary>
    /// Initializes the ScanField.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEGeneralMgt.GetScanLocationLabel());
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;

    /// <summary>
    /// Validates the ScanField.
    /// </summary>
    /// <param name="Value">The scanned value.</param>
    local procedure ValidateScanField(Value: Text)
    var
        ErrorText: Text;
    begin
        if (not DeactivateScan) then begin
            DeactivateScan := true;
            if not BETFNMDEFreeMovementMgt.HandleScanFieldValidateFreeTake(TempBETFNMDEProcess, Value, ErrorText) then
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText)
            else
                PlaySound(Enum::"BET ADD AudioType"::Success, '');

            UpdateXpansionControls();
            ClearPutBox();

            DeactivateScan := false;
        end;
    end;

    /// <summary>
    /// Initializes the ToggleSwitch.
    /// </summary>
    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETFNToggleSwitch.Caption(BETFNMDEGeneralMgt.GetCancelLabel());
        CurrPage.BETFNToggleSwitch.Create();
    end;

    /// <summary>
    /// Validates the ToggleSwitch.
    /// </summary>
    /// <param name="Value">The new value of the ToggleSwitch.</param>
    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        TempBETFNMDEProcess."Is Cancel" := Value;
        ClearPutBox();
        UpdateXpansionControls();
    end;

    /// <summary>
    /// Clears the ScanField.
    /// </summary>
    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    /// <summary>
    /// Plays a sound.
    /// </summary>
    /// <param name="BETFNAudioType">The sound to play.</param>
    /// <param name="Message">The message to display during the sound.</param>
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
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Updates Controladdin controls.
    /// </summary>
    local procedure UpdateXpansionControls()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreeTake(TempBETFNMDEProcess));
        CurrPage.BETFNToggleSwitch.State(TempBETFNMDEProcess."Is Cancel");
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Sets the scan factor.
    /// </summary>
    local procedure SetScanFactor()
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan := true;
        TempBETFNMDEProcess.Quantity := BETFNMDEGeneralMgt.LookupNumpad(TempBETFNMDEProcess.Quantity);
        DeactivateScan := false;
        UpdateXpansionControls();
    end;

    #region Scan

    /// <summary>
    /// Sets the scan quantity.
    /// </summary>
    /// <param name="Value">The new quantity.</param>
    local procedure ScanQuantity(Value: Text)
    begin
        Evaluate(TempBETFNMDEProcess.Quantity, Value);
    end;

    #endregion Scan
}

