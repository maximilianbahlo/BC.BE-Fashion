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
            field("MDEProcess_GTT.Quantity"; TempBETFNMDEProcess.Quantity)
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
            field(NextScanInformation; TempBETFNMDEProcess."Next Scan Information 1")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                StyleExpr = StyleNextEAN_G;
                ToolTip = 'Specifies the next element to scan';
            }
            field(NextItem; TempBETFNMDEProcess."Next Scan Information 2")
            {
                ApplicationArea = All;
                Caption = 'next Item';
                Editable = false;
                ToolTip = 'Specifies the next element to scan';
            }
            field(ItemDescription; TempBETFNMDEProcess."Next Scan Information 3")
            {
                ApplicationArea = All;
                Caption = 'Item Description';
                Editable = false;
                ToolTip = 'Specifies the next element to scan';
            }
            field(ColourContainerNo; TempBETFNMDEProcess."Next Container Pic. For Pick")
            {
                ApplicationArea = All;
                Caption = 'Colour Container No.';
                Editable = false;
                ToolTip = 'Specifies the colour of container, to add the item.';
            }
            field(NextScan; TempBETFNMDEProcess."Bin Code" + ' |  ' + TempBETFNMDEProcess.Barcode + ' |  ' + TempBETFNMDEProcess."Container No.")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | EAN | Container |Quantity)';
                Editable = false;
                ToolTip = 'Specifies the last scanned element.';
            }
            field(LastScanText; TempBETFNMDEProcess."Last Scan Text")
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
                    ToolTip = 'Show the bin from the current barcode.';

                    trigger OnAction()
                    begin
                        if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Next Item No For Pick", TempBETFNMDEProcess."Next Variant For Pick") then begin    // beterna DS CW  18.06.18
                            BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText);
                        end;
                    end;
                }
                action(Picture)
                {
                    ApplicationArea = All;
                    Caption = 'Picture';
                    Image = Picture;
                    ToolTip = 'Show the picture from the current Item.';

                    trigger OnAction()
                    var
                        Item_LT: Record Item;
                        MDEPicturePreview_LP: Page "BET FN MDE Picture Preview";
                    begin
                        Item_LT.Get(TempBETFNMDEProcess."Next Item No For Pick");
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
                    ToolTip = 'Show all assigned Package (Container) there are in use.';

                    trigger OnAction()
                    var
                        PackageHeader_LT: Record "BET FN Package Header";
                        MDEPackages_LP: Page "BET FN MDE Packages";
                    begin
                        BETFNMDEPickWhseMgt.ShowPackages('', TempBETFNMDEProcess."Source Document No.");
                    end;
                }
                action(PStatistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&Pack. Statistic (current)';
                    Image = Statistics;
                    ToolTip = 'Show current statistic for current package.';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowPackage(TempBETFNMDEProcess."Curr. Package to Pick in");
                    end;
                }
                action("Package Statistic &Details (current)")
                {
                    ApplicationArea = All;
                    Caption = 'Package Statistic &Details (current)';
                    Image = Statistics;
                    ShortCutKey = 'F6';
                    ToolTip = 'Show current statistic incl. lines and quantities for current package.';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowPackageDetails(TempBETFNMDEProcess."Curr. Package to Pick in");
                    end;
                }
                action(Statistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic';
                    Image = Statistics;
                    ToolTip = 'Show current statistic from active Warhouse Shipment.';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowWarehouseShipmentStatistic(TempBETFNMDEProcess."Whse. Shipment No.");
                    end;
                }
                action("&WS Statistic Details")
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic Details';
                    Image = Statistics;
                    ShortCutKey = 'F7';
                    ToolTip = 'Show current statistic from active Warhouse Shipment incl. Lines (Item SKU)';

                    trigger OnAction()
                    begin
                        BETFNMDEPickWhseMgt.ShowWarehouseShipmentStatistic(TempBETFNMDEProcess."Whse. Shipment No.");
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
                ToolTip = 'Current Item & Bin ist empty and confirm. Inventory would be set to zero. ';
                Image = UntrackedQuantity;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22617 Pending removal - action will be replaced by new action Missing Quantity';
                ObsoleteTag = '21.3';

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
            action("Missing Quantity")
            {
                ApplicationArea = All;
                Caption = 'Missing Quantity';
                ToolTip = 'Current Item & Bin ist empty and confirm. Inventory would be set to zero. ';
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
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Next SKU_Promoted"; "Next SKU")
                {
                }
                actionref(Fehlmenge_Promoted; Fehlmenge)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22617 Pending removal - action will be replaced by new action Missing Quantity';
                    ObsoleteTag = '21.3';
                }
                actionref("Missing Quantity_Promoted"; "Missing Quantity")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';

                actionref(AllPStatistic_N_Promoted; AllPStatistic_N)
                {
                }
                actionref(PStatistic_N_Promoted; PStatistic_N)
                {
                }
                actionref("Package Statistic &Details (current)_Promoted"; "Package Statistic &Details (current)")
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

    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        BETFNMDEMultiPickWhseMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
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
        CurrPage.BETADDButton.Text(PickingCarriageLbl);
        CurrPage.BETADDButton.Width('100%');
    end;

    local procedure ValidateButton()
    begin
        if BETFNMDEMultiPickWhseMgt.LookupPickingCarriage(BETFNPickingCarriageHeader, '', 0) then begin
            BETFNMDEMultiPickWhseMgt.InitMDEProcessFromMultiOrder(TempBETFNMDEProcess, BETFNPickingCarriageHeader, WarehouseActivityHeader);
            UpdatePutBox();
        end;

        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        //wenn alles befüllt, dann direkt starte mit Container oder EAN
        if (TempBETFNMDEProcess."Source Document No." <> '') and (TempBETFNMDEProcess."Picking Carriage No." <> '') then begin
            CurrPage.BETFNScanField.Caption(RecordBinLbl);
        end else begin
            CurrPage.BETFNScanField.Caption(ScanRecordPickingCarriageLbl);
        end;
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;

    local procedure ValidateScanField(Value: Text)
    var
        ErrorText: Text;
    begin
        if not DeactivateScan_G then begin
            DeactivateScan_G := true;
            if not BETFNMDEMultiPickWhseMgt.HandleScanFieldValidatePickMultiOrder(TempBETFNMDEProcess, BETFNPickingCarriageHeader, WarehouseActivityHeader, Value, ErrorText) then begin
                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, ErrorText);
                exit;
            end else
                PlaySound(Enum::"BET ADD AudioType"::Success, '');
            DeactivateScan_G := false;
        end;

        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();
        UpdatePutBox();
        DeactivateScan_G := false;
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not BETFNMDEGeneralMgt.ShowErrorText(Message_P);
        end;
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure UpdatePutBox()
    begin
        CurrPage.BETFNScanField.Value('');
        CurrPage.BETFNScanField.Caption(BETFNMDEMultiPickWhseMgt.GetPutBoxLabelPickMulitOrder(TempBETFNMDEProcess));
        CurrPage.BETFNScanField.Enable();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure SetScanFactor()
    begin
        DeactivateScan_G := true;
        TempBETFNMDEProcess.Quantity := BETFNMDEGeneralMgt.LookupNumpad(TempBETFNMDEProcess.Quantity);
        DeactivateScan_G := false;
    end;

    procedure SetParameters(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20]; FromExternal_P: Boolean)
    begin
        FromExternal_G := FromExternal_P;
        WarehouseActivityHeader.Get(WarehouseActivityHeader.Type::Pick, WhseActivityNo_P);
        if WarehouseActivityHeader."BET FN Picking Carriage No" <> '' then
            BETFNPickingCarriageHeader.Get(WarehouseActivityHeader."BET FN Picking Carriage No");
        //Notwendig? MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT,MDEProcess_GTT,WarehouseActivityHeader_GT."No.",3);
        BETFNMDEMultiPickWhseMgt.InitMDEProcessFromMultiOrder(TempBETFNMDEProcess, BETFNPickingCarriageHeader, WarehouseActivityHeader);
        BETFNMDEPickWhseMgt.GetScanQuantitiesFromWarehouseActivity(WarehouseActivityHeader, TotalQty_G, ScanQty_G);
        FillLines();
    end;

    #region Scan

    local procedure FillLines()
    begin
        LastLine_G := StrSubstNo(LastLineLbl, TempBETFNMDEProcess."Picking Carriage No.", TempBETFNMDEProcess."Source Document No.", ScanQty_G, TotalQty_G);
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

    local procedure NextSKU()
    begin
        BETFNMDEPickWhseMgt.GetNextWarehouseActitvityLine(TempBETFNMDEProcess);
    end;

    #endregion
}

