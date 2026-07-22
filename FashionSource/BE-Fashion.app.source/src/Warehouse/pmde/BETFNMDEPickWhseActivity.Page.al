/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407679 "BET FN MDE Pick Whse Activity"
{
    // Storno nicht möglich --WA --> Stellplatz --> über freie Entnahme / Einlagerung lösbar.
    // 
    // Offen: Fehlmengen

    Caption = 'MDE Pick Whse. Activity';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Item" = r,
        tabledata "Warehouse Activity Header" = r;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
            }
            usercontrol(BETADDButton; "BET ADD Button")
            {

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

                trigger OnReady()
                begin
                    InitializeScanField();
                end;

                trigger OnValidate(Value: Text)
                begin
                    ValidateScanField(CopyStr(Value, 1, 50));
                end;
            }
            usercontrol(BETADDToggleSwitch; "BET ADD ToggleSwitch")
            {

                trigger OnReady()
                begin
                    InitializeToggleSwitch();
                end;

                trigger OnValidate(Value: Boolean)
                begin
                    ValidateToggleSwitch();
                end;
            }
            field("MDEProcess_GTT.Quantity"; TempBETFNMDEProcess.Quantity)
            {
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
                Caption = 'Next Scan (Bin | Quantity | GTIN)';
                Editable = false;
                ToolTip = 'Specifies the next value to scan.';
            }
            field(NextItemForPick; TempBETFNMDEProcess."Next Item Descr. For Pick")
            {
                Caption = 'Next Item';
                Editable = false;
            }
            field(LocationBin; WarehouseActivityHeader."Location Code" + ' | ' + TempBETFNMDEProcess."Bin Code")
            {
                Caption = 'Location | Bin';
                Editable = false;
                ToolTip = 'Specifies the current scan value.';
            }
            field(LastScanText; TempBETFNMDEProcess."Last Scan Text")
            {
                Caption = 'Last Scan (Bin | Quantity | GTIN)';
                Editable = false;
            }
            field(LastLine_G; LastLine_G)
            {
                Caption = 'No. | Package';
                Editable = false;
                ToolTip = 'Specifies the last scan value.';
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Information)
            {
                Caption = 'Information';
                Image = Shipment;
                action(ShowBinContent)
                {
                    Caption = 'Bins';
                    ToolTip = 'Bins';
                    Image = Bins;

                    trigger OnAction()
                    begin
                        if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Next Item No For Pick", TempBETFNMDEProcess."Next Variant For Pick") then
                            BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
                    end;
                }
                action(Picture)
                {
                    Caption = 'Picture';
                    ToolTip = 'Picture';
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
                    Caption = 'Pack. Statistic';
                    ToolTip = 'Pack. Statistic';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowPackage(TempBETFNMDEProcess."Curr. Package to Pick in");
                    end;
                }
                action("Package Statistic &Details")
                {
                    Caption = 'Package Statistic Details';
                    ToolTip = 'Package Statistic Details';
                    Image = Statistics;
                    ShortcutKey = 'F6';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowPackageDetails(TempBETFNMDEProcess."Curr. Package to Pick in");
                    end;
                }
                action(Statistic_N)
                {
                    Caption = 'WS Statistic';
                    ToolTip = 'WS Statistic';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowWarehouseShipmentStatistic(TempBETFNMDEProcess."Whse. Shipment No.");
                    end;
                }
                action("&WS Statistic Details")
                {
                    Caption = 'WS Statistic Details';
                    ToolTip = 'WS Statistic Details';
                    Image = Statistics;
                    ShortcutKey = 'F7';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowWarehouseShipmentStatisticDetails(TempBETFNMDEProcess."Whse. Shipment No.");
                    end;
                }
            }
        }
        area(Processing)
        {
            action("Close Package")
            {
                Caption = 'Close package';
                ToolTip = 'Close package';
                Image = Close;

                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.ClosePackage(TempBETFNMDEProcess);
                    UpdateXpansionControls();
                end;
            }
            action("Next SKU")
            {
                Caption = 'Next SKU';
                ToolTip = 'Next SKU';
                Image = NextRecord;

                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.GetNextWarehouseActitvityLine(TempBETFNMDEProcess);
                end;
            }
            action(Shortfall)
            {
                Caption = 'Shortfall';
                ToolTip = 'Shortfall';
                Image = UntrackedQuantity;

                trigger OnAction()
                var
                    MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
                    Posted: Boolean;
                begin
                    DeactivateScan_G := true;
                    TempBETFNMDEProcess."Is Stock Out" := true;
                    if not MDEPostDocuments_LC.Run(TempBETFNMDEProcess) then begin
                        ClearPutBox();
                        PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText());
                        TempBETFNMDEProcess."Is Stock Out" := false;
                        Posted := false;
                    end else
                        Posted := true;

                    OnAfterShortfallAction(TempBETFNMDEProcess, Posted);
                    InitializeScanField();
                    DeactivateScan_G := false;
                end;
            }

            action("Warehouse Picks per Bin")
            {
                Caption = 'Warehouse Picks per Bin';
                ToolTip = 'Warehouse Picks per Bin';
                Image = PickLines;
                ObsoleteState = Pending;
                ObsoleteReason = 'Bug 49537 - Replaced by "Warehouse Picks per Bin 2".';
                ObsoleteTag = '28.3';
                Visible = false;
                trigger OnAction()
                begin
#pragma warning disable AL0432
                    BETFNMDEPickWhseMgt.ShowWhsePickperBin(TempBETFNMDEProcess);
#pragma warning restore AL0432
                end;
            }

            action("Warehouse Picks per Bin 2")
            {
                Caption = 'Warehouse Picks per Bin';
                ToolTip = 'Opens a list of all warehouse picks for the current bin.';
                Image = PickLines;
                trigger OnAction()
                begin
                    BETFNMDEPickWhseMgt.ShowWhsePicksPerBin(TempBETFNMDEProcess);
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
#pragma warning disable AL0432
                actionref("Warehouse Picks per Bin_Promoted"; "Warehouse Picks per Bin")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Bug 49537 - Replaced by "Warehouse Picks per Bin 2".';
                    ObsoleteTag = '28.3';
                    Visible = false;
                }
                actionref("Warehouse Picks per Bin 2_Promoted"; "Warehouse Picks per Bin 2")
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
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        DeactivateScan_G: Boolean;
        ScanQty_G: Decimal;
        TotalQty_G: Decimal;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        LastLine_G: Text;

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text(BETFNMDEPickWhseMgt.GetWhseActPickCaption());
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    var
        ErrorText: Text;
        RequestPageUpdate: Boolean;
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

        RequestPageUpdate := false;
        OnAfterValidateButtonLoadDocument(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, ScanQty_G, TotalQty_G, LastLine_G, DeactivateScan_G, RequestPageUpdate);
        if RequestPageUpdate then
            CurrPage.Update(false);
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETFNScanField.Caption(BETFNMDEPickWhseMgt.GetPutBoxLabelPickSingleOrder(TempBETFNMDEProcess));
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ValidateScanField(Value: Text[50])
    var
        ErrorText: Text;
        PreviousSrcDocNo: Code[20];
        RequestPageUpdate: Boolean;
    begin
        if (not DeactivateScan_G) then begin
            DeactivateScan_G := true;

            PreviousSrcDocNo := TempBETFNMDEProcess."Source Document No.";
            if not BETFNMDEPickWhseMgt.HandleScanFieldValidatePickWhseActivity(TempBETFNMDEProcess
                                                                              , WarehouseActivityHeader
                                                                              , WarehouseActivityLine
                                                                              , Value
                                                                              , ErrorText)
            then begin
                PlaySound(Enum::"BET ADD AudioType"::Error, ErrorText);
                exit;
            end else
                PlaySound(Enum::"BET ADD AudioType"::Success, '');

            //FInish Kommissionierung
            FinishedPicking();
            BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
            FillLines();
            ClearPutBox();
            UpdateXpansionControls();

            RequestPageUpdate := false;
            OnAfterValidateScanFieldStateUpdated(Value, PreviousSrcDocNo, TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, ScanQty_G, TotalQty_G, LastLine_G, RequestPageUpdate);
            if RequestPageUpdate then
                CurrPage.Update(false);

            DeactivateScan_G := false;
        end;
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Caption(BETFNMDEGeneralMgt.GetCancelLabel());
        CurrPage.BETADDToggleSwitch.Create();
    end;

    local procedure ValidateToggleSwitch()
    var
        CancelNotImplementedErr: Label 'Cancel not implemented yet. Use "MDE Free Take" or "MDE Free Putaway" instead.';
    begin
        Error(CancelNotImplementedErr);
        // TempBETFNMDEProcess."Is Cancel" := not TempBETFNMDEProcess."Is Cancel";
        // BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        // FillLines();
        // ClearPutBox();
        // UpdateXpansionControls();
    end;

    procedure CallClearPutBox()
    begin
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    procedure CallPlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        PlaySound(BETFNAudioType, Message_P);
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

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


    /// <summary>
    /// SetParameters.
    /// </summary>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="UserID_P">Code[50].</param>
    /// <param name="WhseActivityNo_P">Code[20].</param>
    /// <param name="FromExternal_P">Boolean.</param>
    procedure SetParameters(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20]; FromExternal_P: Boolean)
    var
        ErrorText: Text;
        ErrorInfo: ErrorInfo;
        RequestPageUpdate: Boolean;
    begin
        WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::Pick, WhseActivityNo_P);
        if not BETFNMDEPickWhseMgt.GetWarehouseActivityLine(WarehouseActivityHeader, WarehouseActivityLine, ErrorText) then begin
            ErrorInfo.Message(ErrorText);
            Error(ErrorInfo);
        end;

        BETFNMDEGeneralMgt.LookUpActivityHeader(WarehouseActivityHeader, TempBETFNMDEProcess, WarehouseActivityHeader."No.", Enum::"BET FN Picking Type"::"Single Order");
        BETFNMDEPickWhseMgt.InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");
        //geht hier nicht UpdateInfo;
        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();

        RequestPageUpdate := false;
        OnAfterSetParametersLoadDocument(LocationCode_P, UserID_P, WhseActivityNo_P, FromExternal_P, TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, ScanQty_G, TotalQty_G, LastLine_G, RequestPageUpdate);
        if RequestPageUpdate then
            CurrPage.Update(false);
    end;

    local procedure FinishedPicking()
    begin
        if not TempBETFNMDEProcess."Picking Complete" then
            exit;
        Clear(WarehouseActivityHeader);
        Clear(WarehouseActivityLine);
        Clear(BETFNMDEScannedValue);
        Clear(LastLine_G);
        Clear(TempBETFNMDEProcess);
        CurrPage.Close();
    end;

    local procedure FillLines()
    var
        LastLineCapLbl: Label '%1 (%3 | %4) | %2', Comment = '%1 %2 %3 %4';
    begin
        LastLine_G := StrSubstNo(LastLineCapLbl, WarehouseActivityHeader."No.", TempBETFNMDEProcess."Curr. Package to Pick in", ScanQty_G, TotalQty_G);
    end;

    local procedure CheckAndUpdateClosePage()
    var
        Selection_L: Integer;
        CancelQst: Label 'Picking Closed,Break,Cancel';
        ErrorMsg: Label 'Cancel by User.';
    begin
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
                BETFNMDEPickWhseMgt.ManuallyCompletePicking(TempBETFNMDEProcess);
            2: //Pause
                ;
            //Page schließen, Prozess kann normal wieder aufgenommen werden!
            3:
                Error(ErrorMsg);//Abbruch
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterShortfallAction(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Posted: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterValidateButtonLoadDocument(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var ScanQty: Decimal; var TotalQty: Decimal; var LastLine: Text; var DeactivateScan: Boolean; var RequestPageUpdate: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetParametersLoadDocument(LocationCode: Code[10]; UserID: Code[50]; WhseActivityNo: Code[20]; FromExternal: Boolean; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var ScanQty: Decimal; var TotalQty: Decimal; var LastLine: Text; var RequestPageUpdate: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterValidateScanFieldStateUpdated(Value: Text[50]; PreviousSrcDocNo: Code[20]; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var ScanQty: Decimal; var TotalQty: Decimal; var LastLine: Text; var RequestPageUpdate: Boolean)
    begin
    end;
}

