/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407726 "BET FN MDE Picking Stats Info"
{
    Caption = 'MDE Bin Information';
    Editable = false;
    UsageCategory = None;
    ApplicationArea = All;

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
            field(PickingDocument; WarehouseActivityHeader_GT."No.")
            {
                Caption = 'Picking Document';
                ToolTip = 'Specifies the current Warehouse Activity.';
            }
            field(WhseShipmentNo; WarehouseShipmentHeader_GT."No.")
            {
                Caption = 'Whse. Shipment No.';
                ToolTip = 'Specifies the current Warehouse Shipment.';
            }
            field(PickingType; WarehouseActivityHeader_GT."BET FN Picking Type")
            {
                Caption = 'Picking Type';
                ToolTip = 'Specifies the current Picking Type.';
            }
            field(EmptyLineLbl; EmptyLineLbl)
            {
                ShowCaption = false;
            }
            field(Quantity_G; Quantity_G)
            {
                Caption = 'Total Quantity';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies total quantity of current Logistic Document.';
            }
            field(OutstandingQuantity_G; OutstandingQuantity_G)
            {
                Caption = 'Outstanding Quantity';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies outstanding quantity of current Logistic Document.';
            }
            field(Picked_G; Picked_G)
            {
                Caption = 'picked Quantity';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies picked quantity of current Logistic Document.';
            }
            field(ToPick_G; ToPick_G)
            {
                Caption = 'quantity to pick';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies open picked quantity of current Logistic Document.';
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Positionen)
            {
                Caption = 'Positionen';
                ToolTip = 'Positionen';
                Image = WarehouseRegisters;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Positions';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                begin
                    MDEInformationMgt_GC.ShowCalcValueLines(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT);
                end;
            }
            action(Positions)
            {
                Caption = 'Positions';
                ToolTip = 'Positions.';
                Image = WarehouseRegisters;

                trigger OnAction()
                begin
                    MDEInformationMgt_GC.ShowCalcValueLines(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Reports';

#pragma warning disable AL0432
                actionref(Positionen_Promoted; Positionen)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Actions has been obsoleted';
                    ObsoleteTag = '24.0';
                }
#pragma warning restore AL0432
            }
        }
    }

    var
        WarehouseActivityHeader_GT: Record "Warehouse Activity Header";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        DeactivateScan_G: Boolean;
        OutstandingQuantity_G: Decimal;
        Picked_G: Decimal;
        Quantity_G: Decimal;
        ToPick_G: Decimal;
        BinContentLbl: Label 'Bin';
        EmptyLineLbl: Label '';
        LogisticDocumentLbl: Label 'Logistic Document';
        ValueIsNotValidErr: Label '%1 %2 is not valid.', Comment = '%1 %2';
        LogisticType_G: Option WarehouseShipment,WarehouseActivity;

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text(LogisticDocumentLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    begin
        MDEInformationMgt_GC.LookUpLogisticDocument(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT, '', LogisticType_G);
        CalcValues();
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(MDEInformationMgt_GC.GetMDEScanTitle());
        CurrPage.BETFNScanField.Create();
    end;

    local procedure ValidateScanField(Value: Text)
    begin
        if (not DeactivateScan_G) then begin
            if Value <> '' then
                if not MDEInformationMgt_GC.LookUpLogisticDocument(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT, Value, LogisticType_G) then
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueIsNotValidErr, BinContentLbl, Value))
                else
                    CalcValues();
        end else
            PlaySound(Enum::"BET ADD AudioType"::Error, '');
        ClearPutBox();
    end;

    local procedure InitializeToggleSwitch()
    var
        SwitchDocTypLbl: Label 'Whse.Shipment/Picking';
    begin
        CurrPage.BETADDToggleSwitch.Caption(SwitchDocTypLbl);
        CurrPage.BETADDToggleSwitch.State(true);
        CurrPage.BETADDToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        if Value then
            LogisticType_G := LogisticType_G::WarehouseShipment
        else
            LogisticType_G := LogisticType_G::WarehouseActivity;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_GC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            CurrPage.BETFNScanField.Enable();
        end else begin
            DeactivateScan_G := Activate_P;
            CurrPage.BETFNScanField.Disable();
        end;
    end;

    local procedure StartNodeQuantityField(Value_P: Text)
    begin
    end;

    local procedure CalcValues()
    begin
        MDEInformationMgt_GC.CalcValues(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT, Quantity_G, OutstandingQuantity_G, ToPick_G, Picked_G);
    end;
}

