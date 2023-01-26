/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407679 "BET FN MDE Pick Whse Activity"
{
    // Storno nicht möglich --WA --> Stellplatz --> über freie Entnahme / Einlagerung lösbar.
    // 
    // Offen: Fehlmengen
    // beterna SFI 30.06.20 FN1426 Rechtschreibung

    Caption = 'MDE Pick Whse. Activity';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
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
            field("MDEProcess_GTT.Quantity"; TempBETFNMDEProcess.Quantity)
            {
                ApplicationArea = All;
                Caption = 'Quantity';
                DecimalPlaces = 0 : 2;
                Editable = false;
                ToolTip = 'Specifies the quantity for recording. Start with Quantity =1.';

                trigger OnAssistEdit()
                begin
                    SetScanFactor();
                end;

                trigger OnDrillDown()
                begin
                    SetScanFactor();
                end;
            }
            field("Next Scan (Bin | Quantity | EAN)"; TempBETFNMDEProcess."Next Bin Description For Pick" + ' | ' + Format(TempBETFNMDEProcess."Next Quantity For Pick") + 'x | ' + TempBETFNMDEProcess."Next EAN For Pick")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | Quantity | EAN)';
                Editable = false;
                ToolTip = 'Specifies the next value to scan.';
            }
            field(NextItemForPick; TempBETFNMDEProcess."Next Item Descr. For Pick")
            {
                ApplicationArea = All;
                Caption = 'Next Item';
                Editable = false;
                ToolTip = 'Specifies the next value to scan.';
            }
            field(LocationBin; WarehouseActivityHeader."Location Code" + ' | ' + TempBETFNMDEProcess."Bin Code")
            {
                ApplicationArea = All;
                Caption = 'Location | Bin';
                Editable = false;
                ToolTip = 'Specifies the current scan value.';
            }
            field(LastScanText; TempBETFNMDEProcess."Last Scan Text")
            {
                ApplicationArea = All;
                Caption = 'Last Scan (Bin | Quantity | EAN)';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
            field(LastLine_G; LastLine_G)
            {
                ApplicationArea = All;
                Caption = 'No. | Package';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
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
                    Tooltip = 'Bins';
                    Image = Bins;

                    trigger OnAction()
                    begin
                        if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Next Item No For Pick", TempBETFNMDEProcess."Next Variant For Pick") then    // beterna DS CW  18.06.18
                            BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText);
                    end;
                }
                action(Picture)
                {
                    ApplicationArea = All;
                    Caption = 'Picture';
                    Tooltip = 'Picture';
                    Image = Picture;

                    trigger OnAction()
                    var
                        Item: Record Item;
                        BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
                    begin
                        Item.Get(TempBETFNMDEProcess."Next Item No For Pick");
                        BETFNMDEPicturePreview.SetItem(Item);
                        BETFNMDEPicturePreview.RunModal();
                    end;
                }
            }
            group(Statistics)
            {
                Caption = 'Statistics';
                Image = Shipment;
                action(PStatistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&Pack. Statistic';
                    Tooltip = '&Pack. Statistic';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowPackage(TempBETFNMDEProcess."Curr. Package to Pick in");
                    end;
                }
                action("Package Statistic &Details")
                {
                    ApplicationArea = All;
                    Caption = 'Package Statistic &Details';
                    Tooltip = 'Package Statistic &Details';
                    Image = Statistics;
                    ShortCutKey = 'F6';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowPackageDetails(TempBETFNMDEProcess."Curr. Package to Pick in");
                    end;
                }
                action(Statistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic';
                    Tooltip = '&WS Statistic';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowWarehouseShipmentStatistic(TempBETFNMDEProcess."Whse. Shipment No.");
                    end;
                }
                action("&WS Statistic Details")
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic Details';
                    Tooltip = '&WS Statistic Details';
                    Image = Statistics;
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowWarehouseShipmentStatisticDetails(TempBETFNMDEProcess."Whse. Shipment No.");
                    end;
                }
            }
        }
        area(processing)
        {
            action("Close Package")
            {
                ApplicationArea = All;
                Caption = 'Close package';
                Tooltip = 'Close package';
                Image = Close;

                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.ClosePackage(TempBETFNMDEProcess);
                    UpdateXpansionControls();
                end;
            }
            action("Next SKU")
            {
                ApplicationArea = All;
                Caption = 'Next SKU';
                Tooltip = 'Next SKU';
                Image = NextRecord;

                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.GetNextWarehouseActitvityLine(TempBETFNMDEProcess);
                end;
            }
            action(Shortfall)
            {
                ApplicationArea = All;
                Caption = 'Shortfall';
                Tooltip = 'Shortfall';
                Image = UntrackedQuantity;

                trigger OnAction()
                var
                    MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
                begin
                    DeactivateScan_G := true;
                    TempBETFNMDEProcess."Is Stock Out" := true;
                    if not MDEPostDocuments_LC.Run(TempBETFNMDEProcess) then begin

                        ClearPutBox();
                        PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText());
                        TempBETFNMDEProcess."Is Stock Out" := false;
                    end;
                    DeactivateScan_G := false;
                end;
            }
            action("Warehouse Picks per Bin")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Picks per Bin';
                Tooltip = 'Warehouse Picks per Bin';
                Image = PickLines;

                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.ShowWhsePickperBin(TempBETFNMDEProcess);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Close Package_Promoted"; "Close Package")
                {
                }
                actionref("Next SKU_Promoted"; "Next SKU")
                {
                }
                actionref(Shortfall_Promoted; Shortfall)
                {
                }
                actionref("Warehouse Picks per Bin_Promoted"; "Warehouse Picks per Bin")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';

                actionref(PStatistic_N_Promoted; PStatistic_N)
                {
                }
                actionref("Package Statistic &Details_Promoted"; "Package Statistic &Details")
                {
                }
                actionref(Statistic_N_Promoted; Statistic_N)
                {
                }
                actionref("&WS Statistic Details_Promoted"; "&WS Statistic Details")
                {
                }
            }
            group(Category_Category4)
            {
                Caption = 'Information', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(ShowBinContent_Promoted; ShowBinContent)
                {
                }
                actionref(Picture_Promoted; Picture)
                {
                }
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckAndUpdateClosePage();
    end;

    protected var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        DeactivateScan_G: Boolean;
        FromExternal_G: Boolean;
        LastLine_G: Text;
        TotalQty_G: Decimal;
        ScanQty_G: Decimal;

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text(BETFNMDEPickWhseMgt.GetWhseActPickCaption());
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    var
        ErrorText: Text;
    begin
        BETFNMDEGeneralMgt.LookUpActivityHeader(WarehouseActivityHeader, TempBETFNMDEProcess, '', Enum::"BET FN Picking Type"::"Single Order"); //nur Singles anzeigen, Multi separat
        if not BETFNMDEPickWhseMgt.GetWarehouseActivityLine(WarehouseActivityHeader, WarehouseActivityLine, ErrorText) then begin
            PlaySound(Enum::"BET ADD AudioType"::Error, ErrorText);
            exit;
        end;

        BETFNMDEPickWhseMgt.InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");
        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();
        ClearPutBox();
        UpdateXpansionControls();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEPickWhseMgt.GetPutBoxLabelPickSingleOrder(TempBETFNMDEProcess));
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        ErrorText: Text;
    begin
        if (not DeactivateScan_G) then begin
            DeactivateScan_G := true;

            if not BETFNMDEPickWhseMgt.HandleScanFieldValidatePickWhseActivity(TempBETFNMDEProcess
                                                                              , WarehouseActivityHeader
                                                                              , WarehouseActivityLine
                                                                              , Value
                                                                              , ErrorText)
            then begin
                PlaySound(Enum::"BET ADD AudioType"::Error, ErrorText);
                exit;
            end;
            //FInish Kommissionierung
            FinishedPicking();
            BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
            FillLines();
            ClearPutBox();
            UpdateXpansionControls();
            DeactivateScan_G := false;
        end;
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Caption(BETFNMDEGeneralMgt.GetCancelLabel());
        CurrPage.BETADDToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    var
        CancelNotImplementedErr: Label 'Cancel not implemented yet. Use "MDE Free Take" or "MDE Free Putaway" instead.';
    begin
        Error(CancelNotImplementedErr);
        TempBETFNMDEProcess."Is Cancel" := not TempBETFNMDEProcess."Is Cancel";
        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();
        ClearPutBox();
        UpdateXpansionControls();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_LC.ShowErrorText(Message_P);
        end;
        CurrPage.BETFNScanField.Focus();
    end;


    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan_G := true;
        TempBETFNMDEProcess.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempBETFNMDEProcess.Quantity);
        DeactivateScan_G := false;
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure UpdateXpansionControls()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEPickWhseMgt.GetPutBoxLabelPickSingleOrder(TempBETFNMDEProcess));
        CurrPage.BETADDToggleSwitch.State(TempBETFNMDEProcess."Is Cancel");
        CurrPage.BETFNScanField.Focus();
    end;


    procedure SetParameters(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20]; FromExternal_P: Boolean)
    var
        ErrorText: Text;
    begin
        FromExternal_G := FromExternal_P;
        WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::Pick, WhseActivityNo_P);
        if not BETFNMDEPickWhseMgt.GetWarehouseActivityLine(WarehouseActivityHeader, WarehouseActivityLine, ErrorText) then
            Error(ErrorText);

        BETFNMDEGeneralMgt.LookUpActivityHeader(WarehouseActivityHeader, TempBETFNMDEProcess, WarehouseActivityHeader."No.", Enum::"BET FN Picking Type"::"Single Order");
        BETFNMDEPickWhseMgt.InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");
        //geht hier nicht UpdateInfo;
        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();
    end;

    local procedure FinishedPicking()
    begin
        if not TempBETFNMDEProcess."Picking Complete" then
            exit;

        Clear(WarehouseActivityHeader);
        Clear(WarehouseActivityLine);
        Clear(BETFNMDEScannedValue);
    end;

    local procedure FillLines()
    var
        LastLineCapLbl: Label '%1 (%3 | %4) | %2', Comment = '%1 %2 %3 %4';
    begin
        LastLine_G := StrSubstNo(LastLineCapLbl, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Curr. Package to Pick in", ScanQty_G, TotalQty_G);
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
        if WarehouseActivityHeader."No." = '' then
            exit;
        if BETFNMDEPickWhseMgt.CheckPickingComplete(WarehouseActivityHeader) then
            exit;
        Selection_L := StrMenu(CancelQst, 1);

        case Selection_L of
            0:
                Error(ErrorMsg); //nichts gewählt
            1: //Komm Beenden
                begin
                    BETFNMDEPickWhseMgt.ManuallyCompletePicking(TempBETFNMDEProcess);
                end;
            2: //Pause
                begin
                    //Page schließen, Prozess kann normal wieder aufgenommen werden!
                end;
            3:
                Error(ErrorMsg);//Abbruch

        end;
    end;

}

