/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407723 "BET FN MDE Package Information"
{
    Caption = 'MDE Package Information';
    Editable = false;
    SourceTable = "BET FN Package Header";
    SourceTableTemporary = true;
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
            group(Control5079201)
            {
                ShowCaption = false;
            }
            field(PackageNo; PackageHeader_GT."No.")
            {
                ToolTip = 'Specifies the value of the Package No. field.';
                Caption = 'Package No.';
                Editable = false;
            }
            field(WhseShipmentNo; WarehouseShipmentHeader_GT."No.")
            {
                ToolTip = 'Specifies the value of the Warehouse Shipment No. field.';
                Caption = 'Whs. Shipment No.';
                Editable = false;
            }
            field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
            {
                ToolTip = 'Specifies the value of the Package Weight field.';
                BlankZero = true;
                Caption = 'Package Weight';
                DecimalPlaces = 0 : 2;
                Editable = false;
            }
            field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
            {
                ToolTip = 'Specifies the value of the Package Quantity field.';
                BlankZero = true;
                Caption = 'Items in Package';
                DecimalPlaces = 0 : 2;
                Editable = false;
            }
            field(PackageCount_G; PackageCount_G)
            {
                ToolTip = 'Specifies the value of the Package Count field.';
                BlankZero = true;
                Caption = 'Package Count';
                Editable = false;
            }
            field(ShipmentAgent; WarehouseShipmentHeader_GT."Shipping Agent Code" + '  ' + WarehouseShipmentHeader_GT."BET FN Shipping Agent Name")
            {
                ToolTip = 'Specifies the value of the Shipping Agent field.';
                Caption = 'Shipment Agent';
                Editable = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field(GetTextQtyRemOfTotal2; GetTextQtyRemOfTotal())
            {
                ToolTip = 'Specifies the value of the Qty. packed / Total Qty field.';
                Caption = 'Qty. packed / Total Qty.';
                Editable = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(AllPStatistic_N)
            {
                Caption = 'Assigned Packages';
                Image = Statistics;
                ToolTip = 'Show all assigned Package';

                trigger OnAction()
                begin
                    MDEPickWhseMgt_GC.ShowPackages(WarehouseShipmentHeader_GT."No.", '');
                end;
            }
            action("Package Lines")
            {
                Caption = 'Package Lines';
                Image = Statistics;
                ShortcutKey = 'F6';
                ToolTip = 'Show Package Lines';

                trigger OnAction()
                begin
                    MDEPickWhseMgt_GC.ShowPackageDetails(PackageHeader_GT."No.");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(AllPStatistic_N_Promoted; AllPStatistic_N)
                {
                }
                actionref("Package Lines_Promoted"; "Package Lines")
                {
                }
            }
        }
    }

    var
        PackageHeader_GT: Record "BET FN Package Header";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Customer_GT: Record Customer;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        MDEPickWhseMgt_GC: Codeunit "BET FN MDE Pick Whse Mgt";
        DeactivateScan_G: Boolean;
        QtyTotal_G: Decimal;
        QtyTotalPacked_G: Decimal;
        PackageCount_G: Integer;
        BinContentLbl: Label 'Bin';
        TwoPlaceHolderLbl: Label '%1 / %2', Comment = '%1 %2';
        ValueIsNotValidErr: Label '%1 %2 is not valid.', Comment = '%1 %2';

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text('Paket');
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    begin
        MDEGeneralMgt_GC.LookUpPackage(PackageHeader_GT, '');

        UpdateValues();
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
                if not MDEGeneralMgt_GC.LookUpPackage(PackageHeader_GT, Value) then
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueIsNotValidErr, BinContentLbl, Value))
                else
                    PlaySound(Enum::"BET ADD AudioType"::Success, '');
        end else
            PlaySound(Enum::"BET ADD AudioType"::Error, '');

        UpdateValues();
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        if MDEGeneralMgt_GC.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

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

    local procedure UpdateValues()
    begin
        if PackageHeader_GT."No." = '' then begin
            Clear(WarehouseShipmentHeader_GT);
            Clear(Customer_GT);
            Clear(ShippingUnit_GT);
            exit;
        end;

        WarehouseShipmentHeader_GT.Get(PackageHeader_GT."Shipment No.");
        if PackageHeader_GT."Shipping Unit" <> '' then
            ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit");
        if WarehouseShipmentHeader_GT."BET FN Destination Type" = WarehouseShipmentHeader_GT."BET FN Destination Type"::Customer then
            Customer_GT.Get(WarehouseShipmentHeader_GT."BET FN Destination No");

        PackageHeader_GT.CalcFields(Quantity);
        CalcValues();
    end;

    local procedure GetTextQtyRemOfTotal(): Text
    begin
        if (QtyTotalPacked_G + QtyTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(TwoPlaceHolderLbl, QtyTotalPacked_G, QtyTotal_G));
    end;

    local procedure CalcValues()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            WarehouseShipmentHeader_GT.CalcFields("BET FN Total Quantity Outstd");
            QtyTotal_G := WarehouseShipmentHeader_GT."BET FN Total Quantity Outstd";

            PackageLine_LT.Reset();
            PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
            PackageLine_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageLine_LT.CalcSums(Quantity);
            QtyTotalPacked_G := PackageLine_LT.Quantity;

            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageCount_G := PackageHeader_LT.Count;
        end;
    end;
}

