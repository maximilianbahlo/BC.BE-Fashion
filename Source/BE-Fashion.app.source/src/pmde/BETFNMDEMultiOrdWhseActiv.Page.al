/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407701 "BET FN MDE Multi Ord WhseActiv"
{
    // TODO

    Caption = 'MDE Multi Order Whse. Activity';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Information';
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
            field("MDEProcess_GTT.Quantity"; TempMDEProcess_GTT.Quantity)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                ToolTip = 'Specifies the  Quantity in Process.';

                trigger OnAssistEdit()
                begin
                    SetScanFactor();
                end;

                trigger OnDrillDown()
                begin
                    SetScanFactor();
                end;
            }
            field(NextScanInformation; TempMDEProcess_GTT."Next Scan Information 1")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                StyleExpr = StyleNextEAN_G;
                ToolTip = 'Specifies the next element to scan';
            }
            field(NextItem; TempMDEProcess_GTT."Next Scan Information 2")
            {
                ApplicationArea = All;
                Caption = 'next Item';
                Editable = false;
                ToolTip = 'Specifies the next element to scan';
            }
            field(ItemDescription; TempMDEProcess_GTT."Next Scan Information 3")
            {
                ApplicationArea = All;
                Caption = 'Item Description';
                Editable = false;
                ToolTip = 'Specifies the next element to scan';
            }
            field(ColourContainerNo; TempMDEProcess_GTT."Next Container Pic. For Pick")
            {
                ApplicationArea = All;
                Caption = 'Colour Container No.';
                Editable = false;
                ToolTip = 'Specifies the colour of container, to add the item.';
            }
            field(NextScan; TempMDEProcess_GTT."Bin Code" + ' |  ' + TempMDEProcess_GTT.Barcode + ' |  ' + TempMDEProcess_GTT."Container No.")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                ToolTip = 'Specifies the last scanned element.';
            }
            field(LastScanText; TempMDEProcess_GTT."Last Scan Text")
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
                        if not MDEGeneralMgt_GC.SKUInformationShowBinsFromItemVariant(TempMDEProcess_GTT."Next Item No For Pick", TempMDEProcess_GTT."Next Variant For Pick") then begin    // beterna DS CW  18.06.18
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
                        Item_LT: Record Item;
                        MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                    begin
                        Item_LT.Get(TempMDEProcess_GTT."Next Item No For Pick");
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
                        PackageHeader_LT: Record "BET FN Package Header";
                        MDEPackages_LP: Page "BET FN MDE Packages";
                    begin
                        MDEPickWhseMgt_GC.ShowPackages('', TempMDEProcess_GTT."Source Document No.");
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
                        MDEPickWhseMgt_GC.ShowPackage(TempMDEProcess_GTT."Curr. Package to Pick in");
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
                        MDEPickWhseMgt_GC.ShowPackageDetails(TempMDEProcess_GTT."Curr. Package to Pick in");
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
                        MDEPickWhseMgt_GC.ShowWarehouseShipmentStatistic(TempMDEProcess_GTT."Whse. Shipment No.");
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
                        MDEPickWhseMgt_GC.ShowWarehouseShipmentStatistic(TempMDEProcess_GTT."Whse. Shipment No.");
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
                    NextSKU();
                end;
            }
            action(Fehlmenge)
            {
                ApplicationArea = All;
                Caption = 'Fehlmenge';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Current Item & Bin ist empty and confirm. Inventory would be set to zero. ';
                Image = UntrackedQuantity;

                trigger OnAction()
                var
                    MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
                begin
                    DeactivateScan_G := true;
                    TempMDEProcess_GTT."Is Stock Out" := true;
                    if not MDEPostDocuments_LC.Run(TempMDEProcess_GTT) then begin

                        ErrorOption_G := ErrorOption_G::"Fehler in CU";
                        ClearPutBox();
                        PlaySound(Enum::"BET ADD AudioType"::ErrorScan, '');
                        TempMDEProcess_GTT."Is Stock Out" := false;
                    end;
                    DeactivateScan_G := false;
                end;
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckAndUpdateClosePage();
    end;

    var
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        PickingCarriageHeader_GT: Record "BET FN Picking Carriage Header";
        WarehouseActivityHeader_GT: Record "Warehouse Activity Header";
        MDEMultiPickWhseMgt_GC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEPostDocuments_GC: Codeunit "BET FN MDE Post Documents";
        MDEPickWhseMgt_GC: Codeunit "BET FN MDE Pick Whse Mgt";
        ScannedValueIs_G: Option Error,"Whse.Document",Bin,EAN,Location,Quantity,Package,,"Picking Carriage","Container No.";
        ErrorOption_G: Option "Ungültiger Wert","Fehler in CU";
        DeactivateScan_G: Boolean;
        StyleNextEAN_G: Text;
        FromExternal_G: Boolean;
        LastLine_G: Text;
        ScanQty_G: Decimal;
        TotalQty_G: Decimal;
        ScanValueIsNotValidErr: Label 'The value %1 is not valid.', Comment = '%1';
        LastLineLbl: Label '%1 | %2 (%3 | %4)', Comment = '%1 %2 %3 %4';
        RecordBinLbl: Label 'Record Bin';
        PickingCarriageLbl: Label 'Picking Carriage';
        ScanRecordPickingCarriageLbl: Label 'Scan/Record Picking Carriage';

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Create();
        CurrPage.BETADDButton.Text(PickingCarriageLbl);
        CurrPage.BETADDButton.Width('100%');
        // Format(NodeID_G::GuidingButtonID)
    end;

    local procedure ValidateButton()
    begin
        if MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, '', 0) then begin
            MDEMultiPickWhseMgt_GC.InitMDEProcessFromMultiOrder(TempMDEProcess_GTT, PickingCarriageHeader_GT, WarehouseActivityHeader_GT);
            UpdatePutBox();
        end;

        UpdateQuantities();
        FillLines();
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        //wenn alles befüllt, dann direkt starte mit Container oder EAN
        if (TempMDEProcess_GTT."Source Document No." <> '') and (TempMDEProcess_GTT."Picking Carriage No." <> '') then begin
            CurrPage.BETADDScanField.Create();
            CurrPage.BETADDScanField.Title(RecordBinLbl);
            CurrPage.BETADDScanField.Disable();
            // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true

        end else begin
            CurrPage.BETADDScanField.Create();
            CurrPage.BETADDScanField.Title(ScanRecordPickingCarriageLbl);
            CurrPage.BETADDScanField.Disable();
            // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true
        end;
    end;

    local procedure ValidateScanField(Value: Text)
    var
        HasError_L: Boolean;
    begin
        // bei deaktiviertem Scanner kein Event
        if DeactivateScan_G then begin
            ClearPutBox();
            CurrPage.BETADDSoundHandler.Play(Enum::"BET ADD AudioType"::ErrorScan);
            exit;
        end;

        if (not DeactivateScan_G)/* and (EventName_P in ['change', 'keypress'])*/ then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;
                if not HasError_L then begin
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value);
                end;

                if not (ScannedValueIs_G in [ScannedValueIs_G::"Picking Carriage", ScannedValueIs_G::"Container No.", ScannedValueIs_G::EAN, ScannedValueIs_G::Bin]) then begin
                    HasError_L := true;
                    ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                end;

                if not HasError_L then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::"Picking Carriage":
                            ScanPickingCarriage(Value, HasError_L);
                        ScannedValueIs_G::Bin:
                            ScanBin(Value, HasError_L);
                        ScannedValueIs_G::"Container No.":
                            ScanContainerNo(Value, HasError_L);
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value, HasError_L);
                    end;
                end;
                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ScanValueIsNotValidErr, Value));
                end;
            end;
        end;

        UpdateQuantities();
        FillLines();
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETADDScanField.Title('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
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
        // if Activate_P then begin
        //     DeactivateScan_G := not Activate_P;
        //     CurrPage.Xpansion.UpdateElement(
        //       Format(NodeID_G::PutBoxID),
        //       'keypressevent',
        //       'false')
        // end else begin
        //     DeactivateScan_G := Activate_P;
        //     CurrPage.Xpansion.UpdateElement(
        //       Format(NodeID_G::PutBoxID),
        //       'keypressevent',
        //       'true');
        // end;
    end;

    local procedure UpdatePutBox()
    begin
        if TempMDEProcess_GTT."Picking Carriage No." = '' then begin
            CurrPage.BETADDScanField.Text('');
            CurrPage.BETADDScanField.Title('Scanne/Erfasse Waagennummer');
            CurrPage.BETADDScanField.Disable();
            // icon:keyboard,theme:default,keypressevent:true,scanActive:true');
        end else
            if TempMDEProcess_GTT."Bin Code" = '' then begin
                CurrPage.BETADDScanField.Text('');
                CurrPage.BETADDScanField.Title('Erfasse Stellplatz');
                CurrPage.BETADDScanField.Disable();
                // icon:keyboard,theme:default,keypressevent:true,scanActive:true');
            end else
                if TempMDEProcess_GTT.Barcode = '' then begin
                    CurrPage.BETADDScanField.Text('');
                    CurrPage.BETADDScanField.Title('Erfasse Barcode');
                    CurrPage.BETADDScanField.Disable();
                    // icon:keyboard,theme:default,keypressevent:true,scanActive:true');
                end else begin
                    CurrPage.BETADDScanField.Text('');
                    CurrPage.BETADDScanField.Title('Erfasse Behälternr.');
                    CurrPage.BETADDScanField.Disable();
                    // icon:keyboard,theme:default,keypressevent:true,scanActive:true');
                end;
    end;

    local procedure SetScanFactor()
    begin
        DeactivateScan_G := true;
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_GC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    procedure SetParameters(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20]; FromExternal_P: Boolean)
    begin
        FromExternal_G := FromExternal_P;
        WarehouseActivityHeader_GT.Get(WarehouseActivityHeader_GT.Type::Pick, WhseActivityNo_P);
        if WarehouseActivityHeader_GT."BET FN Picking Carriage No" <> '' then
            PickingCarriageHeader_GT.Get(WarehouseActivityHeader_GT."BET FN Picking Carriage No");
        //Notwendig? MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT,MDEProcess_GTT,WarehouseActivityHeader_GT."No.",3);
        MDEMultiPickWhseMgt_GC.InitMDEProcessFromMultiOrder(TempMDEProcess_GTT, PickingCarriageHeader_GT, WarehouseActivityHeader_GT);
        UpdateQuantities();
        FillLines();
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    var
        Bin_LT: Record Bin;
        MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
    begin

    end;

    #region Scan

    local procedure ScanPickingCarriage(Value_P: Text; var HasError_P: Boolean)
    begin
        if not MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, Value_P, 0) then
            HasError_P := true;
        if not HasError_P then begin
            MDEMultiPickWhseMgt_GC.InitMDEProcessFromMultiOrder(TempMDEProcess_GTT, PickingCarriageHeader_GT, WarehouseActivityHeader_GT);
            UpdatePutBox();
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
        TempMDEProcess_GTT."Scan Input" := Value_P;
        if not MDEPostDocuments_GC.Run(TempMDEProcess_GTT) then begin
            HasError_P := true;
            ErrorOption_G := ErrorOption_G::"Fehler in CU";

        end;
        CurrPage.Update();
        UpdatePutBox();
    end;

    local procedure FillLines()
    begin
        LastLine_G := StrSubstNo(LastLineLbl, TempMDEProcess_GTT."Picking Carriage No.", TempMDEProcess_GTT."Source Document No.", ScanQty_G, TotalQty_G);
    end;

    local procedure UpdateQuantities()
    begin
        MDEPickWhseMgt_GC.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader_GT, TotalQty_G, ScanQty_G);
    end;

    local procedure CheckAndUpdateClosePage()
    var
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
                    MDEPickWhseMgt_GC.ManuallyCompletePicking(TempMDEProcess_GTT);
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
        MDEPickWhseMgt_GC.GetNextWarehouseActitvityLine(TempMDEProcess_GTT);
    end;

    #endregion
}

