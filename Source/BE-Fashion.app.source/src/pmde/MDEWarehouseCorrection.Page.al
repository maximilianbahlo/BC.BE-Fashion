/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407716 "MDE Warehouse Correction"
{
    Caption = 'Warehouse Correction';
    DataCaptionExpression = NegativeAdjusmentLbl;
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
                    InitXpansionMDE(Rec);
                end;

                trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
                begin
                    HandleXpansionMDE(nodeID, eventName, value, Rec);
                end;

                trigger CloseRequested()
                begin
                end;
            }
            field("Reason Code"; "Reason Code")
            {
                Tooltip = 'Specifies the value of the Reason Code field.';
                ApplicationArea = All;
            }
            field("Location Code"; "Location Code")
            {
                Tooltip = 'Specifies the value of the Location Code field.';
                ApplicationArea = All;
            }
            field("Zone Code"; "Zone Code")
            {
                Tooltip = 'Specifies the value of the Zone Code field.';
                ApplicationArea = All;
            }
            field("Bin Code"; "Bin Code")
            {
                Tooltip = 'Specifies the value of the Bin Code field.';
                ApplicationArea = All;
            }
            field("Item No."; "Item No.")
            {
                Tooltip = 'Specifies the value of the Item No. field.';
                ApplicationArea = All;
            }
            field(Colour; Colour)
            {
                Tooltip = 'Specifies the value of the Colour field.';
                ApplicationArea = All;
            }
            field("Size Run"; "Size Run")
            {
                Tooltip = 'Specifies the value of the Size Run field.';
                ApplicationArea = All;
            }
            field(Size; Size)
            {
                Tooltip = 'Specifies the value of the Size field.';
                ApplicationArea = All;
            }
            field(Quantity; Quantity)
            {
                Tooltip = 'Specifies the value of the Quantity field.';
                ApplicationArea = All;

                trigger OnAssistEdit()
                begin
                    SetQuantity(MDEProcess_GTT);
                end;
            }
            field("Total Quantity"; "Total Quantity")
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
                Promoted = true;
                PromotedCategory = Process;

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
                Promoted = true;
                PromotedCategory = Process;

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
                Promoted = true;
                PromotedCategory = Process;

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
                Promoted = true;
                PromotedCategory = Process;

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
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "MDE Bin Content P. I.";
                RunPageLink = "Location Code" = FIELD("Location Code"),
                              "Bin Code" = FIELD("Bin Code");
            }
        }
    }

    trigger OnOpenPage()
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
    begin
        Init();
        MDEWarehouseCorrectionMgt_LC.InitMDEWarehouseCorrection(Rec);
        Insert();

        MDEProcess_GTT.Reset();
        MDEProcess_GTT.DeleteAll();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckBeforeClose;
    end;

    var
        MDEProcess_GTT: Record "MDE Process" temporary;
        ScanState_G: Option Bin,Item,Location;
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox,NumPad;
        NodeID_G: Option GuidingButtonID,ToggleSwitchID,PutBoxID,ToggleSwitchID2;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NegativeAdjusmentLbl: Label 'Neg. Adjustment';
        Cancel_G: Boolean;
        NegAdjustment_G: Boolean;
        ConfirmBeforeCloseQst: Label 'The negative Adjustment was not registered.\Do you really want to close, because the Scan results will be  lost.';
        CanceldbyUserErr: Label 'Canceld by User.';
        DeactivateScan_G: Boolean;
        PostLbl: Label 'Post';
        BinLbl: Label 'Bin';
        CancelScanLbl: Label 'Cancel Active/Cancel Inactive';
        ItemLbl: Label 'Item';
        LocationLbl: Label 'Location';
        NodeNotImplementedErr: Label 'Node id %1 not implemented.';
        ScannedNoItemErr: Label 'No items scanned.';
        ScannedNoBinErr: Label 'A bin must be selected first.';
        WasPostedMsg: Label 'Warehouse Correction posted.';

    local procedure InitXpansionMDE(var MDEProcess_PT: Record "MDE Process")
    var
        Location_LT: Record Location;
        Text_L: Text;
        TextPushButton_L: Text;
    begin
        if MDEProcess_PT."Location Code" = '' then begin
            Text_L := LocationLbl;
            TextPushButton_L := LocationLbl;
            ScanState_G := ScanState_G::Location;
        end else begin
            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(MDEProcess_PT."Location Code") and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;
        end;
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + TextPushButton_L + ',colour:normal');
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'keypressevent:true,title:' + Text_L + ',scanactive:false');
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::ToggleSwitch), Format(NodeID_G::ToggleSwitchID), '', 'value:' + CancelScanLbl + ',active:false');
        //CurrPage.Xpansion.AddElement(FORMAT(XpansionElements_G::ToggleSwitch),FORMAT(NodeID_G::ToggleSwitchID2),'','value:' + Text004_L + ',active:false');
        NegAdjustment_G := true;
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
            Format(NodeID_G::ToggleSwitchID2):
                NodeID_G := NodeID_G::ToggleSwitchID2;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
            else
                PlaySound(XpansionAudio_G::Error);
                Error(NodeNotImplementedErr);
        end;

        case NodeID_G of
            NodeID_G::ToggleSwitchID:
                begin
                    case ScanState_G of
                        ScanState_G::Bin:
                            Error(ScannedNoBinErr);
                        ScanState_G::Item:
                            SwitchToggle(Value_P);
                    end;
                end;

            NodeID_G::ToggleSwitchID2:
                SwitchToggle2(Value_P);

            NodeID_G::PutBoxID:
                begin
                    case ScanState_G of
                        ScanState_G::Location:
                            LocationScan(MDEProcess_PT, Value_P);
                        ScanState_G::Bin:
                            BinScan(MDEProcess_PT, Value_P);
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

                        ScanState_G::Bin:
                            Error(ScannedNoItemErr);
                        ScanState_G::Item:
                            PostCorrection(MDEProcess_PT);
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

    local procedure BinScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.BinCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + ItemLbl);
            ScanState_G := ScanState_G::Item;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
    end;

    local procedure ItemScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.ScannedItemCodeIsValid(MDEProcess_PT, MDEProcess_GTT, Value_P, ErrorMessage_L, Cancel_G) then begin
            PlaySound(XpansionAudio_G::Success);
            UpdateTotals(MDEProcess_PT);
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
    end;

    local procedure LocationScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        Location_LT: Record Location;
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
        ErrorMessage_L: Text;
        Text_L: Text;
        TextPushButton_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);

            Text_L := ItemLbl;
            TextPushButton_L := PostLbl;
            ScanState_G := ScanState_G::Item;
            if Location_LT.Get(MDEProcess_PT."Location Code") and Location_LT."Bin Mandatory" then begin
                Text_L := BinLbl;
                ScanState_G := ScanState_G::Bin;
            end;

            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::GuidingButtonID), 'init', 'value:' + PostLbl);

            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + BinLbl);
            ScanState_G := ScanState_G::Bin;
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
        MDEPhysInventoryMgt_LC.ShowScanBuffer(MDEProcess_GTT);
    end;

    local procedure SwitchToggle(Value_P: Text)
    begin
        if Value_P = 'True' then
            Cancel_G := true;
        if Value_P = 'False' then
            Cancel_G := false;
    end;

    local procedure SwitchToggle2(Value_P: Text)
    begin
        if Value_P = 'True' then
            NegAdjustment_G := true;
        if Value_P = 'False' then
            NegAdjustment_G := false;
    end;

    local procedure UpdateTotals(var MDEProcess_PT: Record "MDE Process")
    begin
        MDEProcess_GTT.Reset();
        MDEProcess_GTT.CalcSums(Quantity);
        MDEProcess_PT."Total Quantity" := MDEProcess_GTT.Quantity;
        MDEProcess_PT.Modify();
    end;

    local procedure PostCorrection(var MDEProcess_PT: Record "MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEWarehouseCorrectionMgt_LC.CreateAndPostWhseCorrection(MDEProcess_PT, MDEProcess_GTT, ErrorMessage_L, NegAdjustment_G) then begin
            Message(WasPostedMsg);
            SetScanStateFromLocation(MDEProcess_PT);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::ToggleSwitchID), 'init', 'active:false');
            Cancel_G := false;
        end else
            if ErrorMessage_L <> '' then
                Message(ErrorMessage_L);
    end;

    local procedure SelectLocation(var MDEProcess_PT: Record "MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
    begin
        if MDEWarehouseCorrectionMgt_LC.SelectLocation(MDEProcess_PT) then begin
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            SetScanStateFromLocation(MDEProcess_PT);
        end;
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, MDEProcess_GTT);
        UpdateTotals(MDEProcess_PT);
    end;

    local procedure SetScanStateFromLocation(var MDEProcess_PT: Record "MDE Process")
    var
        Location_LT: Record Location;
    begin
        Location_LT.Get(MDEProcess_PT."Location Code");
        if Location_LT."Bin Mandatory" then begin
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + BinLbl);
            ScanState_G := ScanState_G::Bin;
        end else begin
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + ItemLbl);
            ScanState_G := ScanState_G::Item;
        end;
    end;

    local procedure SelectReasonCode(var MDEProcess_PT: Record "MDE Process")
    var
        MDEWarehouseCorrectionMgt_LC: Codeunit "MDE Warehouse Correction Mgt.";
    begin
        MDEWarehouseCorrectionMgt_LC.SelectReasonCode(MDEProcess_PT);
    end;

    local procedure CheckBeforeClose()
    begin
        if MDEProcess_GTT.Count > 0 then
            if not Confirm(ConfirmBeforeCloseQst) then
                Error(CanceldbyUserErr);
    end;
}

