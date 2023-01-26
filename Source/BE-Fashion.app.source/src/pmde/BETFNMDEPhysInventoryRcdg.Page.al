/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407712 "BET FN MDE Phys Inventory Rcdg"
{
    Caption = 'Physical Inventory';
    DataCaptionExpression = RecordingLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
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
            field("Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current Location.';
                Editable = false;
            }
            field("Phys. Inventory Order No."; Rec."Phys. Inventory Order No.")
            {
                ApplicationArea = All;
                Caption = 'Order No.';
                ToolTip = 'Specifies the current inventory order number.';
                Editable = false;
            }
            field("Phys. Inventory Recording No."; Rec."Phys. Inventory Recording No.")
            {
                ApplicationArea = All;
                Caption = 'Recording No.';
                ToolTip = 'Specifies the current recording no.';
                Editable = false;
            }
            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current item number.';
                Editable = false;
            }
            field(Colour; Rec.Colour)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current colour of the current Item.';
                Editable = false;
            }
            field("Size Run"; Rec."Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current size run.';
                Editable = false;
            }
            field(Size; Rec.Size)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current size.';
                Editable = false;
            }
            field(Quantity; Rec.Quantity)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current quantity.';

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
                Image = Warehouse;
                ToolTip = 'Select manual Location';

                trigger OnAction()
                begin
                    SelectLocation(Rec);
                    if (Rec."Location Code" <> '') and (Rec."Location Code" <> xRec."Location Code") then
                        LocationScan(Rec, Rec."Location Code");
                end;
            }
            action("Select Phys. Inventory Order")
            {
                ApplicationArea = All;
                Caption = 'Select Phys. Inventory Order';
                Image = PhysicalInventory;
                ToolTip = 'Select manual Phys. Inventory Order';

                trigger OnAction()
                begin
                    SelectPhysInvtOrder(Rec);
                    if (Rec."Phys. Inventory Order No." <> '') and (Rec."Phys. Inventory Order No." <> xRec."Phys. Inventory Order No.") then
                        PhysInventoryScan(Rec, Rec."Phys. Inventory Order No.");
                end;
            }
            action("Select Phys. Inventory Recording")
            {
                ApplicationArea = All;
                Caption = 'Select Phys. Inventory Recording';
                Image = PhysicalInventoryLedger;
                ToolTip = 'Select manual Phys. Inventory Recording';

                trigger OnAction()
                begin
                    SelectPhysInvtRec(Rec);
                    if (Rec."Phys. Inventory Recording No." <> 0) and (Rec."Phys. Inventory Recording No." <> xRec."Phys. Inventory Recording No.") then
                        RecordingScan(Rec, format(Rec."Phys. Inventory Recording No."));
                end;
            }
            action("Insert Quantity")
            {
                ApplicationArea = All;
                Caption = 'Insert Quantity';
                Image = Calculate;
                ToolTip = 'Select manual Insert Quantity';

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
                Image = BarCode;
                ToolTip = 'Show the current Scan Result';

                trigger OnAction()
                begin
                    ShowScanResult(Rec);
                end;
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
                actionref("Select Phys. Inventory Order_Promoted"; "Select Phys. Inventory Order")
                {
                }
                actionref("Select Phys. Inventory Recording_Promoted"; "Select Phys. Inventory Recording")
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
            }
        }
    }

    trigger OnOpenPage()
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        Rec.Init();
        MDEPhysInventoryMgt_LC.InitMDEPhysInvt(Rec, false);
        Rec.Insert();
    end;

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        ScanState_G: Option Bin,Item,Location,"Phys.Inventory",Recording;
        Cancel_G: Boolean;
        DeactivateScan_G: Boolean;
        RecordingLbl: Label 'Recording';
        NodeWasNotImplementedErr: Label 'Node id %1 not implemented.', Comment = '%1';
        InventoryOrderLbl: Label 'Phys. Inventory Order';
        newRecordingLbl: Label 'New Recording';
        ItemLbl: Label 'Item';
        ChooseLocationLbl: Label 'Choose Location';

    local procedure InitializeButton()
    begin
        //Anzeige je Nach Status
        if Rec."Location Code" <> '' then begin
            ScanState_G := ScanState_G::"Phys.Inventory";
            CurrPage.BETADDButton.Text(InventoryOrderLbl);
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.BETADDButton.Text(ChooseLocationLbl);
        end;
        Cancel_G := false;
    end;

    local procedure ValidateButton()
    begin
        case ScanState_G of
            ScanState_G::Location:
                begin
                    SelectLocation(Rec);
                    LocationScan(Rec, Rec."Location Code");
                end;
            ScanState_G::"Phys.Inventory":
                begin
                    SelectPhysInvtOrder(Rec);
                    PhysInventoryScan(Rec, Rec."Phys. Inventory Order No.");
                end;
            ScanState_G::Recording:
                CreateNewPhysInvtRecording(Rec); //neu Erfassung bleibt stehen, Scanbar wäre eine bestehende erfassung
            ScanState_G::Item:
                CreateNewPhysInvtRecording(Rec);
        end;
    end;

    local procedure InitializeScanField()
    begin
        //Anzeige je Nach Status
        if Rec."Location Code" <> '' then begin
            ScanState_G := ScanState_G::"Phys.Inventory";
            CurrPage.BETFNScanField.Caption(InventoryOrderLbl);
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.BETFNScanField.Caption(ChooseLocationLbl);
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
            ScanState_G::"Phys.Inventory":
                PhysInventoryScan(Rec, Value);
            ScanState_G::Recording:
                RecordingScan(Rec, Value);
            ScanState_G::Item:
                ItemScan(Rec, Value);
        end;
    end;

    local procedure InitializeToggleSwitch()
    var
        CancelLbl: Label 'Cancel';
    begin
        CurrPage.BETADDToggleSwitch.Caption(CancelLbl);
        CurrPage.BETADDToggleSwitch.Create();
        Cancel_G := false;
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        case ScanState_G of
            ScanState_G::Item:
                SwitchToggle(Value);
        end;
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType")
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50);
    end;

    local procedure ItemScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        MDEProcess_PT.TestField("Phys. Inventory Order No.");
        MDEProcess_PT.TestField("Phys. Inventory Recording No.");
        if MDEPhysInventoryMgt_LC.ScannedItemCodeIsValid(MDEProcess_PT, TempMDEProcess_GTT, Value_P, ErrorMessage_L, Cancel_G) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure LocationScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(InventoryOrderLbl);

            CurrPage.BETFNScanField.Value('');
            CurrPage.BETFNScanField.Caption(InventoryOrderLbl);
            ScanState_G := ScanState_G::"Phys.Inventory";
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PhysInventoryScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.PhysInvOrderCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(newRecordingLbl);

            CurrPage.BETFNScanField.Value('');
            CurrPage.BETFNScanField.Caption(RecordingLbl);
            ScanState_G := ScanState_G::Recording;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure RecordingScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
        Value2: Integer;
    begin
        if not Evaluate(Value2, Value_P) then
            Value2 := 0;

        if MDEPhysInventoryMgt_LC.PhysInvRecordingCodeIsValid(MDEProcess_PT, Value2, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(newRecordingLbl);

            CurrPage.BETFNScanField.Value('');
            CurrPage.BETFNScanField.Caption(ItemLbl);

            ScanState_G := ScanState_G::Item;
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
        MDEPhysInventoryMgt_LC.ShowPhysInvtRecLines(MDEProcess_PT);
    end;

    local procedure SwitchToggle(Value_P: Boolean)
    begin
        if Value_P then
            Cancel_G := true
        else
            Cancel_G := false;
    end;

    local procedure CreateNewPhysInvtRecording(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.CreateNewPhysInvtRecording(MDEProcess_PT);
        CurrPage.BETADDToggleSwitch.State(false);
        Cancel_G := false;
        ScanState_G := ScanState_G::Item;
        CurrPage.BETFNScanField.Caption(ItemLbl);
    end;

    local procedure SelectLocation(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SelectLocation(MDEProcess_PT, false);
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, TempMDEProcess_GTT);
    end;

    local procedure SelectPhysInvtOrder(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SelectPhysInvtOrder(MDEProcess_PT);
    end;

    local procedure SelectPhysInvtRec(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
    begin
        MDEPhysInventoryMgt_LC.SelectPhysInvtRecording(MDEProcess_PT);
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan_G := true;
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;
}

