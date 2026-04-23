/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407720 "BET FN MDE SKU Information"
{
    Caption = 'MDE SKU Information';
    Editable = false;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Warehouse Employee" = r;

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
            field(ScannedValue_G; ScannedValue_G)
            {
                Caption = 'GTIN Code';
                Importance = Promoted;
                Style = Strong;
                StyleExpr = true;
                ToolTip = 'Specifies the current scan value.';
            }
            field(ItemNo; ItemVariant_GT."Item No.")
            {
                Caption = 'Item No.';
                ToolTip = 'Specifies the Item No.';
            }
            field("Item_GT.Description"; Item_GT.Description)
            {
                Caption = 'Description';
                ToolTip = 'Specifies the Item Description.';
            }
            field("ItemVariant_GT.Colour"; ItemVariant_GT."BET FN Colour")
            {
                Caption = 'Colour Code';
                ToolTip = 'Specifies the Item Colour Code.';
            }
            field(SizeRun; ItemVariant_GT."BET FN Size Run")
            {
                Caption = 'Size Run';
                ToolTip = 'Specifies the size run of the Item.';
            }
            field("ItemVariant_GT.Size"; ItemVariant_GT."BET FN Size")
            {
                Caption = 'Size Code';
                ToolTip = 'Specifies the Size from Item.';
            }
            field(LocationCode_G; LocationCode_G)
            {
                Caption = 'Location Code';
                ToolTip = 'Specifies the Location for Inventory and Bin Content.';
            }
            field("Item_GT.Inventory"; Item_GT.Inventory)
            {
                Caption = 'Inventory';
                ToolTip = 'Specifies the inventory of the SKU.';
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ShowBinContent)
            {
                Caption = 'Bins';
                ToolTip = 'Bins';
                Image = Bins;

                trigger OnAction()
                begin
                    Clear(MDEGeneralMgt_GC);
                    if not MDEGeneralMgt_GC.SKUInformationShowBinsFromItemVariant(ItemVariant_GT."Item No.", ItemVariant_GT.Code) then
                        MDEGeneralMgt_GC.ShowErrorText(GetLastErrorText());
                end;
            }
            action(Picture)
            {
                Caption = 'Picture';
                ToolTip = 'Picture';
                Image = Picture;

                trigger OnAction()
                var
                    MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                begin
                    MDEPicturePreview_LP.SetItem(Item_GT);
                    MDEPicturePreview_LP.RunModal();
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
        Item_GT: Record Item;
        ItemVariant_GT: Record "Item Variant";
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ScannedValue_G: Code[20];
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        LocationMustBeChoosedErr: Label 'Select Location.';
        NoValidValueScannedErr: Label 'Invalid value scanned.';
        NoValidValueWasScannedErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        ErrorOption_G: Option "Ungültiger Wert","Fehler in CU",Lagerort;

    local procedure InitializeButton()
    var
        ScanLocationLbl: Label 'Scan/Enter Location';
    begin
        CurrPage.BETADDButton.Text(ScanLocationLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    begin
        if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, '') then begin
            LocationCode_G := WarehouseEmployee_GT."Location Code";
            UpdatePutBox();
        end;
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(MDEInformationMgt_GC.GetMDEScanTitle());
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        HasError_L: Boolean;
    begin
        if not DeactivateScan_G then
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if not HasError_L then
                    BETFNMDEScannedValue := MDEGeneralMgt_GC.WhatIsScanned(CopyStr(Value, 1, 50));

                if not (BETFNMDEScannedValue in [BETFNMDEScannedValue::EAN, BETFNMDEScannedValue::Location]) then begin
                    HasError_L := true;
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                end;

                if not HasError_L then
                    case BETFNMDEScannedValue of
                        BETFNMDEScannedValue::Location:
                            ScanLocation(Value, HasError_L);
                        BETFNMDEScannedValue::EAN:
                            ScanEAN(Value, HasError_L);
                    end;
                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(NoValidValueWasScannedErr, Value, MDEInformationMgt_GC.GetEANCaption()));
                end else
                    PlaySound(Enum::"BET ADD AudioType"::Success, '');
            end else
                PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(NoValidValueWasScannedErr, Value, MDEInformationMgt_GC.GetEANCaption()));

        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        if MDEGeneralMgt_GC.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if (BETFNAudioType <> BETFNAudioType::Success) then
            case ErrorOption_G of
                ErrorOption_G::"Ungültiger Wert":
                    Message_P := NoValidValueScannedErr;
                ErrorOption_G::Lagerort:
                    Message_P := LocationMustBeChoosedErr;
            end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_GC.ShowErrorText(Message_P);
        end;
    end;

    local procedure UpdatePutBox()
    var
        ScanBarcodeLbl: Label 'Scan/Enter Barcode';
    begin
        CurrPage.BETFNScanField.Caption(ScanBarcodeLbl);
    end;

    #region Scan

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    var
        Location_LT: Record Location;
    begin
        if not Location_LT.Get(CopyStr(Value_P, 1, MaxStrLen(Location_LT."Code"))) then begin
            ErrorOption_G := ErrorOption_G::Lagerort;
            HasError_P := true;
        end else begin
            LocationCode_G := CopyStr(Value_P, 1, MaxStrLen(LocationCode_G));
            ClearItemFields();
            UpdatePutBox();
        end;
    end;

    local procedure ScanEAN(Value_P: Text; var HasError_P: Boolean)
    begin
        if not HasError_P then
            if not MDEGeneralMgt_GC.GetItemVariantFromItemReferenceBarcode(CopyStr(Value_P, 1, 20), ItemVariant_GT) then begin
                HasError_P := true;
                Clear(Item_GT);
                Clear(ScannedValue_G);
            end else begin
                Item_GT.Get(ItemVariant_GT."Item No.");
                Item_GT.SetFilter("Location Filter", LocationCode_G);
                Item_GT.SetFilter("Variant Filter", ItemVariant_GT.Code);
                Item_GT.CalcFields(Inventory);
                ScannedValue_G := CopyStr(Value_P, 1, MaxStrLen(ScannedValue_G));
            end;
    end;

    local procedure ClearItemFields()
    begin
        Clear(Item_GT);
        Clear(ItemVariant_GT);
    end;

    #endregion
}

