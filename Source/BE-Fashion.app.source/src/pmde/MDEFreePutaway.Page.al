/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407678 "MDE Free Put-away"
{
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Free Put-away';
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
            field("WarehouseEmployee_GT.""Location Code"" + ' | ' +MDEProcess_GTT.""Transfer Bin Scanned Descr."""; WarehouseEmployee_GT."Location Code" + ' | ' + MDEProcess_GTT."Transfer Bin Scanned Descr.")
            {
                ApplicationArea = All;
                Caption = 'Location | Target Bin';
                ToolTip = 'Specifies the current Location and the source bin.';
            }
            field("MDEProcess_GTT.Barcode"; MDEProcess_GTT.Barcode)
            {
                ApplicationArea = All;
                Caption = 'Barcode';
                Editable = false;
                ToolTip = 'Specifies the current Barcode';
            }
            field("MDEProcess_GTT.""Item Description"" + ' ' + MDEProcess_GTT.""Colour Description"" + ' ' + MDEProcess_GTT.Size"; MDEProcess_GTT."Item Description" + ' ' + MDEProcess_GTT."Colour Description" + ' ' + MDEProcess_GTT.Size)
            {
                ApplicationArea = All;
                Caption = 'Item Desc.';
                Editable = false;
                ToolTip = 'Specifies the current Item incl. FN Attributes.';
            }
            field("MDEProcess_GTT.""First Bin Text"""; MDEProcess_GTT."First Bin Text")
            {
                ApplicationArea = All;
                Caption = 'Stellplatz Vorschlag';
                Editable = false;
                ToolTip = 'Specifies the current Bin. Additional bin are displayed. All associated bins can be displayed via functions.';
            }
            field("MDEProcess_GTT.Quantity"; MDEProcess_GTT.Quantity)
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
            field("MDEProcess_GTT.""Last Scan Text"""; MDEProcess_GTT."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'Last Scan (EAN | Quantity | Bin)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field("MDEProcess_GTT.""Last Item Description Scanned"""; MDEProcess_GTT."Last Item Description Scanned")
            {
                ApplicationArea = All;
                Caption = 'Last Item';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
        }
    }

    actions
    {
        area(processing)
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
                var
                    MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
                begin
                    if not MDEGeneralMgt_LC.SKUInformationShowBinsFromItemVariant(MDEProcess_GTT."Item No.", MDEProcess_GTT."Variant Code") then begin
                        MDEGeneralMgt_LC.ShowErrorText(GetLastErrorText);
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
                    MDEPicturePreview_LP: Page "MDE Picture Preview";
                    Item_LT: Record Item;
                begin
                    Item_LT.Get(MDEProcess_GTT."Item No.");
                    MDEPicturePreview_LP.SetItem(Item_LT);
                    MDEPicturePreview_LP.RunModal();
                end;
            }
        }
    }

    var
        WarehouseEmployee_GT: Record "Warehouse Employee";
        MDEProcess_GTT: Record "MDE Process" temporary;
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEFreeMovementMgt_GC: Codeunit "MDE Free Movement Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID,ToggleSwitch,QuantityField;
        ScannedValueIs_G: Option Fehler,WAH,Bin,EAN,Lagerort,Quantity;
        ErrorOption_G: Option "Ungültiger Wert",Lagerort,"Fehler in CU";
        DeactivateScan_G: Boolean;
        ScanValueIsNotValidErr: Label 'The value %1 is no valid %2.';
        EnterADecimalErr: Label 'Put a decimal number.';
        ChooseLocationErr: Label 'Select Location.';
        FreePutAwayLbl: Label 'Free Put Away';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel Activate/Cancel Deactivate';

    local procedure InitXpansionMDE()
    var
        ReceiptBook_LTT: Record "Receipt Book" temporary;
        FashionSetup_LT: Record "Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        GeneralMDE_LC: Codeunit C_5778_WhseCreatePick_EH;
    begin
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + FreePutAwayLbl + ',width:100%');
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '', 'value:,title:' + ScanLocationLbl + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::ToggleSwitch), Format(NodeID_G::ToggleSwitch), '', 'value:' + ActivateCancelLbl + ',active:false,disabled:false');
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        HasError_L: Boolean;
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
        end;

        case NodeID_G of
            NodeID_G::GuidingButtonID:
                StartNodeGuidingButtonID(MDEProcess_GTT, WarehouseEmployee_GT, Value_P);
            NodeID_G::PutBoxID:
                StartNodePutBoxID(EventName_P, Value_P, HasError_L);
            NodeID_G::ToggleSwitch:
                StartNodeToggleSwitch(Value_P);
            NodeID_G::QuantityField:
                StartNodeQuantityField(Value_P);
        end;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'value:');
    end;

    local procedure PlaySound(XpansionAudio_P: Option " ",Hint,Success,Error,ErrorScan; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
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
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'keypressevent', 'false')
        end else begin
            DeactivateScan_G := Activate_P;
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'keypressevent', 'true');
        end;
    end;

    local procedure UpdatePutBox()
    begin
        if MDEProcess_GTT."Transfer Bin Code" = '' then begin
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:Scanne/Erfasse Quell-Stellplatz');
        end else
            if MDEProcess_GTT.Barcode = '' then begin
                CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:Scanne/Erfasse Barcode');
            end else begin
                CurrPage.Xpansion.UpdateElement(Format(NodeID_G::PutBoxID), 'init', 'title:Scanne/Erfasse Ziel-Stellplatz');
            end;
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
        DeactivateScan_G := true;
        MDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(MDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    local procedure "###Start Node###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(var MDEProcess_PTT: Record "MDE Process" temporary; var WarehouseEmployee_PT: Record "Warehouse Employee"; Value_P: Text)
    begin
        Clear(Value_P);
        if MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then begin
            MDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEFreeMovementMgt_GC.InitMDEProcessForFreePutAway(MDEProcess_GTT);
            UpdatePutBox;
        end;
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                HasError_P := StrLen(Value_P) > 20;
                if not HasError_P then
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value_P);
                if not (ScannedValueIs_G in [ScannedValueIs_G::Bin, ScannedValueIs_G::EAN, ScannedValueIs_G::Lagerort, ScannedValueIs_G::Quantity]) then begin
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    HasError_P := true;
                end;

                if not HasError_P then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::Lagerort:
                            ScanLocation(Value_P, HasError_P);
                        ScannedValueIs_G::Quantity:
                            ScanQuantity(Value_P);
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value_P, HasError_P);
                        ScannedValueIs_G::Bin:
                            ScanBin(Value_P, HasError_P);
                    end;
                end;
                UpdatePutBox;
                if HasError_P then begin
                    ClearPutBox();
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ScanValueIsNotValidErr, Value_P, MDEFreeMovementMgt_GC.GetFreePutAwayCaption));
                end;
            end;
        end else begin
            PlaySound(XpansionAudio_G::Error, StrSubstNo(ScanValueIsNotValidErr, Value_P, MDEFreeMovementMgt_GC.GetFreePutAwayCaption));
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
        exit;//;Aktuell nicht vorgesehen!
        if not Evaluate(DecimalBuffer_L, Value_P) then
            Error(EnterADecimalErr);
        MDEProcess_GTT.Quantity := DecimalBuffer_L;
        CurrPage.Xpansion.Focus(Format(NodeID_G::PutBoxID));
    end;

    local procedure "###Start Scan###"()
    begin
    end;

    local procedure ScanLocation(Value_P: Text; var HasError_P: Boolean)
    begin
        if not MDEGeneralMgt_GC.LookupWarehouseEmpoyee(WarehouseEmployee_GT, Value_P) then
            HasError_P := true;
        if not HasError_P then begin
            MDEProcess_GTT."Location Code" := WarehouseEmployee_GT."Location Code";
            MDEFreeMovementMgt_GC.InitMDEProcessForFreePutAway(MDEProcess_GTT);
            UpdatePutBox;
        end;
    end;

    local procedure ScanQuantity(Value_P: Text)
    begin
        Evaluate(MDEProcess_GTT.Quantity, Value_P);
    end;

    local procedure ScanEAN(Value_P: Text; var HasError_P: Boolean)
    begin
        ScanEANandBIN(Value_P, HasError_P);
    end;

    local procedure ScanBin(Value_P: Text; var HasError_P: Boolean)
    begin
        ScanEANandBIN(Value_P, HasError_P);
    end;

    local procedure ScanEANandBIN(Value_P: Text; var HasError_P: Boolean)
    var
        MDEPostDocuments_LC: Codeunit "MDE Post Documents";
    begin
        if WarehouseEmployee_GT."Location Code" = '' then begin
            ErrorOption_G := ErrorOption_G::Lagerort;
            HasError_P := true;
        end;

        if not HasError_P then begin
            MDEProcess_GTT."Scan Input" := Value_P;
            if not MDEPostDocuments_LC.Run(MDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_G := ErrorOption_G::"Fehler in CU";
            end;
        end;

        if not MDEProcess_GTT."Is Cancel" then begin
            CurrPage.Xpansion.UpdateElement(Format(NodeID_G::ToggleSwitch), 'init', 'value:Storno Aktiviert/Storno Deaktiviert,active:false,disabled:false');
        end;
    end;
}

