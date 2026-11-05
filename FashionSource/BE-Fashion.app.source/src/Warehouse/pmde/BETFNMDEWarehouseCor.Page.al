/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407716 "BET FN MDE Warehouse Cor"
{
    Caption = 'Warehouse Correction';
    DataCaptionExpression = CorrectionTypeLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Document;
    SourceTable = "BET FN MDE Process";
    SourceTableTemporary = true;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN MDE Process" = rd,
        tabledata "Location" = r;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
            }
            usercontrol(BETADDButton; "BET ADD Button")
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
            usercontrol(BETADDToggleSwitch; "BET ADD ToggleSwitch")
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
            field("Reason Code"; Rec."Reason Code")
            {
                Editable = false;
            }
            field("Location Code"; Rec."Location Code")
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Location Code field.';
            }
            field("Zone Code"; Rec."Zone Code")
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Zone Code field.';
            }
            field("Bin Code"; Rec."Bin Code")
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Bin Code field.';
            }
            field("Item No."; Rec."Item No.")
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Item No. field.';
            }
            field(Colour; Rec.Colour)
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Colour field.';
            }
            field("Size Run"; Rec."Size Run")
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Size Run field.';
            }
            field(Size; Rec.Size)
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Size field.';
            }
            field(Quantity; Rec.Quantity)
            {
                Editable = false;
                ToolTip = 'Specifies the value of the Quantity field.';

                trigger OnAssistEdit()
                begin
                    SetQuantity(Rec);
                end;
            }
            field("Total Quantity"; Rec."Total Quantity")
            {
                Editable = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Select Location")
            {
                Caption = 'Change Location';
                ToolTip = 'Change Location';
                Image = ChangeStatus;

                trigger OnAction()
                begin
                    SelectLocation(Rec);
                end;
            }
            action("Select Reason Code")
            {
                Caption = 'Select Reason Code';
                ToolTip = 'Select Reason Code';
                Image = AdjustEntries;

                trigger OnAction()
                begin
                    SelectReasonCode(Rec);
                end;
            }
            action("Insert Quantity")
            {
                Caption = 'Insert Quantity';
                ToolTip = 'Change Quantity';
                Image = Calculate;
                Visible = false;

                trigger OnAction()
                begin
                    SetQuantity(Rec);
                end;
            }
        }
        area(Navigation)
        {
            action("Scan Result")
            {
                Caption = 'Scan Result';
                ToolTip = 'Scan Result';
                Image = BarCode;

                trigger OnAction()
                begin
                    ShowScanResult();
                end;
            }
            action("Bin Content")
            {
                Caption = 'Bin Content';
                ToolTip = 'Bin Content';
                Image = BinContent;
                RunObject = page "BET FN MDE Bin Content PI";
                RunPageLink = "Location Code" = field("Location Code"),
                              "Bin Code" = field("Bin Code");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Select Location_Promoted"; "Select Location")
                {
                }
                actionref("Select Reason Code_Promoted"; "Select Reason Code")
                {
                }
                actionref("Insert Quantity_Promoted"; "Insert Quantity")
                {
                }
                actionref("Scan Result_Promoted"; "Scan Result")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Location', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref("Bin Content_Promoted"; "Bin Content")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        Location_LT: Record Location;
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
        Text_L: Text;
        TextPushButton_L: Text;
    begin
        Rec.Init();
        MDEWarehouseCorrectionMgt_LC.InitMDEWarehouseCorrection(Rec);
        Rec.Insert();

        TempMDEProcess_GTT.Reset();
        TempMDEProcess_GTT.DeleteAll();

        if Rec."Location Code" = '' then begin
            Text_L := LocationLbl;
            ScanState_G := ScanState_G::Location;
            CurrPage.BETADDButton.Visible(false);
        end else begin
            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            CurrPage.BETADDButton.Visible(true);
            if Location_LT.Get(CopyStr(Rec."Location Code", 1, MaxStrLen(Location_LT.Code))) and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;
        if CorrectionTypeLbl = '' then begin
            NegAdjustment_G := true;
            CorrectionTypeLbl := NegativeAdjustmentLbl;
        end;
        Cancel_G := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckBeforeClose();
    end;

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        Cancel_G: Boolean;
        CorrectionTypeLbl: Text;
        NegAdjustment_G: Boolean;
        BinLbl: Label 'Bin';
        CancelScanLbl: Label 'Cancel';
        ConfirmBeforeCloseQst: Label 'The adjustment was not registered.\Do you really want to close, because the Scan results will be lost.';
        ItemLbl: Label 'Item';
        LocationLbl: Label 'Location';
        NegativeAdjustmentLbl: Label 'Neg. Adjustment';
        PositiveAdjustmentLbl: Label 'Pos. Adjustment';
        PostLbl: Label 'Post';
        ScannedNoBinErr: Label 'A bin must be selected first.';
        ScannedNoItemErr: Label 'No items scanned.';
        WasPostedMsg: Label 'Warehouse Correction posted.';
        ScanState_G: Option Bin,Item,Location;

    procedure SetNegativeAdjustment(NegativeAdjustment_P: Boolean)
    begin
        NegAdjustment_G := NegativeAdjustment_P;
        if NegAdjustment_G then
            CorrectionTypeLbl := NegativeAdjustmentLbl
        else
            CorrectionTypeLbl := PositiveAdjustmentLbl;
    end;

    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    var
        Location_LT: Record Location;
        Text_L: Text;
        TextPushButton_L: Text;
    begin
        if Rec."Location Code" = '' then begin
            Text_L := LocationLbl;
            ScanState_G := ScanState_G::Location;
            CurrPage.BETADDButton.Visible(false);
        end else begin
            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            CurrPage.BETADDButton.Visible(true);
            if Location_LT.Get(CopyStr(Rec."Location Code", 1, MaxStrLen(Location_LT.Code))) and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;

        CurrPage.BETADDButton.Text(TextPushButton_L);
        Cancel_G := false;
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    begin
        case ScanState_G of
            ScanState_G::Location:
                SelectLocation(Rec);
            ScanState_G::Bin:
                Error(ScannedNoItemErr);
            ScanState_G::Item:
                PostCorrection(Rec);
        end;
    end;

    /// <summary>
    /// Initializes the ScanField controladdin.
    /// </summary>
    local procedure InitializeScanField()
    var
        Location_LT: Record Location;
        Text_L: Text;
    begin
        if Rec."Location Code" = '' then begin
            Text_L := LocationLbl;
            ScanState_G := ScanState_G::Location;
        end else begin
            Text_L := ItemLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(CopyStr(Rec."Location Code", 1, MaxStrLen(Location_LT.Code))) and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;

        CurrPage.BETFNScanField.Caption(Text_L);
        CurrPage.BETFNScanField.Value('');
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
        Cancel_G := false;
    end;

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value">The value of the ScanField.</param>
    local procedure ValidateScanField(Value: Text)
    begin
        case ScanState_G of
            ScanState_G::Location:
                LocationScan(Rec, Value);
            ScanState_G::Bin:
                BinScan(Rec, Value);
            ScanState_G::Item:
                ItemScan(Rec, Value);
        end;
    end;

    /// <summary>
    /// Initializes the ToggleSwitch controladdin.
    /// </summary>
    local procedure InitializeToggleSwitch()
    var
        Location_LT: Record Location;
    begin
        if Rec."Location Code" = '' then
            ScanState_G := ScanState_G::Location
        else begin
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(CopyStr(Rec."Location Code", 1, MaxStrLen(Location_LT.Code))) and Location_LT."Bin Mandatory" then
                ScanState_G := ScanState_G::Bin;
        end;

        CurrPage.BETADDToggleSwitch.Caption(CancelScanLbl);
        CurrPage.BETADDToggleSwitch.Create();
        Cancel_G := false;
    end;

    /// <summary>
    /// Validates the ToggleSwitch controladdin.
    /// </summary> 
    /// <param name="Value">The value of the ToggleSwitch.</param>
    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        case ScanState_G of
            ScanState_G::Bin:
                Error(ScannedNoBinErr);
            ScanState_G::Item:
                SwitchToggle(Value);
        end;
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType")
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50);
        end;
    end;

    local procedure BinScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.BinCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETFNScanField.Value('');
            CurrPage.BETFNScanField.Caption(ItemLbl);
            CurrPage.BETFNScanField.Focus();
            ScanState_G := ScanState_G::Item;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
            CurrPage.BETFNScanField.Focus();
        end;
    end;

    local procedure ItemScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.ScannedItemCodeIsValid(MDEProcess_PT, TempMDEProcess_GTT, Value_P, ErrorMessage_L, Cancel_G) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            UpdateTotals(MDEProcess_PT);
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETFNScanField.Value('');
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure LocationScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        Location_LT: Record Location;
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
        ErrorMessage_L: Text;
        Text_L: Text;
        TextPushButton_L: Text;
    begin
        CheckLocationChange(MDEProcess_PT, Value_P);
        if MDEWarehouseCorrectionMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);

            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Location_LT.Code))) and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;

            CurrPage.BETADDButton.Text(TextPushButton_L);

            CurrPage.BETFNScanField.Value('');
            CurrPage.BETFNScanField.Caption(Text_L);
            CurrPage.BETADDButton.Visible(true);
            CurrPage.BETFNScanField.Focus();
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETFNScanField.Value('');
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ShowScanResult()
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.ShowScanBuffer(TempMDEProcess_GTT);
    end;

    local procedure SwitchToggle(Value_P: Boolean)
    begin
        if Value_P then
            Cancel_G := true
        else
            Cancel_G := false;
    end;

    local procedure UpdateTotals(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        TempMDEProcess_GTT.Reset();
        TempMDEProcess_GTT.CalcSums(Quantity);
        MDEProcess_PT."Total Quantity" := TempMDEProcess_GTT.Quantity;
        MDEProcess_PT.Modify();
    end;

    local procedure PostCorrection(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.CreateAndPostWhseCorrection(MDEProcess_PT, TempMDEProcess_GTT, ErrorMessage_L, NegAdjustment_G) then begin
            Message(WasPostedMsg);
            SetScanStateFromLocation(MDEProcess_PT);
            CurrPage.BETADDToggleSwitch.State(false);
            Cancel_G := false;
        end else
            if ErrorMessage_L <> '' then
                Message(ErrorMessage_L);
    end;

    local procedure SelectLocation(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
    begin
        CheckLocationChange(MDEProcess_PT, '');
        if MDEWarehouseCorrectionMgt_LC.SelectLocation(MDEProcess_PT) then begin
            CurrPage.BETFNScanField.Value('');
            SetScanStateFromLocation(MDEProcess_PT);
        end;
    end;

    local procedure CheckLocationChange(MDEProcess: Record "BET FN MDE Process"; NewLocationCode: Text)
    var
        TempScan: Record "BET FN MDE Process" temporary;
        LocationChangeErr: Label 'Correction in location %1 still contains scanned items. Post or deliberately cancel these scans before selecting another location.', Comment = '%1 = location';
    begin
        if NewLocationCode = MDEProcess."Location Code" then
            exit;
        TempScan.Copy(TempMDEProcess_GTT, true);
        TempScan.Reset();
        if not TempScan.IsEmpty() then
            Error(LocationChangeErr, MDEProcess."Location Code");
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        SerialQuantityErr: Label 'Serial %1 for item %2 in correction location %3 uses quantity 1. Use the cancellation action to remove this scan.', Comment = '%1 = serial, %2 = item, %3 = location';
    begin
        if MDEProcess_PT."Serial No." <> '' then
            Error(SerialQuantityErr, MDEProcess_PT."Serial No.", MDEProcess_PT."Item No.", MDEProcess_PT."Location Code");
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, TempMDEProcess_GTT);
        UpdateTotals(MDEProcess_PT);
    end;

    local procedure SetScanStateFromLocation(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        Location_LT: Record Location;
    begin
        Location_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Location_LT.Code)));
        if Location_LT."Bin Mandatory" then begin
            CurrPage.BETFNScanField.Caption(BinLbl);
            ScanState_G := ScanState_G::Bin;
        end else begin
            CurrPage.BETFNScanField.Caption(ItemLbl);
            ScanState_G := ScanState_G::Item;
        end;
        CurrPage.BETADDButton.Text(PostLbl);
        CurrPage.BETADDButton.Visible(true);
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure SelectReasonCode(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
    begin
        MDEWarehouseCorrectionMgt_LC.SelectReasonCode(MDEProcess_PT);
    end;

    local procedure CheckBeforeClose()
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if TempMDEProcess_GTT.Count() > 0 then
            if not ConfirmManagement.GetResponse(ConfirmBeforeCloseQst, false) then
                Error('');
    end;
}

