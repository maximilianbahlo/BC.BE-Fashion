/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407701 "MDE Multi Order Whse. Activity"
{
    // TODO

    Caption = 'MDE Multi Order Whse. Activity';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Information';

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
            field("MDEProcess_GTT.Quantity"; MDEProcess_GTT.Quantity)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                ToolTip = 'Specifies the  Quantity in Process.';

                trigger OnAssistEdit()
                begin
                    SetScanFactor;
                end;

                trigger OnDrillDown()
                begin
                    SetScanFactor;
                end;
            }
            field("MDEProcess_GTT.""Next Scan Information 1"""; MDEProcess_GTT."Next Scan Information 1")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                StyleExpr = StyleNextEAN_G;
                ToolTip = 'Specifies the next element to scan';
            }
            field("MDEProcess_GTT.""Next Scan Information 2"""; MDEProcess_GTT."Next Scan Information 2")
            {
                ApplicationArea = All;
                Caption = 'next Item';
                Editable = false;
                ToolTip = 'Specifies the next element to scan';
            }
            field("MDEProcess_GTT.""Next Scan Information 3"""; MDEProcess_GTT."Next Scan Information 3")
            {
                ApplicationArea = All;
                Caption = 'Item Description';
                Editable = false;
                ToolTip = 'Specifies the next element to scan';
            }
            field("MDEProcess_GTT.""Next Container Pic. For Pick"""; MDEProcess_GTT."Next Container Pic. For Pick")
            {
                ApplicationArea = All;
                Caption = 'Colour Container No.';
                Editable = false;
                ToolTip = 'Specifies the colour of container, to add the item.';
            }
            field("MDEProcess_GTT.""Bin Code"" + ' |  ' + MDEProcess_GTT.Barcode + ' |  ' +MDEProcess_GTT.""Container No."""; MDEProcess_GTT."Bin Code" + ' |  ' + MDEProcess_GTT.Barcode + ' |  ' + MDEProcess_GTT."Container No.")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                ToolTip = 'Specifies the last scanned element.';
            }
            field("MDEProcess_GTT.""Last Scan Text"""; MDEProcess_GTT."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'letzter Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                ToolTip = 'Specifies the last scanned element.';
            }
            field(LastLine_G; LastLine_G)
            {
                ApplicationArea = All;
                Caption = 'Picking Carriage No. | Picking No.';
                Editable = false;
                ToolTip = 'Specifies the last scanned element.';
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Information)
            {
                Caption = 'Information';
                Image = Shipment;
                action(ShowBinContent)
                {
                    ApplicationArea = All;
                    Caption = 'Bins';
                    Image = Bins;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Show the bin from the current barcode.';

                    trigger OnAction()
                    begin
                        if not MDEGeneralMgt_GC.SKUInformationShowBinsFromItemVariant(MDEProcess_GTT."Next Item No For Pick", MDEProcess_GTT."Next Variant For Pick") then begin    // beterna DS CW  18.06.18
                            MDEGeneralMgt_GC.ShowErrorText(GetLastErrorText);
                        end;
                    end;
                }
                action(Picture)
                {
                    ApplicationArea = All;
                    Caption = 'Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Show the picture from the current Item.';

                    trigger OnAction()
                    var
                        MDEPicturePreview_LP: Page "MDE Picture Preview";
                        Item_LT: Record Item;
                    begin
                        Item_LT.Get(MDEProcess_GTT."Next Item No For Pick");
                        MDEPicturePreview_LP.SetItem(Item_LT);
                        MDEPicturePreview_LP.RunModal();
                    end;
                }
            }
            group(Statistics)
            {
                Caption = 'Statistics';
                Image = Shipment;
                action(AllPStatistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&Pack. Statistic (all)';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ToolTip = 'Show all assigned Package (Container) there are in use.';

                    trigger OnAction()
                    var
                        MDEPackages_LP: Page "MDE Packages";
                        PackageHeader_LT: Record "Package Header";
                    begin
                        MDEPickWhseMgt_GC.ShowPackages('', MDEProcess_GTT."Source Document No.");
                    end;
                }
                action(PStatistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&Pack. Statistic (current)';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ToolTip = 'Show current statistic for current package.';

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowPackage(MDEProcess_GTT."Curr. Package to Pick in");
                    end;
                }
                action("Package Statistic &Details (current)")
                {
                    ApplicationArea = All;
                    Caption = 'Package Statistic &Details (current)';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ShortCutKey = 'F6';
                    ToolTip = 'Show current statistic incl. lines and quantities for current package.';

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowPackageDetails(MDEProcess_GTT."Curr. Package to Pick in");
                    end;
                }
                action(Statistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ToolTip = 'Show current statistic from active Warhouse Shipment.';

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehouseShipmentStatistic(MDEProcess_GTT."Whse. Shipment No.");
                    end;
                }
                action("&WS Statistic Details")
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic Details';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ShortCutKey = 'F7';
                    ToolTip = 'Show current statistic from active Warhouse Shipment incl. Lines (Item SKU)';

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehouseShipmentStatistic(MDEProcess_GTT."Whse. Shipment No.");
                    end;
                }
            }
        }
        area(processing)
        {
            action("Next SKU")
            {
                ApplicationArea = All;
                Caption = 'Next SKU';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show next picking item';

                trigger OnAction()
                begin
                    NextSKU;
                end;
            }
            action(Fehlmenge)
            {
                ApplicationArea = All;
                Caption = 'Fehlmenge';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Current Item & Bin ist empty and confirm. Inventory would be set to zero. ';

                trigger OnAction()
                var
                    MDEPostDocuments_LC: Codeunit "MDE Post Documents";
                begin
                    DeactivateScan_G := true;
                    MDEProcess_GTT."Is Stock Out" := true;
                    if not MDEPostDocuments_LC.Run(MDEProcess_GTT) then begin

                        ErrorOption_G := ErrorOption_G::"Fehler in CU";
                        ClearPutBox;
                        PlaySound(XpansionAudio_G::ErrorScan, '');
                        MDEProcess_GTT."Is Stock Out" := false;
                    end;
                    DeactivateScan_G := false;
                end;
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckAndUpdateClosePage;
    end;

    var
        MDEProcess_GTT: Record "MDE Process" temporary;
        PickingCarriageHeader_GT: Record "Picking Carriage Header";
        WarehouseActivityHeader_GT: Record "Warehouse Activity Header";
        MDEMultiPickWhseMgt_GC: Codeunit "MDE Multi Pick Whse. Mgt.";
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEPostDocuments_GC: Codeunit "MDE Post Documents";
        MDEPickWhseMgt_GC: Codeunit "MDE Pick Whse. Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID,ToggleSwitch,PushButton;
        ScannedValueIs_G: Option Error,"Whse.Document",Bin,EAN,Location,Quantity,Package,,"Picking Carriage","Container No.";
        ErrorOption_G: Option "Ungültiger Wert","Fehler in CU";
        DeactivateScan_G: Boolean;
        StyleNextEAN_G: Text;
        ScanValueIsNotValidErr: Label 'The value %1 is not valid.';
        FromExternal_G: Boolean;
        LastLine_G: Text;
        LastLineLbl: Label '%1 | %2 (%3 | %4)';
        ScanQty_G: Decimal;
        TotalQty_G: Decimal;
        RecordBinLbl: Label 'Record Bin';
        PickingCarriageLbl: Label 'Picking Carriage';
        ScanRecordPickingCarriageLbl: Label 'Scan/Record Picking Carriage';

    local procedure InitXpansionMDE()
    var
        ReceiptBook_LTT: Record "Receipt Book" temporary;
        FashionSetup_LT: Record "Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        GeneralMDE_LC: Codeunit C_5778_WhseCreatePick_EH;
    begin
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PushButton), Format(NodeID_G::GuidingButtonID), '', 'value:' + PickingCarriageLbl + ',width:100%');
        if (MDEProcess_GTT."Source Document No." <> '') and (MDEProcess_GTT."Picking Carriage No." <> '') then  //wenn alles befüllt, dann direkt starte mit Container oder EAN
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '',
                                         'value:,title:' + RecordBinLbl + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true')

        else
            CurrPage.Xpansion.AddElement(Format(XpansionElements_G::PutBox), Format(NodeID_G::PutBoxID), '',
                                         'value:,title:' + ScanRecordPickingCarriageLbl + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        HasError_L: Boolean;
    begin
        //bei Page öffnen wird auch das Event verwendet, und bei Init muss nix ausgeführt werden
        if EventName_P = 'init' then
            exit;

        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then begin
            //  ClearPutBox;
            //  CurrPage.Xpansion.PlaySound(FORMAT(XpansionAudio_G::ErrorScan));
            exit;
        end;

        // Welches Event wurde ausgelöst?
        case NodeID_P of
            Format(NodeID_G::GuidingButtonID):
                NodeID_G := NodeID_G::GuidingButtonID;
            Format(NodeID_G::ResetButtonID):
                NodeID_G := NodeID_G::ResetButtonID;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
        end;

        case NodeID_G of
            NodeID_G::GuidingButtonID:
                StartNodeGuidingButtonID(MDEProcess_GTT, PickingCarriageHeader_GT, WarehouseActivityHeader_GT, Value_P);
            NodeID_G::PutBoxID:
                StartNodePutBoxID(EventName_P, Value_P, HasError_L);
            else begin
                    PlaySound(XpansionAudio_G::Error, StrSubstNo(ScanValueIsNotValidErr, Value_P));
                end;
        end;
        UpdateQuantities;
        FillLines;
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

        case ErrorOption_G of
            ErrorOption_G::"Ungültiger Wert":
                Message_P := ScanValueIsNotValidErr;
            ErrorOption_G::"Fehler in CU":
                Message_P := GetLastErrorText;
        end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            while not Confirm(Message_P, false) do;
            DeactivateScan_G := false;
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
        if MDEProcess_GTT."Picking Carriage No." = '' then begin
            CurrPage.Xpansion.UpdateElement(
                          Format(NodeID_G::PutBoxID),
                          'init',
                          'value:,title:' + 'Scanne/Erfasse Waagennummer' + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
        end else
            if MDEProcess_GTT."Bin Code" = '' then begin
                CurrPage.Xpansion.UpdateElement(
                              Format(NodeID_G::PutBoxID),
                              'init',
                              'value:,title:' + 'Erfasse Stellplatz' + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
            end else
                if MDEProcess_GTT.Barcode = '' then begin
                    CurrPage.Xpansion.UpdateElement(
                                  Format(NodeID_G::PutBoxID),
                                  'init',
                                  'value:,title:' + 'Erfasse Barcode' + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
                end else begin
                    CurrPage.Xpansion.UpdateElement(
                                  Format(NodeID_G::PutBoxID),
                                  'init',
                                  'value:,title:' + 'Erfasse Behälternr.' + ',icon:keyboard,theme:default,keypressevent:true,disabled:true,scanActive:true');
                end;
    end;

    local procedure SetScanFactor()
    begin
        DeactivateScan_G := true;
        MDEProcess_GTT.Quantity := MDEGeneralMgt_GC.LookupNumpad(MDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;


    procedure SetParameters(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20]; FromExternal_P: Boolean)
    begin
        FromExternal_G := FromExternal_P;
        WarehouseActivityHeader_GT.Get(WarehouseActivityHeader_GT.Type::Pick, WhseActivityNo_P);
        if WarehouseActivityHeader_GT."Picking Carriage No." <> '' then
            PickingCarriageHeader_GT.Get(WarehouseActivityHeader_GT."Picking Carriage No.");
        //Notwendig? MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT,MDEProcess_GTT,WarehouseActivityHeader_GT."No.",3);
        MDEMultiPickWhseMgt_GC.InitMDEProcessFromMultiOrder(MDEProcess_GTT, PickingCarriageHeader_GT, WarehouseActivityHeader_GT);
        UpdateQuantities;
        FillLines;
    end;

    local procedure "###Start Node###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(var MDEProcess_PTT: Record "MDE Process" temporary; var PickingCarriageHeader_PT: Record "Picking Carriage Header"; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; Value_P: Text)
    begin
        Clear(Value_P);
        if MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_PT, Value_P, 0) then begin
            MDEMultiPickWhseMgt_GC.InitMDEProcessFromMultiOrder(MDEProcess_GTT, PickingCarriageHeader_PT, WarehouseActivityHeader_PT);
            UpdatePutBox;
        end;
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    var
        Bin_LT: Record Bin;
        MDEPostDocuments_LC: Codeunit "MDE Post Documents";
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                HasError_P := StrLen(Value_P) > 20;
                if not HasError_P then begin
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value_P);
                end;

                if not (ScannedValueIs_G in [ScannedValueIs_G::"Picking Carriage", ScannedValueIs_G::"Container No.", ScannedValueIs_G::EAN, ScannedValueIs_G::Bin]) then begin
                    HasError_P := true;
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                end;

                if not HasError_P then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::"Picking Carriage":
                            ScanPickingCarriage(Value_P, HasError_P);
                        ScannedValueIs_G::Bin:
                            ScanBin(Value_P, HasError_P);
                        ScannedValueIs_G::"Container No.":
                            ScanContainerNo(Value_P, HasError_P);
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value_P, HasError_P);
                    end;
                end;
                if HasError_P then begin
                    ClearPutBox();
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ScanValueIsNotValidErr, Value_P));
                end;
            end;
        end;
    end;

    local procedure "###Start Scan###"()
    begin
    end;

    local procedure ScanPickingCarriage(Value_P: Text; var HasError_P: Boolean)
    begin
        if not MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, Value_P, 0) then
            HasError_P := true;
        if not HasError_P then begin
            MDEMultiPickWhseMgt_GC.InitMDEProcessFromMultiOrder(MDEProcess_GTT, PickingCarriageHeader_GT, WarehouseActivityHeader_GT);
            UpdatePutBox;
        end;
    end;

    local procedure ScanContainerNo(Value_P: Text; var HasError_P: Boolean)
    begin
        StartProcess(Value_P, HasError_P);
    end;

    local procedure ScanEAN(Value_P: Text; var HasError_P: Boolean)
    begin
        StartProcess(Value_P, HasError_P);
    end;

    local procedure ScanBin(Value_P: Text; var HasError_P: Boolean)
    begin
        StartProcess(Value_P, HasError_P);
    end;

    local procedure StartProcess(Value_P: Text; var HasError_P: Boolean)
    begin
        MDEProcess_GTT."Scan Input" := Value_P;
        if not MDEPostDocuments_GC.Run(MDEProcess_GTT) then begin
            HasError_P := true;
            ErrorOption_G := ErrorOption_G::"Fehler in CU";

        end;
        CurrPage.Update;
        UpdatePutBox;
    end;

    local procedure FillLines()
    begin
        LastLine_G := StrSubstNo(LastLineLbl, MDEProcess_GTT."Picking Carriage No.", MDEProcess_GTT."Source Document No.", ScanQty_G, TotalQty_G);
    end;

    local procedure UpdateQuantities()
    begin
        MDEPickWhseMgt_GC.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader_GT, TotalQty_G, ScanQty_G);
    end;

    local procedure CheckAndUpdateClosePage()
    var
        Text001_L: Label 'Kommissionierung wirklich abschließen, es existieren noch Kommissionierzeilen.';
        CancelQst: Label 'Picking Closed,Break,Cancel';
        ErrorMsg: Label 'Cancel by User.';
        Selection_L: Integer;
    begin
        // beterna SFI 11.05.20
        //Wenn Kommissionierung beendet wird (und es noch Zeilen gibt dann Hinweise geben)
        //Bei Multi und Ein Aufträge muss auf dem Wagen "kommissionierung abgeschlossen" gesetzt werden
        //Was passiert mit den KOmmissionierzeilen? Die werden bei WA buchung, wenn WA gelöscht wird, auch gelöscht
        if WarehouseActivityHeader_GT."No." = '' then
            exit;
        if MDEPickWhseMgt_GC.CheckPickingComplete(WarehouseActivityHeader_GT) then
            exit;
        Selection_L := StrMenu(CancelQst, 1);

        case Selection_L of
            0:
                Error(ErrorMsg); //nichts gewählt
            1: //Komm Beenden
                begin
                    MDEPickWhseMgt_GC.ManuallyCompletePicking(MDEProcess_GTT);
                end;
            2: //Pause
                begin
                    //Page schließen, Prozess kann normal wieder aufgenommen werden!
                end;
            3:
                Error(ErrorMsg);//Abbruch

        end;
    end;

    local procedure NextSKU()
    begin
        MDEPickWhseMgt_GC.GetNextWarehouseActitvityLine(MDEProcess_GTT);
    end;
}

