/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407726 "MDE Picking Statistic Inform."
{
    Caption = 'MDE Bin Information';
    Editable = false;

    layout
    {
        area(content)
        {
            usercontrol(Xpansion; "Beterna.NavAddins.Xpansion")
            {

                trigger ControlAddInReady()
                begin
                    InitXpansionMDE;
                end;

                trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
                begin
                    HandleXpansionMDE(nodeID, eventName, value);
                end;

                trigger CloseRequested()
                begin
                end;
            }
            field("WarehouseActivityHeader_GT.""No."""; WarehouseActivityHeader_GT."No.")
            {
                ApplicationArea = All;
                Caption = 'Picking Document';
                ToolTip = 'Specifies the current Warehouse Activity.';
            }
            field("WarehouseShipmentHeader_GT.""No."""; WarehouseShipmentHeader_GT."No.")
            {
                ApplicationArea = All;
                Caption = 'Whse. Shipment No.';
                ToolTip = 'Specifies the current Warehouse Shipment.';
            }
            field("WarehouseActivityHeader_GT.""Picking Type"""; WarehouseActivityHeader_GT."Picking Type")
            {
                ApplicationArea = All;
                Caption = 'Picking Type';
                ToolTip = 'Specifies the current Picking Type.';
            }
            field(EmptyLineLbl; EmptyLineLbl)
            {
                ApplicationArea = All;
                ShowCaption = false;
            }
            field(Quantity_G; Quantity_G)
            {
                ApplicationArea = All;
                Caption = 'Total Quantity';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies total quantity of current Logistic Document.';
            }
            field(OutstandingQuantity_G; OutstandingQuantity_G)
            {
                ApplicationArea = All;
                Caption = 'Outstanding Quantity';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies outstanding quantity of current Logistic Document.';
            }
            field(Picked_G; Picked_G)
            {
                ApplicationArea = All;
                Caption = 'picked Quantity';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies picked quantity of current Logistic Document.';
            }
            field(ToPick_G; ToPick_G)
            {
                ApplicationArea = All;
                Caption = 'quantity to pick';
                DecimalPlaces = 0 : 2;
                ToolTip = 'Specifies open picked quantity of current Logistic Document.';
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Positionen)
            {
                ApplicationArea = All;
                Caption = 'Positionen';
                Tooltip = 'Positionen';
                Image = WarehouseRegisters;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    MDEInformationMgt_GC.ShowCalcValueLines(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT);
                end;
            }
        }
    }

    var
        WarehouseActivityHeader_GT: Record "Warehouse Activity Header";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEInformationMgt_GC: Codeunit "MDE Information Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID,ToggleSwitch,PushButton;
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ValueIsNotValidErr: Label '%1 %2 is not valid.';
        BinContentLbl: Label 'Bin';
        LogisticDocumentLbl: Label 'Logistic Document';
        SwitchDocTypLbl: Label 'Whse.Shipment/Picking';
        LogisticType_G: Option WarehouseShipment,WarehouseActivity;
        Quantity_G: Decimal;
        OutstandingQuantity_G: Decimal;
        ToPick_G: Decimal;
        Picked_G: Decimal;
        EmptyLineLbl: Label '';

    local procedure InitXpansionMDE()
    var
        SwitchDocTypLbl: Label 'Whse.Shipment/Picking';
    begin
        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PushButton),
          Format(NodeID_G::GuidingButtonID),
          '', // Parent
          'value:' + LogisticDocumentLbl + ',width:100%');

        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PutBox),
          Format(NodeID_G::PutBoxID),
          '', // Parent
          'value:,title:' + MDEInformationMgt_GC.GetMDEScanTitle + ',icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true');

        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::ToggleSwitch), Format(NodeID_G::ToggleSwitch), '', 'value:' + SwitchDocTypLbl + ',active:true');
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        HasError_L: Boolean;
    begin
        //bei Page öffnen wird auch das Event verwendet, und bei Init muss nix ausgeführt werden
        if EventName_P = 'init' then
            exit;

        case NodeID_P of
            Format(NodeID_G::GuidingButtonID):
                NodeID_G := NodeID_G::GuidingButtonID;
            Format(NodeID_G::ResetButtonID):
                NodeID_G := NodeID_G::ResetButtonID;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
            Format(NodeID_G::ToggleSwitch):
                NodeID_G := NodeID_G::ToggleSwitch;
        end;

        case NodeID_G of
            NodeID_G::GuidingButtonID:
                StartNodeGuidingButtonID(Value_P);
            NodeID_G::PutBoxID:
                StartNodePutBoxID(EventName_P, Value_P, HasError_L);
            NodeID_G::ToggleSwitch:
                StartNodeToggleSwitch(Value_P);
        end;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.Xpansion.UpdateElement(
             Format(NodeID_G::PutBoxID),
             'init',
             'value:');
    end;

    local procedure PlaySound(XpansionAudio_P: Option " ",Hint,Success,Error,ErrorScan; Message_P: Text)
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
        Sleep(50); // Sound vollständig abspielen

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_GC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            CurrPage.Xpansion.UpdateElement(
              Format(NodeID_G::PutBoxID),
              'keypressevent',
              'false')
        end else begin
            DeactivateScan_G := Activate_P;
            CurrPage.Xpansion.UpdateElement(
              Format(NodeID_G::PutBoxID),
              'keypressevent',
              'true');
        end;
    end;

    local procedure "###Node###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(Value_P: Text)
    begin
        Clear(Value_P);
        MDEInformationMgt_GC.LookUpLogisticDocument(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT, Value_P, LogisticType_G);
        CalcValues;
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                if not MDEInformationMgt_GC.LookUpLogisticDocument(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT, Value_P, LogisticType_G) then
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ValueIsNotValidErr, BinContentLbl, Value_P))
                else
                    CalcValues;
            end;
        end else begin
            PlaySound(XpansionAudio_G::Error, '');
        end;
    end;

    local procedure StartNodeToggleSwitch(Value_P: Text)
    begin
        if Value_P = 'True' then
            LogisticType_G := LogisticType_G::WarehouseShipment;
        if Value_P = 'False' then
            LogisticType_G := LogisticType_G::WarehouseActivity;
    end;

    local procedure StartNodeQuantityField(Value_P: Text)
    var
        DecimalBuffer_L: Decimal;
    begin
    end;

    local procedure CalcValues()
    begin
        MDEInformationMgt_GC.CalcValues(WarehouseActivityHeader_GT, WarehouseShipmentHeader_GT, Quantity_G, OutstandingQuantity_G, ToPick_G, Picked_G);
    end;
}

