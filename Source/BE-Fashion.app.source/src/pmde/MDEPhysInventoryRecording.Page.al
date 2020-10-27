/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407712 "MDE Phys. Inventory Recording"
{
    Caption = 'Physical Inventory';
    DataCaptionExpression = RecordingLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Location';
    SourceTable = "MDE Process";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            usercontrol(Xpansion; "Beterna.NavAddins.Xpansion")
            {

                trigger ControlAddInReady()
                begin
                    InitXpansionMDE();
                end;

                trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
                begin
                    HandleXpansionMDE(nodeID, eventName, value, Rec);
                end;

                trigger CloseRequested()
                begin
                end;
            }
            field("Location Code"; "Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current Location.';
            }
            field("Phys. Inventory Order No."; "Phys. Inventory Order No.")
            {
                ApplicationArea = All;
                Caption = 'Order No.';
                ToolTip = 'Specifies the current inventory order number.';
            }
            field("Phys. Inventory Recording No."; "Phys. Inventory Recording No.")
            {
                ApplicationArea = All;
                Caption = 'Recording No.';
                ToolTip = 'Specifies the current recording no.';
            }
            field("Item No."; "Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current item number.';
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current colour of the current Item.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current size run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current size.';
            }
            field(Quantity; Quantity)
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
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        Init();
        MDEPhysInventoryMgt_LC.InitMDEPhysInvt(Rec, false);
        Insert();
    end;

    var
        MDEProcess_GTT: Record "MDE Process" temporary;
        ScanState_G: Option Bin,Item,Location,"Phys.Inventory",Recording;
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox,NumPad;
        NodeID_G: Option GuidingButtonID,ToggleSwitchID,PutBoxID;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        RecordingLbl: Label 'Recording';
        Cancel_G: Boolean;
        DeactivateScan_G: Boolean;
        NodeWasNotImplementedErr: Label 'Node id %1 not implemented.';
        InventoryOrderLbl: Label 'Phys. Inventory Order';
        newRecordingLbl: Label 'New Recording';
        ItemLbl: Label 'Item';

    local procedure InitXpansionMDE()
    var
        CancelLbl: Label 'Cancel Active/Cancel Inactive';
        LocationLbl: Label 'Location';
        ChooseLocationLbl: Label 'Choose Location';
        WarehouseReceiptLbl: Label 'Whse. Receipt';
        ChooseWarehouseReceiptLbl: Label 'Choose Whse. Receipt';
    begin
        //Anzeige je Nach Status
        if MDEProcess_GTT."Location Code" <> '' then begin
            ScanState_G := ScanState_G::"Phys.Inventory";
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + WarehouseReceiptLbl + ',colour:normal');
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'keypressevent:true,title:' + ChooseWarehouseReceiptLbl + ',scanactive:false');
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + ChooseLocationLbl + ',colour:normal');
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'keypressevent:true,title:' + LocationLbl + ',scanactive:false');
        end;

        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::ToggleSwitch), Format(NodeID_G::ToggleSwitchID), '', 'value:' + CancelLbl + ',active:false');
        Cancel_G := false;
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text; var MDEProcess_PT: Record "MDE Process")
    begin
        if EventName_P = 'init' then
            exit;

        case NodeID_P of
            Format(NodeID_G::GuidingButtonID):
                NodeID_G := NodeID_G::GuidingButtonID;
            Format(NodeID_G::ToggleSwitchID):
                NodeID_G := NodeID_G::ToggleSwitchID;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
            else
                PlaySound(XpansionAudio_G::Error);
                Error(NodeWasNotImplementedErr);
        end;

        case NodeID_G of
            NodeID_G::ToggleSwitchID:
                begin
                    case ScanState_G of
                        ScanState_G::Item:
                            SwitchToggle(Value_P);
                    end;
                end;

            NodeID_G::PutBoxID:
                begin
                    case ScanState_G of
                        ScanState_G::Location:
                            LocationScan(MDEProcess_PT, Value_P);
                        ScanState_G::"Phys.Inventory":
                            PhysInventoryScan(MDEProcess_PT, Value_P);
                        ScanState_G::Recording:
                            RecordingScan(MDEProcess_PT, Value_P);
                        ScanState_G::Item:
                            ItemScan(MDEProcess_PT, Value_P);
                    end;
                end;

            NodeID_G::GuidingButtonID:
                begin
                    case ScanState_G of
                        ScanState_G::Location:
                            begin
                                SelectLocation(MDEProcess_PT);
                                LocationScan(MDEProcess_PT, MDEProcess_PT."Location Code");
                            end;
                        ScanState_G::"Phys.Inventory":
                            begin
                                SelectPhysInvtOrder(MDEProcess_PT);
                                PhysInventoryScan(MDEProcess_PT, MDEProcess_PT."Phys. Inventory Order No.");
                            end;
                        ScanState_G::Recording:
                            CreateNewPhysInvtRecording(MDEProcess_PT); //neu Erfassung bleibt stehen, Scanbar wäre eine bestehende erfassung
                        ScanState_G::Item:
                            CreateNewPhysInvtRecording(MDEProcess_PT);
                    end;
                end;
        end;
    end;

    local procedure PlaySound(XpansionAudio_P: Option " ",Hint,Success,Error,ErrorScan)
    var
        GeneralMDE_LC: Codeunit C_5778_WhseCreatePick_EH;
    begin
        case XpansionAudio_P of
            XpansionAudio_P::Error:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::Error));
            XpansionAudio_P::ErrorScan:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::ErrorScan));
            XpansionAudio_P::Hint:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::Hint));
            XpansionAudio_P::Success:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_G::Success));
            XpansionAudio_P::" ":
                ;
        end;
        Sleep(50);
    end;

    local procedure ItemScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
    begin
        MDEProcess_PT.TestField("Phys. Inventory Order No.");
        MDEProcess_PT.TestField("Phys. Inventory Recording No.");
        if MDEPhysInventoryMgt_LC.ScannedItemCodeIsValid(MDEProcess_PT, MDEProcess_GTT, Value_P, ErrorMessage_L, Cancel_G) then begin
            PlaySound(XpansionAudio_G::Success);
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
    end;

    local procedure LocationScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::GuidingButtonID), 'init', 'value:' + InventoryOrderLbl);

            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + InventoryOrderLbl);
            ScanState_G := ScanState_G::"Phys.Inventory";
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
    end;

    local procedure PhysInventoryScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.PhysInvOrderCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::GuidingButtonID), 'init', 'value:' + newRecordingLbl);

            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + RecordingLbl);
            ScanState_G := ScanState_G::Recording;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
    end;

    local procedure RecordingScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.PhysInvRecordingCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::GuidingButtonID), 'init', 'value:' + newRecordingLbl);

            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + ItemLbl);
            ScanState_G := ScanState_G::Item;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
    end;

    local procedure ShowScanResult(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.ShowPhysInvtRecLines(MDEProcess_PT);
    end;

    local procedure SwitchToggle(Value_P: Text)
    begin
        if Value_P = 'True' then
            Cancel_G := true;
        if Value_P = 'False' then
            Cancel_G := false;
    end;

    local procedure CreateNewPhysInvtRecording(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.CreateNewPhysInvtRecording(MDEProcess_PT);
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::ToggleSwitchID), 'init', 'active:false');
        Cancel_G := false;
        ScanState_G := ScanState_G::Item
    end;

    local procedure SelectLocation(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SelectLocation(MDEProcess_PT, false);
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, MDEProcess_GTT);
    end;

    local procedure SelectPhysInvtOrder(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SelectPhysInvtOrder(MDEProcess_PT);
    end;

    local procedure SelectPhysInvtRec(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SelectPhysInvtRecording(MDEProcess_PT);
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
        DeactivateScan_G := true;
        MDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(MDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;
}

