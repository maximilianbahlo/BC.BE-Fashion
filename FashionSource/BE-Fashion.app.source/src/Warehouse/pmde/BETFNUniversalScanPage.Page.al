page 5232598 "BET FN Universal Scan Page"
{
    Caption = 'Universal Scan Page';
    PageType = Card;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    SourceTable = "BET FN MDE Process";
    SourceTableTemporary = true;
    DataCaptionExpression = CurrPage.Caption();

    layout
    {
        area(Content)
        {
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
            usercontrol(BETFNBarcodeScanner; BarcodeScannerProviderAddIn)
            {
                Visible = NativeBarcodeScannerEnabled;

                trigger ControlAddInReady(IsSupported: Boolean)
                begin
                    if not NativeBarcodeScannerEnabled then
                        exit;

                    if IsSupported then
                        CurrPage.BETFNBarcodeScanner.RequestBarcodeScannerAsync(
                            'com.businesscentral.barcode.receive_barcode', 'com.businesscentral.barcode.receive_category',
                            'com.symbol.datawedge.data_string', 'com.symbol.datawedge.label_type');

                    if ShowLegacyScanField = not IsSupported then
                        exit;

                    ShowLegacyScanField := not IsSupported;
                    CurrPage.Update(false);
                end;

                trigger BarcodeReceived(Barcode: Text; Format: Text)
                begin
                    if NativeBarcodeScannerEnabled and not ShowLegacyScanField then
                        ValidateScanField(Barcode);
                end;
            }
            group(ScanFieldFallback)
            {
                ShowCaption = false;
                Visible = ShowLegacyScanField;

                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    trigger OnReady()
                    begin
                        InitializeScanField();
                    end;

                    trigger OnValidate(Value: Text)
                    begin
                        if ShowLegacyScanField then
                            ValidateScanField(Value);
                    end;
                }
            }

            field("MDEProcess_GTT.Quantity"; Rec.Quantity)
            {
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                Visible = QuantityFieldVisible;
                trigger OnAssistEdit()
                begin
                    SetScanFactor();
                end;

                trigger OnDrillDown()
                begin
                    SetScanFactor();
                end;
            }
            field(DisplayField1; DisplayFieldValueArray[1])
            {
                CaptionClass = DisplayFieldCaptionArray[1];
                Editable = false;
                Visible = DisplayField1Visible;
                ToolTip = ' ';
            }
            field(DisplayField2; DisplayFieldValueArray[2])
            {
                CaptionClass = DisplayFieldCaptionArray[2];
                Editable = false;
                Visible = DisplayField2Visible;
                ToolTip = ' ';
            }
            field(DisplayField3; DisplayFieldValueArray[3])
            {
                CaptionClass = DisplayFieldCaptionArray[3];
                Editable = false;
                Visible = DisplayField3Visible;
                ToolTip = ' ';
            }
            field(DisplayField4; DisplayFieldValueArray[4])
            {
                CaptionClass = DisplayFieldCaptionArray[4];
                Editable = false;
                Visible = DisplayField4Visible;
                ToolTip = ' ';
            }
            field(DisplayField5; DisplayFieldValueArray[5])
            {
                CaptionClass = DisplayFieldCaptionArray[5];
                Editable = false;
                Visible = DisplayField5Visible;
                ToolTip = ' ';
            }
            field(DisplayField6; DisplayFieldValueArray[6])
            {
                CaptionClass = DisplayFieldCaptionArray[6];
                Editable = false;
                Visible = DisplayField6Visible;
                ToolTip = ' ';
            }
            field(DisplayField7; DisplayFieldValueArray[7])
            {
                CaptionClass = DisplayFieldCaptionArray[7];
                Editable = false;
                Visible = DisplayField7Visible;
                ToolTip = ' ';
            }
            field(DisplayField8; DisplayFieldValueArray[8])
            {
                CaptionClass = DisplayFieldCaptionArray[8];
                Editable = false;
                Visible = DisplayField8Visible;
                ToolTip = ' ';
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
        }
    }

    actions
    {
        area(Processing)
        {
            action(ChangeLocation)
            {
                Caption = 'Change Location';
                ToolTip = 'Change the current location.';
                Visible = ChangeLocationVisible;
                Image = ChangeStatus;

                trigger OnAction()
                begin
                    ProcessDefinition.ExecuteAction(3, Rec);
                    UpdateXpansionControlls();
                end;
            }
            action(ShowBinContent)
            {
                Caption = 'Bins';
                ToolTip = 'Bins';
                Visible = ShowBinContentVisible;
                Image = Bins;

                trigger OnAction()
                begin
                    ProcessDefinition.ExecuteAction(1, Rec);
                end;
            }
            action(Picture)
            {
                Caption = 'Picture';
                ToolTip = 'Picture';
                Visible = PictureVisible;
                Image = Picture;

                trigger OnAction()
                begin
                    ProcessDefinition.ExecuteAction(2, Rec);
                end;
            }
            action(Statistics)
            {
                Caption = 'Statistics';
                ToolTip = 'Statistics';
                Visible = StatisticsVisible;
                Image = Statistics;

                trigger OnAction()
                begin
                    ProcessDefinition.ExecuteAction(4, Rec);
                end;
            }
            action(Shortfall)
            {
                Caption = 'Cancel Remaining Quantity';
                ToolTip = 'Cancel the outstanding put-away quantity as an inventory difference.';
                Visible = ShortfallVisible;
                Image = Cancel;

                trigger OnAction()
                begin
                    ProcessDefinition.ExecuteAction(5, Rec);
                    UpdateXpansionControlls();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Home';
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
            group(Category_Report)
            {
                Caption = 'Report';
                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref(Shortfall_Promoted; Shortfall)
                {
                }
            }
        }
    }

    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        ProcessDefinition: Interface BETFNScanProcessDefinition;
        ProcessType: Enum "BET FN Universal Scan Process";
        DeactivateScan: Boolean;
        NativeBarcodeScannerEnabled: Boolean;
        ShowLegacyScanField: Boolean;
        ScanFieldCaption: Text;
        QuantityFieldVisible: Boolean;
        ShowBinContentVisible: Boolean;
        PictureVisible: Boolean;
        ChangeLocationVisible: Boolean;
        StatisticsVisible: Boolean;
        ShortfallVisible: Boolean;
        DisplayFieldCaptionArray: array[8] of Text;
        DisplayFieldValueArray: array[8] of Text;
        DisplayField1Visible: Boolean;
        DisplayField2Visible: Boolean;
        DisplayField3Visible: Boolean;
        DisplayField4Visible: Boolean;
        DisplayField5Visible: Boolean;
        DisplayField6Visible: Boolean;
        DisplayField7Visible: Boolean;
        DisplayField8Visible: Boolean;

    trigger OnOpenPage()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.SetLoadFields("Use Native Barcode Scanner");
        if BETFNBEWarehouseSetup.Get() then
            NativeBarcodeScannerEnabled := BETFNBEWarehouseSetup."Use Native Barcode Scanner";
        ShowLegacyScanField := true;

        Rec.Init();
        Rec.Insert();
        ProcessDefinition := ProcessType;
        CurrPage.Caption(Format(ProcessType));
        SetDisplayFieldCaptions();
        ScanFieldCaption := ProcessDefinition.GetScanFieldCaption(Rec);
        SetDisplayFieldValues();
        SetDisplayFieldVisibility();
        QuantityFieldVisible := ProcessDefinition.IsFieldRelevant(Rec.FieldNo(Quantity));
        SetActionVisibility();
    end;

    procedure SetProcessType(NewProcessType: Enum "BET FN Universal Scan Process")
    begin
        ProcessType := NewProcessType;
    end;

    local procedure SetDisplayFieldCaptions()
    var
        SlotNo: Integer;
    begin
        for SlotNo := 1 to ArrayLen(DisplayFieldCaptionArray) do
            DisplayFieldCaptionArray[SlotNo] := ProcessDefinition.GetDisplayFieldCaption(SlotNo);
    end;

    local procedure SetDisplayFieldValues()
    var
        SlotNo: Integer;
    begin
        for SlotNo := 1 to ArrayLen(DisplayFieldValueArray) do
            DisplayFieldValueArray[SlotNo] := ProcessDefinition.GetDisplayFieldValue(SlotNo, Rec);
    end;

    local procedure SetDisplayFieldVisibility()
    begin
        DisplayField1Visible := ProcessDefinition.IsDisplayFieldRelevant(1);
        DisplayField2Visible := ProcessDefinition.IsDisplayFieldRelevant(2);
        DisplayField3Visible := ProcessDefinition.IsDisplayFieldRelevant(3);
        DisplayField4Visible := ProcessDefinition.IsDisplayFieldRelevant(4);
        DisplayField5Visible := ProcessDefinition.IsDisplayFieldRelevant(5);
        DisplayField6Visible := ProcessDefinition.IsDisplayFieldRelevant(6);
        DisplayField7Visible := ProcessDefinition.IsDisplayFieldRelevant(7);
        DisplayField8Visible := ProcessDefinition.IsDisplayFieldRelevant(8);
    end;

    local procedure SetActionVisibility()
    begin
        ShowBinContentVisible := ProcessDefinition.IsActionRelevant(1);
        PictureVisible := ProcessDefinition.IsActionRelevant(2);
        ChangeLocationVisible := ProcessDefinition.IsActionRelevant(3);
        StatisticsVisible := ProcessDefinition.IsActionRelevant(4);
        ShortfallVisible := ProcessDefinition.IsActionRelevant(5);
    end;

    local procedure InitializeButton()
    begin
        CurrPage.BETFNButton.Text(ProcessDefinition.GetButtonCaption(Rec));
        CurrPage.BETFNButton.Visible(ProcessDefinition.IsButtonRelevant(Rec));
        CurrPage.BETFNButton.Width('100%');
    end;

    local procedure ValidateButton()
    var
        ErrorText: Text;
    begin
        if DeactivateScan then
            exit;

        if not ProcessDefinition.Process(Rec, '', ErrorText) then
            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText)
        else
            PlaySound(Enum::"BET ADD AudioType"::Success, '');
        UpdateXpansionControlls();
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        if not ShowLegacyScanField then
            exit;

        CurrPage.BETFNScanField.Caption(ScanFieldCaption);
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        ErrorText: Text;
    begin
        if (not DeactivateScan) then begin
            DeactivateScan := true;
            if not ProcessDefinition.Process(Rec, Value, ErrorText) then
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText)
            else
                PlaySound(Enum::"BET ADD AudioType"::Success, '');
        end;
        ClearPutBox();
        UpdateXpansionControlls();
        DeactivateScan := false;
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETFNToggleSwitch.Caption(BETFNMDEGeneralMgt.GetCancelLabel());
        CurrPage.BETFNToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch()
    begin
        if DeactivateScan then
            exit;
        Rec."Is Cancel" := not Rec."Is Cancel";
        ClearPutBox();
        UpdateXpansionControlls();
    end;

    local procedure ClearPutBox()
    begin
        if ShowLegacyScanField then
            CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message: Text)
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETFNAudioType);
            Sleep(50);
        end;

        if Message <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgt.ShowErrorText(Message);
        end;
    end;

    local procedure UpdateXpansionControlls()
    begin
        ScanFieldCaption := ProcessDefinition.GetScanFieldCaption(Rec);
        if ShowLegacyScanField then
            CurrPage.BETFNScanField.Caption(ScanFieldCaption);
        CurrPage.BETFNButton.Text(ProcessDefinition.GetButtonCaption(Rec));
        CurrPage.BETFNButton.Visible(ProcessDefinition.IsButtonRelevant(Rec));
        CurrPage.BETFNToggleSwitch.State(Rec."Is Cancel");
        SetDisplayFieldValues();
        if ShowLegacyScanField then
            CurrPage.BETFNScanField.Focus();
    end;

    local procedure SetScanFactor()
    begin
        DeactivateScan := true;
        Rec.Quantity := BETFNMDEGeneralMgt.LookupNumpad(Rec.Quantity);
        DeactivateScan := false;
        UpdateXpansionControlls();
    end;
}
