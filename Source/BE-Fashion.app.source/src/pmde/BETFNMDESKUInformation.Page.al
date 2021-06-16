/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407720 "BET FN MDE SKU Information"
{
    Caption = 'MDE SKU Information';
    Editable = false;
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
            field(ScannedValue_G; ScannedValue_G)
            {
                ApplicationArea = All;
                Caption = 'EAN';
                Importance = Promoted;
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Specifies the current scan value.';
            }
            field(ItemNo; ItemVariant_GT."Item No.")
            {
                ApplicationArea = All;
                Caption = 'Item No.';
                ToolTip = 'Specifies the Item No.';
            }
            field("Item_GT.Description"; Item_GT.Description)
            {
                ApplicationArea = All;
                Caption = 'Description';
                ToolTip = 'Specifies the Item Description.';
            }
            field("ItemVariant_GT.Colour"; ItemVariant_GT."BET FN Colour")
            {
                ApplicationArea = All;
                Caption = 'Colour';
                ToolTip = 'Specifies the Item Colour Code.';
            }
            field(SizeRun; ItemVariant_GT."BET FN Size Run")
            {
                ApplicationArea = All;
                Caption = 'Größengang';
                ToolTip = 'Specifies the size run from the Item.';
            }
            field("ItemVariant_GT.Size"; ItemVariant_GT."BET FN Size")
            {
                ApplicationArea = All;
                Caption = 'Size';
                ToolTip = 'Specifies the Size from Item.';
            }
            field(LocationCode_G; LocationCode_G)
            {
                ApplicationArea = All;
                Caption = 'Location Code';
                ToolTip = 'Specifies the Location for Inventory and Bin Content.';
            }
            field("Item_GT.Inventory"; Item_GT.Inventory)
            {
                ApplicationArea = All;
                Caption = 'Inventory';
                ToolTip = 'Specifies the inventory of SKU';
            }
        }
    }

    actions
    {
        area(navigation)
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
                begin
                    Clear(MDEGeneralMgt_GC);
                    if not MDEGeneralMgt_GC.SKUInformationShowBinsFromItemVariant(ItemVariant_GT."Item No.", ItemVariant_GT.Code) then begin
                        MDEGeneralMgt_GC.ShowErrorText(GetLastErrorText);
                    end;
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
                    Item_LT: Record Item;
                    MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                begin
                    MDEPicturePreview_LP.SetItem(Item_GT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
        }
    }

    var
        ItemVariant_GT: Record "Item Variant";
        Item_GT: Record Item;
        EAN_GT: Record "BET FN EAN";
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        ScannedValueIs_G: Option Error,"Whse.Document",Bin,EAN,Location,Quantity,Package;
        ErrorOption_G: Option "Ungültiger Wert","Fehler in CU",Lagerort;
        DeactivateScan_G: Boolean;
        ScannedValue_G: Code[20];
        LocationCode_G: Code[10];
        NoValidValueScannedErr: Label 'Invalid value scanned.';
        LocationMustBeChoosedErr: Label 'Select Location.';
        NoValidValueWasScannedErr: Label 'The value %1 is no valid %2.', Comment = '%1 %2';

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Create();
        CurrPage.BETADDButton.Text('Scanne/Erfasse Lagerort');
        CurrPage.BETADDButton.Width('100%');
        //   Format(NodeID_G::GuidingButtonID),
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
        CurrPage.BETADDScanField.Create();
        CurrPage.BETADDScanField.Title(MDEInformationMgt_GC.GetMDEScanTitle());
        //   Format(NodeID_G::PutBoxID),
        //   icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true' 
    end;

    local procedure ValidateScanField(Value: Text)
    var
        HasError_L: Boolean;
    begin
        if (not DeactivateScan_G)/* and (EventName_P in ['change', 'keypress'])*/ then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if not HasError_L then
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value);

                if not (ScannedValueIs_G in [ScannedValueIs_G::EAN, ScannedValueIs_G::Location]) then begin
                    HasError_L := true;
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                end;

                if not HasError_L then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::Location:
                            ScanLocation(Value, HasError_L);
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value, HasError_L);
                    end;
                end;
                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(NoValidValueWasScannedErr, Value, MDEInformationMgt_GC.GetEANCaption()));
                end;
            end else begin
                PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(NoValidValueWasScannedErr, Value, MDEInformationMgt_GC.GetEANCaption()));
            end;
            EAN_GT.CalcFields(Inventory);
        end;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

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

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::PutBoxID),
            //   'keypressevent',
            //   'false')
        end else begin
            DeactivateScan_G := Activate_P;
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::PutBoxID),
            //   'keypressevent',
            //   'true');
        end;
    end;

    local procedure UpdatePutBox()
    begin
        CurrPage.BETADDScanField.Text('Scanne/Erfasse Barcode');
    end;

    #region Scan

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    var
        Location_LT: Record Location;
    begin
        if not Location_LT.Get(Value_P) then begin
            ErrorOption_G := ErrorOption_G::Lagerort;
            HasError_P := true;
        end else begin
            LocationCode_G := Value_P;
            ClearItemFields();
            UpdatePutBox();
        end;
    end;

    local procedure ScanEAN(Value_P: Text; var HasError_P: Boolean)
    begin
        if not HasError_P then begin
            if not MDEGeneralMgt_GC.GetItemVariantFromItemReferenceBarcode(Value_P, ItemVariant_GT) then begin
                HasError_P := true;
                Clear(Item_GT);
                Clear(ScannedValue_G);
            end else begin
                Item_GT.Get(ItemVariant_GT."Item No.");
                Item_GT.SetFilter("Location Filter", LocationCode_G);
                Item_GT.SetFilter("Variant Filter", ItemVariant_GT.Code);
                Item_GT.CalcFields(Inventory);
                ScannedValue_G := Value_P;
            end;
        end;
    end;

    local procedure ClearItemFields()
    begin
        Clear(Item_GT);
        Clear(ItemVariant_GT);
        Clear(EAN_GT);
    end;

    #endregion
}

