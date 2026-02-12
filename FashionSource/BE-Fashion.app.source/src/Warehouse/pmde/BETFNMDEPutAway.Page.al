/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407676 "BET FN MDE Put Away"
{
    Caption = 'MDE Put Away';
    PageType = Document;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN MDE Process" = r,
                      tabledata "Item" = r,
                      tabledata "Warehouse Employee" = r;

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
            field(Location; TempBETFNMDEProcess."Location Code")
            {
                Caption = 'Location Code';
                Editable = false;
                ToolTip = 'Specifies the scanfield for the MDE.';
            }
            field("MDEProcess_GTT.Barcode"; TempBETFNMDEProcess.Barcode)
            {
                Caption = 'Barcode';
                Editable = false;
                ToolTip = 'Specifies the current Barcode.';
            }
            field(ItemDescription; TempBETFNMDEProcess."Item Descr." + ' ' + TempBETFNMDEProcess."Colour Description" + ' ' + TempBETFNMDEProcess.Size)
            {
                Caption = 'Item Desc.';
                Editable = false;
                ToolTip = 'Specifies the current Item incl. FN Attributes.';
            }
            field(FirstBinText; TempBETFNMDEProcess."First Bin Text")
            {
                Caption = 'Bin Proposal';
                Editable = false;
                ToolTip = 'Specifies the current Bin. Additional bin are displayed. All associated bins can be displayed via functions.';
            }
            field("MDEProcess_GTT.Quantity"; TempBETFNMDEProcess.Quantity)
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
            field(LastScanText; TempBETFNMDEProcess."Last Scan Text")
            {
                Caption = 'Last Scan (GTIN | Quantity | Bin)';
                Editable = false;
            }
            field(LastScanValue; TempBETFNMDEProcess."Last Item Description Scanned")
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
                begin
                    if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then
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
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        DeactivateScan: Boolean;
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
    local procedure ValidateToggleSwitch()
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

