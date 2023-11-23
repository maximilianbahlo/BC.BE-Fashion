/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407703 "BET FN MDE Phys Inventory Bin"
{
    Caption = 'Physical Inventory';
    DataCaptionExpression = BinLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Document;
    SourceTable = "BET FN MDE Process";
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
            field("Location Code"; Rec."Location Code")
            {
                ToolTip = 'Specifies the Location in the Process.';
                Editable = false;
            }
            field("Zone Code"; Rec."Zone Code")
            {
                ToolTip = 'Specifies the Zone in the Location.';
                Editable = false;
            }
            field("Bin Code"; Rec."Bin Code")
            {
                ToolTip = 'Specifies the Bin in the Location.';
                Editable = false;
            }
            field("Item No."; Rec."Item No.")
            {
                ToolTip = 'Specifies the Item Number.';
                Editable = false;
            }
            field(Colour; Rec.Colour)
            {
                ToolTip = 'Specifies the Colour of the Item.';
                Editable = false;
            }
            field("Size Run"; Rec."Size Run")
            {
                ToolTip = 'Specifies the Size Run of the Item.';
                Editable = false;
            }
            field(Size; Rec.Size)
            {
                ToolTip = 'Specifies the Size from the Item.';
                Editable = false;
            }
            field(Quantity; Rec.Quantity)
            {
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = true;
                ToolTip = 'Specifies the quantity for recording. Start with Quantity =1.';

                trigger OnValidate()
                var
                    ValidateQtyErr: Label 'Quantity input is only possible via Numpad.';
                begin
                    Error(ValidateQtyErr);
                end;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    SetQuantity(Rec);
                end;
            }
            field("Total Quantity Expected"; Rec."Total Quantity Expected")
            {
                ToolTip = 'Specifies the expected Quantity of the SKU.';
                Editable = false;
            }
            field("Total Quantity"; Rec."Total Quantity")
            {
                ToolTip = 'Specifies the total scanned quantity.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#21336 Pending removal - field will be removed in future updates';
                ObsoleteTag = '21.3';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Select Location")
            {
                Caption = 'Select Location';
                Image = Warehouse;
                ToolTip = 'Show all assigned Location of warehouse employee.';

                trigger OnAction()
                var
                    xBETFNMDEProcess: Record "BET FN MDE Process";
                begin
                    xBETFNMDEProcess := Rec;
                    SelectLocation(Rec);
                    if (Rec."Location Code" <> '') and (Rec."Location Code" <> xBETFNMDEProcess."Location Code") then
                        LocationScan(Rec, Rec."Location Code");
                end;
            }
            action("Insert Quantity")
            {
                Caption = 'Insert Quantity';
                Image = Calculate;
                ToolTip = 'Change Quantity manually';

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
                Image = BarCode;
                ToolTip = 'Show the current scan results.';

                trigger OnAction()
                begin
                    ShowScanResult(Rec);
                end;
            }
            action("Bin Content")
            {
                Caption = 'Bin Content';
                Image = BinContent;
                RunObject = page "BET FN MDE Bin Content PI";
                RunPageLink = "Location Code" = field("Location Code"),
                              "Bin Code" = field("Bin Code");
                ToolTip = 'Show the current Bin Content.';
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
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        Rec.Init();
        MDEPhysInventoryMgt_LC.InitMDEPhysInvt(Rec, true);
        Rec.Insert();

        TempMDEProcess_GTT.Reset();
        TempMDEProcess_GTT.DeleteAll();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckBeforeClose();
    end;

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        Cancel_G: Boolean;
        BinLbl: Label 'Bin';
        CanceldbyUserErr: Label 'Canceld by User.';
        ConfirmBeforeCloseQst: Label 'The Invetory was not registered. Do you really want to close, because the Scan results will be lost.';
        ScanState_G: Option Bin,Item,Location;

    local procedure InitializeButton()
    var
        ChooseLocationLbl: Label 'Choose Location';
        RegisterLbl: Label 'Register';
    begin
        //Anzeige je Nach Status
        if Rec."Location Code" <> '' then begin
            ScanState_G := ScanState_G::Bin;
            CurrPage.BETADDButton.Text(RegisterLbl);
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.BETADDButton.Text(ChooseLocationLbl);
        end;
        Cancel_G := false;
    end;

    local procedure ValidateButton()
    var
        NoItemsScannedErr: Label 'No items scanned.';
    begin
        case ScanState_G of
            ScanState_G::Location:
                begin
                    SelectLocation(Rec);
                    LocationScan(Rec, Rec."Location Code");
                end;
            ScanState_G::Bin:
                Error(NoItemsScannedErr);
            ScanState_G::Item:
                RegisterItems(Rec);
        end;
    end;

    local procedure InitializeScanField()
    var
        LocationLbl: Label 'Location';
    begin
        //Anzeige je Nach Status
        if Rec."Location Code" <> '' then begin
            ScanState_G := ScanState_G::Bin;
            CurrPage.BETFNScanField.Caption(BinLbl);
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.BETFNScanField.Caption(LocationLbl);
        end;
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
        Cancel_G := false;
    end;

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

    local procedure InitializeToggleSwitch()
    var
        CancelActiveInactiveLbl: Label 'Cancel';
    begin
        CurrPage.BETADDToggleSwitch.Caption(CancelActiveInactiveLbl);
        CurrPage.BETADDToggleSwitch.Create();
        Cancel_G := false;
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        case ScanState_G of
            ScanState_G::Location:
                SwitchToggle(Value);
            ScanState_G::Bin:
                SwitchToggle(Value);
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
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ItemLbl: Label 'Item';
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.BinCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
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
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.ScannedItemCodeIsValid(MDEProcess_PT, TempMDEProcess_GTT, Value_P, ErrorMessage_L, Cancel_G) then begin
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
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        RegisterLbl: Label 'Register';
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(RegisterLbl);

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

    local procedure RegisterItems(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        PhysInvtRegisteredMsg: Label 'Physical Inventory is registered.';
    begin
        if MDEPhysInventoryMgt_LC.RegisterWhsePhysInvt(MDEProcess_PT, TempMDEProcess_GTT) then begin
            Message(PhysInvtRegisteredMsg);
            ScanState_G := ScanState_G::Bin;
            CurrPage.BETFNScanField.Caption(BinLbl);
            CurrPage.BETADDToggleSwitch.State(false);
            Cancel_G := false;
        end;
    end;

    local procedure SelectLocation(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SelectLocation(MDEProcess_PT, true);
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, TempMDEProcess_GTT);
        UpdateTotals(MDEProcess_PT);
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        UpdateTotals(TempMDEProcess_GTT);
    end;

    local procedure CheckBeforeClose()
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if TempMDEProcess_GTT.Count() > 0 then
            if not ConfirmManagement.GetResponse(ConfirmBeforeCloseQst, false) then
                Error(CanceldbyUserErr);
    end;
}

