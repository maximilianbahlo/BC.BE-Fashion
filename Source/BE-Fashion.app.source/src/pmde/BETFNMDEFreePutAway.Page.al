/// <summary>
/// 
/// 
/// Modules: [pmde]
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
            field(LocationTargetBin; WarehouseEmployee."Location Code" + ' | ' + TempBETFNMDEProcess."Transfer Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Target Bin';
                ToolTip = 'Specifies the current Location and the source bin.';
            }
            field("TempBETFNMDEProcess.Barcode"; TempBETFNMDEProcess.Barcode)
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
                ToolTip = 'Specifies the current item incl. FN attributes.';
            }
            field(FirstBinText; TempBETFNMDEProcess."First Bin Text")
            {
                ApplicationArea = All;
                Caption = 'Bin Proposal';
                Editable = false;
                ToolTip = 'Specifies the current Bin. Additional bins are displayed. All associated bins can be displayed via functions.';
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

                trigger OnAction()
                var
                    BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
                begin
                    if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then begin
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
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        DeactivateScan: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        EnterADecimalErr: Label 'Enter a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        ActivateCancelLbl: Label 'Cancel';

    /// <summary>
    /// Initialize the guiding button.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.BETFNButton.Text(BETFNMDEFreeMovementMgt.GetFreePutAwayCaption());
        CurrPage.BETFNButton.Width('100%');
    end;

    /// <summary>
    /// Process the validate of the guiding button.
    /// </summary>
    local procedure ValidateButton()
    begin
        if BETFNMDEGeneralMgt.LookupWarehouseEmpoyee(WarehouseEmployee, '') then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
            UpdateXpansionControls();
        end;
        ClearPutBox();
    end;

    /// <summary>
    /// Initialize the scan field caption.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEGeneralMgt.GetScanLocationLabel());
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;

    /// <summary>
    /// Process the validate of the scan field.
    /// </summary>
    /// <param name="Value">The scanned value.</param>
    local procedure ValidateScanField(Value: Text)
    var
        ErrorText: Text;
    begin
        if (not DeactivateScan) then begin
            DeactivateScan := true;
            if not BETFNMDEFreeMovementMgt.HandleScanFieldValidateFreePutAway(TempBETFNMDEProcess, Value, ErrorText) then
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText)
            else
                PlaySound(Enum::"BET ADD AudioType"::Success, '');

            ClearPutBox();
            UpdateXpansionControls();
            DeactivateScan := false;
        end;

    end;

    /// <summary>
    /// Initialize the cancel toggle switch caption.
    /// </summary>
    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETFNToggleSwitch.Caption(BETFNMDEGeneralMgt.GetCancelLabel());
        CurrPage.BETFNToggleSwitch.Create();
    end;

    /// <summary>
    /// Process the validate of the cancel button.
    /// </summary>
    /// <param name="Value">The current value.</param>
    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        TempBETFNMDEProcess."Is Cancel" := not TempBETFNMDEProcess."Is Cancel";
        ClearPutBox();
        UpdateXpansionControls();
    end;

    /// <summary>
    /// Clear put box field.
    /// </summary>
    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    /// <summary>
    /// Plays a sound.
    /// </summary>
    /// <param name="BETFNAudioType">The audio type to play.</param>
    /// <param name="Message_P">The message to display.</param>
    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message_P <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgt.ShowErrorText(Message_P);
        end;

        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Updates Controladdin.
    /// </summary>
    local procedure UpdateXpansionControls()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreePutAway(TempBETFNMDEProcess));
        CurrPage.BETFNToggleSwitch.State(TempBETFNMDEProcess."Is Cancel");
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Set the scan (quantity) factor.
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



}

