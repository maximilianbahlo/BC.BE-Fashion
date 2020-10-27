/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407703 "MDE Phys. Inventory Bin"
{
    Caption = 'Physical Inventory';
    DataCaptionExpression = Text001_G;
    Editable = false;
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
                ToolTip = 'Specifies the Location in the Process.';
            }
            field("Zone Code"; "Zone Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Zone in the Location.';
            }
            field("Bin Code"; "Bin Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bin in the Location.';
            }
            field("Item No."; "Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Number.';
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour of the Item.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run of the Item.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size from the Item.';
            }
            field(Quantity; Quantity)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                ToolTip = 'Specifies the quantity for recording. Start with Quantity =1.';

                trigger OnAssistEdit()
                begin
                    SetScanFactor;
                end;

                trigger OnDrillDown()
                begin
                    SetScanFactor;
                end;
            }
            field("Total Quantity Expected"; "Total Quantity Expected")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the expected Quantity of the SKU.';
            }
            field("Total Quantity"; "Total Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the total scanned quantity.';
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
                ToolTip = 'Show all assigned Location of warehouse employee.';

                trigger OnAction()
                begin
                    SelectLocation(Rec);
                end;
            }
            action("Insert Quantity")
            {
                ApplicationArea = All;
                Caption = 'Insert Quantity';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Change Quantity manually';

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
                ToolTip = 'Show the current scan results.';

                trigger OnAction()
                begin
                    ShowScanResult(Rec);
                end;
            }
            action("Bin Content")
            {
                ApplicationArea = All;
                Caption = 'Bin Content';
                Image = BinContent;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "MDE Bin Content P. I.";
                RunPageLink = "Location Code" = FIELD("Location Code"),
                              "Bin Code" = FIELD("Bin Code");
                ToolTip = 'Show the current Bin Content.';
            }
        }
    }

    trigger OnOpenPage()
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        Init();
        MDEPhysInventoryMgt_LC.InitMDEPhysInvt(Rec, true);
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
        NodeID_G: Option GuidingButtonID,ToggleSwitchID,PutBoxID;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        Text001_G: Label 'Bin';
        Cancel_G: Boolean;
        DeactivateScan_G: Boolean;
        ConfirmBeforeCloseQst: Label 'The Invetory was not registered.\Do you really want to close, because the Scan results will be  lost.';
        CanceldbyUserErr: Label 'Canceld by User.';

    local procedure InitXpansionMDE()
    var
        Text001_L: Label 'Register';
        Text002_L: Label 'Bin';
        Text003_L: Label 'Cancel Active/Cancel Inactive';
        Text004_L: Label 'Location';
        Text005_L: Label 'Choose Location';
    begin
        //Anzeige je Nach Status
        if MDEProcess_GTT."Location Code" <> '' then begin
            ScanState_G := ScanState_G::Bin;
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + Text001_L + ',colour:normal');
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'keypressevent:true,title:' + Text002_L + ',scanactive:false');
        end else begin
            ScanState_G := ScanState_G::Location;
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + Text005_L + ',colour:normal');
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'keypressevent:true,title:' + Text004_L + ',scanactive:false');
        end;

        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::ToggleSwitch), Format(NodeID_G::ToggleSwitchID), '', 'value:' + Text003_L + ',active:false');
        Cancel_G := false;
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text; var MDEProcess_PT: Record "MDE Process")
    var
        Text001_L: Label 'Node id %1 not implemented.';
        Text002_L: Label 'No items scanned.';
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
                Error(Text001_L);
        end;

        case NodeID_G of
            NodeID_G::ToggleSwitchID:
                begin
                    case ScanState_G of
                        ScanState_G::Location:
                            SwitchToggle(Value_P);
                        ScanState_G::Bin:
                            SwitchToggle(Value_P);
                        ScanState_G::Item:
                            SwitchToggle(Value_P);
                    end;
                end;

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
                            Error(Text002_L);
                        ScanState_G::Item:
                            RegisterItems(MDEProcess_PT);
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
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
        Text001_L: Label 'To Bin';
        Text002_L: Label 'Item';
    begin
        if MDEPhysInventoryMgt_LC.BinCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + Text002_L);
            ScanState_G := ScanState_G::Item;
        end else begin
            Message(ErrorMessage_L);
            PlaySound(XpansionAudio_G::Error);
        end;
    end;

    local procedure ItemScan(var MDEProcess_PT: Record "MDE Process"; Value_P: Text)
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
    begin
        if MDEPhysInventoryMgt_LC.ScannedItemCodeIsValid(MDEProcess_PT, MDEProcess_GTT, Value_P, ErrorMessage_L, Cancel_G) then begin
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
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
        ErrorMessage_L: Text;
        Text002_L: Label 'Bin';
        Text001_L: Label 'Register';
    begin
        if MDEPhysInventoryMgt_LC.LocationCodeIsValid(MDEProcess_PT, Value_P, ErrorMessage_L) then begin
            PlaySound(XpansionAudio_G::Success);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::GuidingButtonID), 'init', 'value:' + Text001_L);

            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + Text002_L);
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

    local procedure UpdateTotals(var MDEProcess_PT: Record "MDE Process")
    begin
        MDEProcess_GTT.Reset();
        MDEProcess_GTT.CalcSums(Quantity);
        MDEProcess_PT."Total Quantity" := MDEProcess_GTT.Quantity;
        MDEProcess_PT.Modify();
    end;

    local procedure RegisterItems(var MDEProcess_PT: Record "MDE Process")
    var
        Text001_L: Label 'Bin';
        Text002_L: Label 'Physical Inventory is registered.';
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        if MDEPhysInventoryMgt_LC.RegisterWhsePhysInvt(MDEProcess_PT, MDEProcess_GTT) then begin
            Message(Text002_L);
            ScanState_G := ScanState_G::Bin;
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:' + Text001_L);
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::ToggleSwitchID), 'init', 'active:false');
            Cancel_G := false;
        end;
    end;

    local procedure SelectLocation(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SelectLocation(MDEProcess_PT, true);
    end;

    local procedure SetQuantity(var MDEProcess_PT: Record "MDE Process")
    var
        MDEPhysInventoryMgt_LC: Codeunit "MDE Phys. Inventory Mgt.";
    begin
        MDEPhysInventoryMgt_LC.SetQuantity(MDEProcess_PT, MDEProcess_GTT);
        UpdateTotals(MDEProcess_PT);
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
        DeactivateScan_G := true;
        MDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(MDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
        UpdateTotals(MDEProcess_GTT);
    end;

    local procedure CheckBeforeClose()
    begin
        if MDEProcess_GTT.Count > 0 then
            if not Confirm(ConfirmBeforeCloseQst) then
                Error(CanceldbyUserErr);
    end;
}

