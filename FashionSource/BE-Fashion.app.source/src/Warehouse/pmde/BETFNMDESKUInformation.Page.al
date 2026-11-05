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
            field(ScannedValue_G; ScannedValue_G)
            {
                Caption = 'Scan Value';
                Importance = Promoted;
                Style = Strong;
                StyleExpr = true;
                ToolTip = 'Specifies the current scan value.';
            }
            field(ItemNo; Item_GT."No.")
            {
                Caption = 'Item No.';
                ToolTip = 'Specifies the Item No.';
            }
            field("Item_GT.Description"; Item_GT.Description)
            {
                Caption = 'Description';
                ToolTip = 'Specifies the Item Description.';
            }
            field(VariantCode; ItemVariant_GT.Code)
            {
                Caption = 'Variant Code';
                ToolTip = 'Specifies the variant of the resolved item.';
            }
            field(SerialNo; TempInformationResult."Serial No.")
            {
                Caption = 'Serial No.';
                ToolTip = 'Specifies the resolved serial identity.';
            }
            field(LotNo; TempInformationResult."Lot No.")
            {
                Caption = 'Lot No.';
                ToolTip = 'Specifies the resolved lot identity.';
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
                Enabled = HasInformationItem_G;

                trigger OnAction()
                var
                    BinContents: Page "BET FN MDE Bin Contents";
                begin
                    if Item_GT."No." = '' then
                        Error(NoInformationItemErr, LocationCode_G);
                    BinContents.SetInformationContext(Item_GT."No.", TempInformationResult."Variant Code", LocationCode_G);
                    BinContents.RunModal();
                end;
            }
            action(Picture)
            {
                Caption = 'Picture';
                ToolTip = 'Picture';
                Image = Picture;
                Enabled = HasInformationItem_G;

                trigger OnAction()
                var
                    MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                begin
                    if Item_GT."No." = '' then
                        Error(NoInformationItemErr, LocationCode_G);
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
        TempInformationResult: Record "BET FN MDE Process" temporary;
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        DeactivateScan_G: Boolean;
        HasInformationItem_G: Boolean;
        LocationCode_G: Code[10];
        ScannedValue_G: Code[50];
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        NoInformationItemErr: Label 'MDE information in location %1 has no current item. Scan a valid identity or reference before opening item information.', Comment = '%1 = location';

    /// <summary>
    /// Applies a scan to the actual page state without invoking presentation controls.
    /// </summary>
    /// <param name="Value">Complete information input.</param>
    /// <param name="ErrorText">Contextual error.</param>
    /// <returns>True if the information state was updated successfully.</returns>
    procedure ApplyInformationInput(Value: Text; var ErrorText: Text): Boolean
    begin
        if not MDEInformationMgt_GC.ProcessInformationInput(Value, LocationCode_G, TempInformationResult, Item_GT, ItemVariant_GT, ScannedValue_G, BETFNMDEScannedValue, ErrorText) then begin
            ClearItemFields();
            exit(false);
        end;
        LocationCode_G := CopyStr(TempInformationResult."Location Code", 1, MaxStrLen(LocationCode_G));
        HasInformationItem_G := Item_GT."No." <> '';
        exit(true);
    end;

    /// <summary>
    /// Applies the same permitted location transition used by the scanner.
    /// </summary>
    /// <param name="LocationCode">Explicitly selected location.</param>
    /// <param name="ErrorText">Contextual error.</param>
    /// <returns>True for a permitted location.</returns>
    procedure ApplyInformationLocation(LocationCode: Code[10]; var ErrorText: Text): Boolean
    begin
        if not MDEInformationMgt_GC.ChangeInformationLocation(LocationCode, TempInformationResult, Item_GT, ItemVariant_GT, ScannedValue_G, BETFNMDEScannedValue, ErrorText) then begin
            ClearItemFields();
            exit(false);
        end;
        LocationCode_G := CopyStr(TempInformationResult."Location Code", 1, MaxStrLen(LocationCode_G));
        HasInformationItem_G := Item_GT."No." <> '';
        exit(true);
    end;

    /// <summary>
    /// Returns copies of the actual page state for process verification.
    /// </summary>
    /// <param name="ScanResult">Temporary identity.</param>
    /// <param name="InformationItem">Displayed item and inventory filters.</param>
    /// <param name="InformationVariant">Displayed optional variant.</param>
    /// <param name="ScannedValue">Displayed complete scan.</param>
    /// <param name="LocationCode">Current location.</param>
    /// <param name="InputType">Current input classification.</param>
    procedure GetInformationState(var ScanResult: Record "BET FN MDE Process" temporary; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var ScannedValue: Code[50]; var LocationCode: Code[10]; var InputType: Enum "BET FN MDE Scanned Value")
    begin
        ScanResult := TempInformationResult;
        ScanResult."Location Code" := LocationCode_G;
        InformationItem.Copy(Item_GT);
        InformationVariant.Copy(ItemVariant_GT);
        ScannedValue := ScannedValue_G;
        LocationCode := LocationCode_G;
        InputType := BETFNMDEScannedValue;
    end;

    local procedure InitializeButton()
    var
        ScanLocationLbl: Label 'Scan/Enter Location';
    begin
        CurrPage.BETADDButton.Text(ScanLocationLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    var
        ErrorText: Text;
    begin
        if MDEGeneralMgt_GC.LookupWarehouseEmployee(WarehouseEmployee_GT, '') then begin
            if ApplyInformationLocation(WarehouseEmployee_GT."Location Code", ErrorText) then
                UpdatePutBox()
            else
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);
            CurrPage.Update(false);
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
        ErrorText: Text;
    begin
        if DeactivateScan_G then
            exit;
        if ApplyInformationInput(Value, ErrorText) then
            PlaySound(Enum::"BET ADD AudioType"::Success, '')
        else
            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);
        CurrPage.Update(false);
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

    local procedure ClearItemFields()
    begin
        Clear(Item_GT);
        HasInformationItem_G := false;
        Clear(ItemVariant_GT);
        Clear(TempInformationResult);
        Clear(ScannedValue_G);
        BETFNMDEScannedValue := BETFNMDEScannedValue::Error;
    end;
}

