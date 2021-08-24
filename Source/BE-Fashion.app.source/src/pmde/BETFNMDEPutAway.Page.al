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
            field(Location; WarehouseEmployee_GT."Location Code")
            {
                ApplicationArea = All;
                Caption = 'Location Code';
                Editable = false;
                ToolTip = 'Specifies the scanfield for the MDE.';
            }
            field("MDEProcess_GTT.Barcode"; TempMDEProcess_GTT.Barcode)
            {
                ApplicationArea = All;
                Caption = 'Barcode';
                Editable = false;
                ToolTip = 'Specifies the current Barcode.';
            }
            field(ItemDescription; TempMDEProcess_GTT."Item Description" + ' ' + TempMDEProcess_GTT."Colour Description" + ' ' + TempMDEProcess_GTT.Size)
            {
                ApplicationArea = All;
                Caption = 'Item Desc.';
                Editable = false;
                ToolTip = 'Specifies the current Item incl. FN Attributes.';
            }
            field(FirstBinText; TempMDEProcess_GTT."First Bin Text")
            {
                ApplicationArea = All;
                Caption = 'Bin Proposal';
                Editable = false;
                ToolTip = 'Specifies the current Bin. Additional bin are displayed. All associated bins can be displayed via functions.';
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
                Caption = 'Last Scan (EAN | Quantity | Bin)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastScanValue; TempMDEProcess_GTT."Last Item Description Scanned")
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
                    BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
                begin
                    if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempMDEProcess_GTT."Item No.", TempMDEProcess_GTT."Variant Code") then
                        BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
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
                    Item: Record Item;
                    BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
                begin
                    Item.Get(TempMDEProcess_GTT."Item No.");
                    BETFNMDEPicturePreview.SetItem(Item);
                    BETFNMDEPicturePreview.RunModal();
                end;
            }
        }
    }

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEPutAwayMgt_GC: Codeunit "BET FN MDE Put Away Mgt";
        ScannedValueIs_G: Option Error,WAH,Bin,EAN,Location,Quantity;
        DeactivateScan: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.', Comment = '%1, %2';
        EnterADecimalErr: Label 'Put a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        PutAwayLbl: Label 'Put Away';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel';

    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text(PutAwayLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    var
        Value_P: Text;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan then
            exit;

        if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then begin
            TempMDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEPutAwayMgt_GC.InitMDEProcessForPutAwayFromReceipt(TempMDEProcess_GTT);
        end;
        UpdatePutBox();
    end;

    /// <summary>
    /// Initializes the ScanField controladdin.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETADDScanField.Caption(ScanLocationLbl);
        CurrPage.BETADDScanField.Create();
    end;

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value_P">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value_P: Text)
    var
        ErrorText: Text;
    begin
        if (not DeactivateScan) then begin
            DeactivateScan := true;
            if not MDEPutAwayMgt_GC.HandleScanFieldValidate(TempMDEProcess_GTT, Value_P, ErrorText) then
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);

        end;
        UpdatePutBox();
        ClearPutBox();
        DeactivateScan := false;
    end;

    /// <summary>
    /// Initializes the ToggleSwitch controladdin.
    /// </summary>
    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Caption(ActivateCancelLbl);
        CurrPage.BETADDToggleSwitch.Create();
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
        TempMDEProcess_GTT."Is Cancel" := not TempMDEProcess_GTT."Is Cancel";
        ClearPutBox();
    end;
    /// <summary>
    /// Clear Put Box after scan input is processed
    /// </summary>
    local procedure ClearPutBox()
    begin
        CurrPage.BETADDScanField.Value('');
    end;

    /// <summary>
    /// Play sound and show user message on MDE Page
    /// </summary>
    /// <param name="BETFNAudioType">Audio Type</param>
    /// <param name="Message">Message Text</param>
    /// 
    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message: Text)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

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
            CurrPage.BETADDScanField.Enable();
        end else begin
            DeactivateScan := Activate;
            CurrPage.BETADDScanField.Disable();
        end;
    end;

    /// <summary>
    /// Update Put Box Label depending on scan state
    /// </summary>
    local procedure UpdatePutBox()
    begin
        CurrPage.BETADDScanField.Caption(MDEPutAwayMgt_GC.GetPutBoxCaption(TempMDEProcess_GTT));
        CurrPage.BETADDToggleSwitch.State(TempMDEProcess_GTT."Is Cancel");
    end;

    local procedure SetScanFactor()
    begin
        DeactivateScan := true;
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_GC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        DeactivateScan := false;
    end;

}

