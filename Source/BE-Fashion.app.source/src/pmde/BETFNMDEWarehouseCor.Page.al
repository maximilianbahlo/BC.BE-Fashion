/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407716 "BET FN MDE Warehouse Cor"
{
    Caption = 'Warehouse Correction';
    DataCaptionExpression = NegativeAdjusmentLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN MDE Process";
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(content)
        {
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
            field("Reason Code"; Rec."Reason Code")
            {
                Tooltip = 'Specifies the value of the Reason Code field.';
                ApplicationArea = All;
            }
            field("Location Code"; Rec."Location Code")
            {
                Tooltip = 'Specifies the value of the Location Code field.';
                ApplicationArea = All;
            }
            field("Zone Code"; Rec."Zone Code")
            {
                Tooltip = 'Specifies the value of the Zone Code field.';
                ApplicationArea = All;
            }
            field("Bin Code"; Rec."Bin Code")
            {
                Tooltip = 'Specifies the value of the Bin Code field.';
                ApplicationArea = All;
            }
            field("Item No."; Rec."Item No.")
            {
                Tooltip = 'Specifies the value of the Item No. field.';
                ApplicationArea = All;
            }
            field(Colour; Rec.Colour)
            {
                Tooltip = 'Specifies the value of the Colour field.';
                ApplicationArea = All;
            }
            field("Size Run"; Rec."Size Run")
            {
                Tooltip = 'Specifies the value of the Size Run field.';
                ApplicationArea = All;
            }
            field(Size; Rec.Size)
            {
                Tooltip = 'Specifies the value of the Size field.';
                ApplicationArea = All;
            }
            field(Quantity; Rec.Quantity)
            {
                Tooltip = 'Specifies the value of the Quantity field.';
                ApplicationArea = All;

                trigger OnAssistEdit()
                begin
                    SetQuantity(TempMDEProcess_GTT);
                end;
            }
            field("Total Quantity"; Rec."Total Quantity")
            {
                Tooltip = 'Specifies the value of the Total Quantity field.';
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Select Location")
            {
                ApplicationArea = All;
                Caption = 'Select Location';
                Tooltip = 'Select Location';
                Image = Warehouse;

                trigger OnAction()
                begin
                    SelectLocation(Rec);
                end;
            }
            action("Select Reason Code")
            {
                ApplicationArea = All;
                Caption = 'Select Reason Code';
                Tooltip = 'Select Reason Code';
                Image = AdjustEntries;

                trigger OnAction()
                begin
                    SelectReasonCode(Rec);
                end;
            }
            action("Insert Quantity")
            {
                ApplicationArea = All;
                Caption = 'Insert Quantity';
                Tooltip = 'Insert Quantity';
                Image = Calculate;

                trigger OnAction()
                begin
                    SetQuantity(Rec);
                end;
            }
        }
        area(navigation)
        {
            action("Scan Result")
            {
                ApplicationArea = All;
                Caption = 'Scan Result';
                Tooltip = 'Scan Result';
                Image = BarCode;

                trigger OnAction()
                begin
                    ShowScanResult(Rec);
                end;
            }
            action("Bin Content")
            {
                ApplicationArea = All;
                Caption = 'Bin Content';
                Tooltip = 'Bin Content';
                Image = BinContent;
                RunObject = Page "BET FN MDE Bin Content PI";
                RunPageLink = "Location Code" = FIELD("Location Code"),
                              "Bin Code" = FIELD("Bin Code");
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
            TextPushButton_L := LocationLbl;
            ScanState_G := ScanState_G::Location;
        end else begin
            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(Rec."Location Code") and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;
        NegAdjustment_G := true;
        Cancel_G := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckBeforeClose();
    end;

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        ScanState_G: Option Bin,Item,Location;
        NegativeAdjusmentLbl: Label 'Neg. Adjustment';
        Cancel_G: Boolean;
        NegAdjustment_G: Boolean;
        ConfirmBeforeCloseQst: Label 'The negative Adjustment was not registered.\Do you really want to close, because the Scan results will be  lost.';
        CanceldbyUserErr: Label 'Canceld by User.';
        DeactivateScan_G: Boolean;
        PostLbl: Label 'Post';
        BinLbl: Label 'Bin';
        CancelScanLbl: Label 'Cancel';
        ItemLbl: Label 'Item';
        LocationLbl: Label 'Location';
        NodeNotImplementedErr: Label 'Node id %1 not implemented.', Comment = '%1';
        ScannedNoItemErr: Label 'No items scanned.';
        ScannedNoBinErr: Label 'A bin must be selected first.';
        WasPostedMsg: Label 'Warehouse Correction posted.';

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
            TextPushButton_L := LocationLbl;
            ScanState_G := ScanState_G::Location;
        end else begin
            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(Rec."Location Code") and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;

        CurrPage.BETADDButton.Text(TextPushButton_L);
        NegAdjustment_G := true;
        Cancel_G := false;
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    begin
        case ScanState_G of
            ScanState_G::Location:
                begin
                    SelectLocation(Rec);
                    LocationScan(Rec, Rec."Location Code");
                end;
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
            if Location_LT.Get(Rec."Location Code") and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;

        CurrPage.BETFNScanField.Value(Text_L);
        CurrPage.BETFNScanField.Create();
        NegAdjustment_G := true;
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
        if Rec."Location Code" = '' then begin
            ScanState_G := ScanState_G::Location;
        end else begin
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(Rec."Location Code") and Location_LT."Bin Mandatory" then begin
                ScanState_G := ScanState_G::Bin;
            end;
        end;

        CurrPage.BETADDToggleSwitch.Caption(CancelScanLbl);
        CurrPage.BETADDToggleSwitch.Create();
        NegAdjustment_G := true;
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
            ScanState_G := ScanState_G::Item;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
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
    end;

    local procedure LocationScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        Location_LT: Record Location;
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
        ErrorMessage_L: Text;
        Text_L: Text;
        TextPushButton_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);

            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(MDEProcess_PT."Location Code") and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;

            CurrPage.BETADDButton.Text(PostLbl);

            CurrPage.BETFNScanField.Value('');
            CurrPage.BETFNScanField.Caption(BinLbl);
            ScanState_G := ScanState_G::Bin;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure ShowScanResult(var MDEProcess_PT: Record "BET FN MDE Process")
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
        if MDEWarehouseCorrectionMgt_LC.SelectLocation(MDEProcess_PT) then begin
            CurrPage.BETFNScanField.Value('');
            SetScanStateFromLocation(MDEProcess_PT);
        end;
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, TempMDEProcess_GTT);
        UpdateTotals(MDEProcess_PT);
    end;

    local procedure SetScanStateFromLocation(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        Location_LT: Record Location;
    begin
        Location_LT.Get(MDEProcess_PT."Location Code");
        if Location_LT."Bin Mandatory" then begin
            CurrPage.BETFNScanField.Caption(BinLbl);
            ScanState_G := ScanState_G::Bin;
        end else begin
            CurrPage.BETFNScanField.Caption(ItemLbl);
            ScanState_G := ScanState_G::Item;
        end;
    end;

    local procedure SelectReasonCode(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "BET FN MDE Warehouse Cor Mgt";
    begin
        MDEWarehouseCorrectionMgt_LC.SelectReasonCode(MDEProcess_PT);
    end;

    local procedure CheckBeforeClose()
    begin
        if TempMDEProcess_GTT.Count > 0 then
            if not Confirm(ConfirmBeforeCloseQst) then
                Error(CanceldbyUserErr);
    end;
}

