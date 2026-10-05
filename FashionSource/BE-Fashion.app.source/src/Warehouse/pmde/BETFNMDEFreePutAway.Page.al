/// <summary>
/// 
/// 
/// Modules: [pmde]
/// </summary>
page 5407678 "BET FN MDE Free Put Away"
{

    Caption = 'MDE Free Put-away';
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
                    ValidateToggleSwitch();
                end;
            }
            field(LocationTargetBin; TempBETFNMDEProcess."Location Code" + ' | ' + TempBETFNMDEProcess."Transfer Bin Scanned Descr.")
            {
                Caption = 'Location | Source Bin';
                ToolTip = 'Specifies the current Location and the source bin.';
            }
            field("TempBETFNMDEProcess.Barcode"; TempBETFNMDEProcess.Barcode)
            {
                Caption = 'Barcode';
                Editable = false;
            }
            field(ItemDescription; TempBETFNMDEProcess."Item Descr." + ' ' + TempBETFNMDEProcess."Colour Description" + ' ' + TempBETFNMDEProcess.Size)
            {
                Caption = 'Item Desc.';
                Editable = false;
                ToolTip = 'Specifies the current item incl. FN attributes.';
            }
            field(FirstBinText; TempBETFNMDEProcess."First Bin Text")
            {
                Caption = 'Bin Proposal';
                Editable = false;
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
                Caption = 'Last Scan (GTIN | Quantity | Bin)';
                Editable = false;
            }
            field(LastItemDescriptionScanned; TempBETFNMDEProcess."Last Item Description Scanned")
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
                    BETFNMDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
                begin

                    if not BETFNMDEGeneralMgt_LC.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then
                        BETFNMDEGeneralMgt_LC.ShowErrorText(GetLastErrorText());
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

    trigger OnOpenPage()
    begin
        BETFNMDEGeneralMgtGlobal.SetMDEProcessLocation(TempBETFNMDEProcess);
        BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
    end;

    protected var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;

    var

        WarehouseEmployee: Record "Warehouse Employee";
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEGeneralMgtGlobal: Codeunit "BET FN MDE General Mgt";
        DeactivateScan: Boolean;

    /// <summary>
    /// Initialize the guiding button.
    /// </summary>
    local procedure InitializeButton()
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            CurrPage.BETFNButton.Text(BETFNMDEFreeMovementMgt.GetChooseLocationCaption())
        else
            CurrPage.BETFNButton.Text(BETFNMDEFreeMovementMgt.GetFreePutAwayCaption());
        CurrPage.BETFNButton.Width('100%');
    end;

    /// <summary>
    /// Process the validate of the guiding button.
    /// </summary>
    local procedure ValidateButton()
    begin
        if BETFNMDEGeneralMgtGlobal.LookupWarehouseEmployee(WarehouseEmployee, '') then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
        end;
        UpdateXpansionControls();
        ClearPutBox();
    end;

    /// <summary>
    /// Initialize the scan field caption.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreePutAway(TempBETFNMDEProcess));
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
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
        end;

        ClearPutBox();
        UpdateXpansionControls();
        DeactivateScan := false;
    end;

    /// <summary>
    /// Initialize the cancel toggle switch caption.
    /// </summary>
    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETFNToggleSwitch.Caption(BETFNMDEGeneralMgtGlobal.GetCancelLabel());
        CurrPage.BETFNToggleSwitch.Create();
    end;

    /// <summary>
    /// Process the validate of the cancel button.
    /// </summary>
    local procedure ValidateToggleSwitch()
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
        BETFNMDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        if BETFNMDEGeneralMgt_LC.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message_P <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgt_LC.ShowErrorText(Message_P);
        end;

        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Updates Controladdin.
    /// </summary>
    local procedure UpdateXpansionControls()
    begin
        InitializeButton();
        CurrPage.BETFNScanField.Caption(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreePutAway(TempBETFNMDEProcess));
        CurrPage.BETFNToggleSwitch.State(TempBETFNMDEProcess."Is Cancel");
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Set the scan (quantity) factor.
    /// </summary>
    local procedure SetScanFactor()
    var
        BETFNMDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan := true;
        TempBETFNMDEProcess.Quantity := BETFNMDEGeneralMgt_LC.LookupNumpad(TempBETFNMDEProcess.Quantity);
        DeactivateScan := false;
        UpdateXpansionControls();
    end;
}

