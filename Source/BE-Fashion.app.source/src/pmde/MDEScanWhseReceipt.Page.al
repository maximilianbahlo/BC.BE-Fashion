/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407674 "MDE Scan Whse. Receipt"
{
    // beterna SFI 06.04.20 initialisiert
    // beterna SFI 30.06.20 #1425
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Scan Whse. Receipt';
    PageType = Document;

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
                    //bei Page öffnen wird auch das Event verwendet, und bei Init muss nix ausgeführt werden
                    if eventName = 'init' then
                        exit;
                    HandleXpansionMDE(nodeID, eventName, value);
                end;

                trigger CloseRequested()
                begin
                end;
            }
            field(Location; FirstLine_G)
            {
                ApplicationArea = All;
                Caption = 'Location / Whse. Receipt';
                Editable = false;
                ToolTip = 'Specifies the current Location and Whse. Receipt No.';
            }
            field(Qty; MDEProcess_GTT.Quantity)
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
            field(LastScanEan; MDEProcess_GTT."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'Last Scan (EAN | Quantity)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastScanItem; MDEProcess_GTT."Last Scan Text 2")
            {
                ApplicationArea = All;
                Caption = 'Last Item';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastScanQty; MDEProcess_GTT."Last Scan Text 3")
            {
                ApplicationArea = All;
                Caption = 'Quantity Last Item';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
        }
    }

    actions
    {
        area(processing)
        {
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
                    MDEPicturePreview_LP: Page "MDE Picture Preview";
                    Item_LT: Record Item;
                begin
                    Item_LT.Get(MDEProcess_GTT."Last Item No. Scanned");
                    MDEPicturePreview_LP.SetItem(Item_LT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
            action(Statistik)
            {
                ApplicationArea = All;
                Caption = 'Statistik';
                Tooltip = 'Statistik';
                Image = Line;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    MDEWhseReceiptProcessMgt_LC: Codeunit "MDE Whse. Receipt Process Mgt.";
                begin
                    MDEWhseReceiptProcessMgt_LC.ShowWhsereceiptStatistic(MDEProcess_GTT);
                end;
            }
        }
    }

    var
        MDEProcess_GTT: Record "MDE Process" temporary;
        WarehouseEmployee_GT: Record "Warehouse Employee";
        WarehouseReceiptHeader_GT: Record "Warehouse Receipt Header";
        ScanCheckHeader_GT: Record "Scan Check Header";
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEWhseReceiptProcessMgt_GC: Codeunit "MDE Whse. Receipt Process Mgt.";
        MDEPostDocuments_GC: Codeunit "MDE Post Documents";
        ErrorOption_G: Option "Ungültiger Wert",Lagerort,"Fehler in CU",Wareneingang;
        ScannedValueIs_G: Option Fehler,WAH,Bin,EAN,Lagerort,Quantity,Paket,Wareneingang;
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID,ToggleSwitch,QuantityField;
        DeactivateScan_G: Boolean;
        ValueIsNotValidErr: Label 'The value %1 is no valid %2.';
        EnterADecimalErr: Label 'Put a decimal number.';
        ScanValueNotImplementedErr: Label 'Scan Value %1 not implemented.';
        NodeValueNotImplementedErr: Label 'Node id %1 not implemented.';
        FirstLine_G: Text;
        RecordWhseReceiptLbl: Label 'Record Whs. Receipt';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel Activate/Cancel Deactivate';

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
        DeactivateScan_G := true;
        MDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(MDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    local procedure InitXpansionMDE()
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + RecordWhseReceiptLbl + ',width:100%');
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'value:,title:' + ScanLocationLbl + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::ToggleSwitch), Format(NodeID_G::ToggleSwitch), '', 'value:' + ActivateCancelLbl + ',active:false,disabled:false');
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
        MDEWhseReceiptProcessMgt_LC: Codeunit "MDE Whse. Receipt Process Mgt.";
        DecimalBuffer_L: Decimal;
        HasError_L: Boolean;
        FirstLineCap_L: Label '%1 %2 (%3 | %4)';
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then
            exit;

        // Welches Event wurde ausgelöst?
        case NodeID_P of
            Format(NodeID_G::GuidingButtonID):
                NodeID_G := NodeID_G::GuidingButtonID;
            Format(NodeID_G::ResetButtonID):
                NodeID_G := NodeID_G::ResetButtonID;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
            Format(NodeID_G::ToggleSwitch):
                NodeID_G := NodeID_G::ToggleSwitch;
            Format(NodeID_G::QuantityField):
                NodeID_G := NodeID_G::QuantityField;
            else begin
                    PlaySound(XpansionAudio_G::ErrorScan, NodeValueNotImplementedErr);
                    Error(NodeValueNotImplementedErr);
                end;
        end;

        case NodeID_G of
            //GuidingButtonID
            NodeID_G::GuidingButtonID:
                StartNodeGuidingButtonID(MDEProcess_GTT, WarehouseEmployee_GT, WarehouseReceiptHeader_GT, Value_P);
            //PutBoxID
            NodeID_G::PutBoxID:
                StartNodePutBoxID(EventName_P, Value_P, HasError_L);
            //ToggleSwitch
            NodeID_G::ToggleSwitch:
                StartNodeToggleSwitch(Value_P);
            //QuantityField
            NodeID_G::QuantityField:
                StartNodeQuantityField(Value_P);
        end;

        UpdateStatistic;

        FirstLine_G := StrSubstNo(FirstLineCap_L, WarehouseEmployee_GT."Location Code", WarehouseReceiptHeader_GT."No.", ScanCheckHeader_GT."Qty. Recorded", ScanCheckHeader_GT."Qty. Expected");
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
    var
        ScanValueIsNotValidErr: Label 'Invalid value scanned.';
        ChooseLocationErr: Label 'Select Location.';
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
        ChooseWhseReceiptErr: Label 'Wareneingang muss angegeben werden.';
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

        case ErrorOption_G of
            ErrorOption_G::"Ungültiger Wert":
                Message_P := ScanValueIsNotValidErr;
            ErrorOption_G::Lagerort:
                Message_P := ChooseLocationErr;
            ErrorOption_G::"Fehler in CU":
                Message_P := GetLastErrorText;
            ErrorOption_G::Wareneingang:
                Message_P := ChooseWhseReceiptErr;
        end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_LC.ShowErrorText(Message_P);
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

    local procedure UpdatePutBox()
    begin
        case true of
            WarehouseReceiptHeader_GT."No." = '':
                begin
                    CurrPage.Xpansion.UpdateElement(
                      Format(NodeID_G::PutBoxID),
                      'init',
                      'title:Scanne/Erfasse Wareneingang');
                end;

            else begin
                    CurrPage.Xpansion.UpdateElement(
                      Format(NodeID_G::PutBoxID),
                      'init',
                      'title:Scanne/Menge/Barcode');
                end;
        end;
    end;

    local procedure UpdateStatistic()
    var
        ScanCheckMgt_LC: Codeunit "Scan Check Mgt.";
    begin
        if WarehouseReceiptHeader_GT."No." = '' then begin
            Clear(ScanCheckHeader_GT);
            exit;
        end;
        if ScanCheckHeader_GT."Document No." = '' then
            ScanCheckHeader_GT.Get(ScanCheckMgt_LC.CreateScanDocument(WarehouseReceiptHeader_GT, false));


        ScanCheckHeader_GT.CalcFields("Qty. Expected", "Qty. Recorded");
    end;

    local procedure "##Start Nodes###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(var MDEProcess_PTT: Record "MDE Process" temporary; var WarehouseEmployee_PT: Record "Warehouse Employee"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; Value_P: Text)
    begin
        Clear(Value_P);
        if MDEProcess_PTT."Location Code" = '' then begin
            if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_PT, Value_P) then begin
                MDEProcess_PTT."Location Code" := WarehouseEmployee_PT."Location Code";
            end;
        end else begin
            Clear(WarehouseReceiptHeader_PT);
            MDEProcess_GTT."Whse. Receipt No." := '';
            if MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WarehouseReceiptHeader_PT, Value_P, MDEProcess_PTT."Location Code") then begin
                MDEProcess_PTT."Whse. Receipt No." := WarehouseReceiptHeader_PT."No.";
                MDEProcess_PTT."Bin Code" := WarehouseReceiptHeader_PT."Bin Code";
                MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(MDEProcess_PTT);
            end;
        end;
        UpdatePutBox;
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                HasError_P := StrLen(Value_P) > 20;
                if not HasError_P then
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value_P);
                if not (ScannedValueIs_G in [ScannedValueIs_G::EAN, ScannedValueIs_G::Lagerort, ScannedValueIs_G::Quantity, ScannedValueIs_G::Wareneingang]) then begin // beterna SFI 30.06.20
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    HasError_P := true;
                end;

                if not HasError_P then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::Lagerort:
                            ScanLocation(MDEProcess_GTT, WarehouseEmployee_GT, HasError_P, Value_P);
                        ScannedValueIs_G::Wareneingang:
                            ScanWhseReceipt(MDEProcess_GTT, WarehouseReceiptHeader_GT, HasError_P, Value_P);
                        ScannedValueIs_G::Quantity:
                            ScanQuantity(MDEProcess_GTT, Value_P);
                        ScannedValueIs_G::EAN:
                            ScanEAN(MDEProcess_GTT, WarehouseReceiptHeader_GT, HasError_P, ErrorOption_G, Value_P);
                        else begin
                                if Value_P <> '' then begin
                                    ClearPutBox();
                                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ScanValueNotImplementedErr, Value_P));
                                end;
                            end;
                    end;
                end;
                if HasError_P then begin
                    ClearPutBox();
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ValueIsNotValidErr, Value_P, MDEWhseReceiptProcessMgt_GC.GetWhseReceiptCaption));
                end;
            end;
        end else begin
            PlaySound(XpansionAudio_G::Error, StrSubstNo(ValueIsNotValidErr, Value_P, MDEWhseReceiptProcessMgt_GC.GetWhseReceiptCaption));
        end;
    end;

    local procedure StartNodeToggleSwitch(Value_P: Text)
    begin
        MDEProcess_GTT."Is Cancel" := not MDEProcess_GTT."Is Cancel";
    end;

    local procedure StartNodeQuantityField(Value_P: Text)
    var
        DecimalBuffer_L: Decimal;
    begin
        if not Evaluate(DecimalBuffer_L, Value_P) then
            Error(EnterADecimalErr);
        MDEProcess_GTT.Quantity := DecimalBuffer_L;
        CurrPage.Xpansion.Focus(Format(NodeID_G::PutBoxID));
    end;

    local procedure "##Scan Process###"()
    begin
    end;

    local procedure ScanLocation(var MDEProcess_PTT: Record "MDE Process" temporary; var WarehouseEmployee_PT: Record "Warehouse Employee"; var HasError_P: Boolean; Value_P: Text)
    begin
        if not MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_PT, Value_P) then
            HasError_P := true;
        if not HasError_P then begin
            MDEProcess_PTT."Location Code" := WarehouseEmployee_PT."Location Code";
            MDEProcess_PTT."Whse. Receipt No." := '';
            UpdatePutBox;
        end;
    end;

    local procedure ScanWhseReceipt(var MDEProcess_PTT: Record "MDE Process" temporary; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var HasError_P: Boolean; Value_P: Text)
    begin
        MDEProcess_GTT.TestField("Location Code");
        if not MDEGeneralMgt_GC.LookUpWhseReceiptHeader(WarehouseReceiptHeader_GT, Value_P, MDEProcess_GTT."Location Code") then
            HasError_P := true;
        if not HasError_P then begin
            MDEProcess_PTT."Whse. Receipt No." := WarehouseReceiptHeader_PT."No.";
            MDEWhseReceiptProcessMgt_GC.InitMDEProcessForReceipt(MDEProcess_PTT);
        end;
    end;

    local procedure ScanQuantity(var MDEProcess_PTT: Record "MDE Process" temporary; Value_P: Text)
    begin
        Evaluate(MDEProcess_PTT.Quantity, Value_P);
    end;

    local procedure ScanEAN(var MDEProcess_PTT: Record "MDE Process" temporary; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var HasError_P: Boolean; var ErrorOption_P: Option "Ungültiger Wert",Lagerort,"Fehler in CU",Wareneingang; Value_P: Text)
    begin
        if MDEProcess_PTT."Location Code" = '' then begin
            ErrorOption_P := ErrorOption_P::Lagerort;
            HasError_P := true;
        end;
        if MDEProcess_PTT."Whse. Receipt No." = '' then begin
            ErrorOption_P := ErrorOption_P::Wareneingang;
            HasError_P := true;
        end;
        if not HasError_P then begin
            MDEProcess_PTT."Scan Input" := Value_P;
            if not MDEPostDocuments_GC.Run(MDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_P := ErrorOption_P::"Fehler in CU";
            end;

        end;
        if not MDEProcess_PTT."Is Cancel" then begin
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::ToggleSwitch), 'init', 'value:Storno Aktiviert/Storno Deaktiviert,active:false,disabled:false');
        end;
    end;
}

