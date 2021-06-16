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
    ModifyAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Location';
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
            }
            field("Phys. Inventory Order No."; Rec."Phys. Inventory Order No.")
            {
                ApplicationArea = All;
                Caption = 'Order No.';
                ToolTip = 'Specifies the current inventory order number.';
            }
            field("Phys. Inventory Recording No."; Rec."Phys. Inventory Recording No.")
            {
                ApplicationArea = All;
                Caption = 'Recording No.';
                ToolTip = 'Specifies the current recording no.';
            }
            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current item number.';
            }
            field(Colour; Rec.Colour)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current colour of the current Item.';
            }
            field("Size Run"; Rec."Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current size run.';
            }
            field(Size; Rec.Size)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current size.';
            }
            field(Quantity; Rec.Quantity)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current quantity.';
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
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Choose manual Location';

                trigger OnAction()
                begin
                    SelectLocation(Rec);
                end;
            }
            action("Select Phys. Inventory Order")
            {
                ApplicationArea = All;
                Caption = 'Select Phys. Inventory Order';
                Image = PhysicalInventory;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Select manuel Phys. Inventory Order';

                trigger OnAction()
                begin
                    SelectPhysInvtOrder(Rec);
                end;
            }
            action("Select Phys. Inventory Recording")
            {
                ApplicationArea = All;
                Caption = 'Select Phys. Inventory Recording';
                Image = PhysicalInventoryLedger;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Select manuel Phys. Inventory Recording';

                trigger OnAction()
                begin
                    SelectPhysInvtRec(Rec);
                end;
            }
            action("Insert Quantity")
            {
                ApplicationArea = All;
                Caption = 'Insert Quantity';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'manuel Insert Quantity';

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
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show the current Scan Result';

                trigger OnAction()
                begin
                    ShowScanResult(Rec);
                end;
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

    local procedure InitializeButton()
    var
        ChooseLocationLbl: Label 'Choose Location';
        WarehouseReceiptLbl: Label 'Whse. Receipt';
    begin
        //Anzeige je Nach Status
        if TempMDEProcess_GTT."Location Code" <> '' then begin
            ScanState_G := ScanState_G::"Phys.Inventory";

            CurrPage.BETADDButton.Create();
            CurrPage.BETADDButton.Text(WarehouseReceiptLbl);
            // Format(NodeID_G::GuidingButtonID)
        end else begin
            ScanState_G := ScanState_G::Location;

            CurrPage.BETADDButton.Create();
            CurrPage.BETADDButton.Text(ChooseLocationLbl);
            // Format(NodeID_G::GuidingButtonID)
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
    var
        ChooseWarehouseReceiptLbl: Label 'Choose Whse. Receipt';
        LocationLbl: Label 'Location';
    begin
        //Anzeige je Nach Status
        if TempMDEProcess_GTT."Location Code" <> '' then begin
            ScanState_G := ScanState_G::"Phys.Inventory";
            CurrPage.BETADDScanField.Create();
            CurrPage.BETADDScanField.Title(ChooseWarehouseReceiptLbl);
            // Format(NodeID_G::PutBoxID), '', 'keypressevent:true,scanactive:false');
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.BETADDScanField.Create();
            CurrPage.BETADDScanField.Title(LocationLbl);
            // Format(NodeID_G::PutBoxID), '', 'keypressevent:true,scanactive:false');
        end;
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
        CancelLbl: Label 'Cancel Active/Cancel Inactive';
    begin
        CurrPage.BETADDToggleSwitch.Create();
        CurrPage.BETADDToggleSwitch.Text(CancelLbl);
        // Format(NodeID_G::ToggleSwitchID)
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
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure LocationScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(InventoryOrderLbl);

            CurrPage.BETADDScanField.Text('');
            CurrPage.BETADDScanField.Title(InventoryOrderLbl);
            ScanState_G := ScanState_G::"Phys.Inventory";
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure PhysInventoryScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.PhysInvOrderCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(newRecordingLbl);

            CurrPage.BETADDScanField.Text('');
            CurrPage.BETADDScanField.Title(RecordingLbl);
            ScanState_G := ScanState_G::Recording;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure RecordingScan(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "BET FN MDE Phys Inventory Mgt";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.PhysInvRecordingCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(Enum::"BET ADD AudioType"::Success);
            CurrPage.BETADDButton.Text(newRecordingLbl);

            CurrPage.BETADDScanField.Text('');
            CurrPage.BETADDScanField.Title(ItemLbl);

            ScanState_G := ScanState_G::Item;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(Enum::"BET ADD AudioType"::Error);
        end;
        CurrPage.BETADDScanField.Text('');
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
        ScanState_G := ScanState_G::Item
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

