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
            field("MDEProcess_GTT.Barcode"; TempBETFNMDEProcess.Barcode)
            {
                Caption = 'Barcode';
                Editable = false;
                Visible = false;
                ToolTip = 'Specifies the current Barcode.';
            }
            field(ItemDescription; TempBETFNMDEProcess."Item Descr." + ' ' + TempBETFNMDEProcess."Colour Description" + ' ' + TempBETFNMDEProcess.Size)
            {
                Caption = 'Item Desc.';
                Editable = false;
                Visible = false;
                ToolTip = 'Specifies the current Item incl. FN Attributes.';
            }
            field(FirstBinText; TempBETFNMDEProcess."First Bin Text")
            {
                Caption = 'Bin Proposal';
                Editable = false;
                Visible = false;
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
            field("Next Scan (GTIN | Quantity | Bin)"; TempBETFNMDEProcess."Next EAN For Pick" + ' | ' + Format(TempBETFNMDEProcess."Next Quantity For Pick") + ' | ' + TempBETFNMDEProcess."Next Bin Description For Pick")
            {
                Caption = 'Next Scan (GTIN | Quantity | Bin)';
                Editable = false;
                ToolTip = 'Specifies the next GTIN, quantity and bin to scan.';
            }
            field(NextItemForPutAway; TempBETFNMDEProcess."Next Item Descr. For Pick")
            {
                Caption = 'Next Item';
                Editable = false;
                ToolTip = 'Specifies the next item including its fashion attributes.';
            }
            field(LastScanText; TempBETFNMDEProcess."Last Scan Text")
            {
                Caption = 'Last Scan (GTIN | Quantity | Bin)';
                Editable = false;
                ToolTip = 'Specifies the last scanned GTIN, quantity and bin.';
            }
            field(LastScanValue; TempBETFNMDEProcess."Last Item Description Scanned")
            {
                Caption = 'Last Item';
                Editable = false;
                ToolTip = 'Specifies the last item including its fashion attributes.';
            }
            field(Location; TempBETFNMDEProcess."Location Code")
            {
                Caption = 'Location';
                Editable = false;
                ToolTip = 'Specifies the current location.';
            }
            field(PutAwayDocument; TempBETFNMDEProcess."Source Document No.")
            {
                Caption = 'Put-away Document No.';
                Editable = false;
                ToolTip = 'Specifies the selected put-away document.';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ChangeLocation)
            {
                Caption = 'Change Location';
                ToolTip = 'Change the current location and put-away document.';
                Image = ChangeStatus;

                trigger OnAction()
                var
                    ErrorText: Text;
                begin
                    TempBETFNMDEProcess."Location Code" := '';
                    TempBETFNMDEProcess."Source Document No." := '';
                    TempBETFNMDEProcess."Scan State" := 0;
                    if not BETFNMDEPutAwayMgt.ScanLocation(TempBETFNMDEProcess, '', ErrorText) then begin
                        if ErrorText <> '' then
                            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);
                    end else
                        PlaySound(Enum::"BET ADD AudioType"::Success, '');
                    UpdateXpansionControlls();
                end;
            }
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
            action(Shortfall)
            {
                Caption = 'Cancel Remaining Quantity';
                ToolTip = 'Cancel the outstanding put-away quantity as an inventory difference.';
                Image = Cancel;

                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.ProcessPutAwayShortfallForMDE(TempBETFNMDEProcess);
                    UpdateXpansionControlls();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(ChangeLocation_Promoted; ChangeLocation)
                {
                }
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
    var
        UserLocation: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        // Always preset the location from the user's default warehouse employee.
        // Document selection (required when "Use Put-away Worksheet" = false) happens
        // when the user confirms/changes the location via the button.
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        if not WarehouseEmployee.FindFirst() then
            exit;
        TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
        // When Put-away Worksheet is used no document selection is needed – initialize directly.
        if UserLocation.Get(WarehouseEmployee."Location Code") then
            if UserLocation."Use Put-away Worksheet" then
                BETFNMDEPutAwayMgt.InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
    end;

    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        DeactivateScan: Boolean;
        ActivatePutAwayLbl: Label 'Select Put-Away';
        SelectLocationLbl: Label 'Select Location';

    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.BETFNButton.Width('100%');
        UpdateButton();
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    var
        ErrorText: Text;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan then
            exit;

        if not BETFNMDEPutAwayMgt.ScanLocation(TempBETFNMDEProcess, '', ErrorText) then begin
            if ErrorText <> '' then
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);
        end else
            PlaySound(Enum::"BET ADD AudioType"::Success, '');
        UpdateXpansionControlls();
    end;

    /// <summary>
    /// Initializes the ScanField controladdin.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEPutAwayMgt.GetPutBoxCaption(TempBETFNMDEProcess));
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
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

        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Update Put Box Label depending on scan state
    /// </summary>
    local procedure UpdateXpansionControlls()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEPutAwayMgt.GetPutBoxCaption(TempBETFNMDEProcess));
        CurrPage.BETFNToggleSwitch.State(TempBETFNMDEProcess."Is Cancel");
        CurrPage.BETFNScanField.Focus();
        UpdateButton();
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

    /// <summary>
    /// Updates button label and visibility based on current process state.
    /// </summary>
    local procedure UpdateButton()
    begin
        if TempBETFNMDEProcess."Location Code" = '' then begin
            CurrPage.BETFNButton.Text(SelectLocationLbl);
            CurrPage.BETFNButton.Visible(true);
        end else
            if BETFNMDEPutAwayMgt.UsesPutAwayWorksheet(TempBETFNMDEProcess) then
                CurrPage.BETFNButton.Visible(false)
            else begin
                CurrPage.BETFNButton.Text(ActivatePutAwayLbl);
                CurrPage.BETFNButton.Visible(true);
            end;
    end;
}