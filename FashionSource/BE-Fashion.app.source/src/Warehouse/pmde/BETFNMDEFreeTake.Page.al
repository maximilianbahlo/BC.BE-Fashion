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
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Item" = r;


    layout
    {
        area(Content)
        {
            usercontrol(BETFNFocusHandler; "BET ADD FocusHandler")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#39783 Pending removal - unused control addin (will be removed on version 30)';
                ObsoleteTag = '27.0';
            }
            usercontrol(BETFNSoundHandler; "BET ADD SoundHandler")
            {
            }
            usercontrol(BETFNButton; "BET ADD Button")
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
            usercontrol(BETFNToggleSwitch; "BET ADD ToggleSwitch")
            {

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
                Caption = 'Location | Target Bin';
                ToolTip = 'Specifies the current location and the target bin.';
            }
            field(LocationSourceBin; TempBETFNMDEProcess."Location Code" + ' | ' + TempBETFNMDEProcess."Bin Scanned Descr.")
            {
                Caption = 'Location | Source Bin';
                ToolTip = 'Specifies the current location and the source bin.';
            }
            field("TempBETFNMDEProcess.Quantity"; TempBETFNMDEProcess.Quantity)
            {
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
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
                Caption = 'Last Scan (Bin | Quantity | GTIN)';
                Editable = false;
            }
            field(LastItem; TempBETFNMDEProcess."Last Item Description Scanned")
            {
                Caption = 'Last Item';
                Editable = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowBinContent)
            {
                Caption = 'Bins';
                ToolTip = 'Bins';
                Image = Bins;

                trigger OnAction()
                var
                    BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
                begin
                    if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Last Item No. Scanned", TempBETFNMDEProcess."Last Item Variant Scanned") then
                        BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
                end;
            }
            action(Picture)
            {
                Caption = 'Picture';
                ToolTip = 'Picture';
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

    trigger OnOpenPage()
    begin
        BETFNMDEGeneralMgtGlobal.SetMDEProcessLocation(TempBETFNMDEProcess);
        BETFNMDEFreeMovementMgt.InitMDEProcessForFreeTake(TempBETFNMDEProcess);
    end;

    protected var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;

    var
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEGeneralMgtGlobal: Codeunit "BET FN MDE General Mgt";
        DeactivateScan: Boolean;

    /// <summary>
    /// Initializes the Button.
    /// </summary>
    local procedure InitializeButton()
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            CurrPage.BETFNButton.Text(BETFNMDEFreeMovementMgt.GetChooseLocationCaption())
        else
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
        if BETFNMDEGeneralMgtGlobal.LookupWarehouseEmployee(WarehouseEmployee, '') then begin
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
        CurrPage.BETFNScanField.Caption(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreeTake(TempBETFNMDEProcess));
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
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
        CurrPage.BETFNToggleSwitch.Caption(BETFNMDEGeneralMgtGlobal.GetCancelLabel());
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
        if BETFNMDEGeneralMgtGlobal.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgtGlobal.ShowErrorText(Message);
        end;
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Updates Controladdin controls.
    /// </summary>
    local procedure UpdateXpansionControls()
    begin
        InitializeButton();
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
}

