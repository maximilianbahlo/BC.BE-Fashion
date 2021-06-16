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
            field("MDEProcess_GTT.Quantity"; TempMDEProcess_GTT.Quantity)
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
            field("Next Scan (Bin | Quantity | EAN)"; TempMDEProcess_GTT."Next Bin Description For Pick" + ' | ' + Format(TempMDEProcess_GTT."Next Quantity For Pick") + 'x | ' + TempMDEProcess_GTT."Next EAN For Pick")
            {
                ApplicationArea = All;
                Caption = 'Next Scan (Bin | Quantity | EAN)';
                Editable = false;
                ToolTip = 'Specifies the next value to scan.';
            }
            field(NextItemForPick; TempMDEProcess_GTT."Next Item Descr. For Pick")
            {
                ApplicationArea = All;
                Caption = 'Next Item';
                Editable = false;
                ToolTip = 'Specifies the next value to scan.';
            }
            field(LocationBin; WarehouseActivityHeader_GT."Location Code" + ' | ' + TempMDEProcess_GTT."Bin Code")
            {
                ApplicationArea = All;
                Caption = 'Location | Bin';
                Editable = false;
                ToolTip = 'Specifies the current scan value.';
            }
            field(LastScanText; TempMDEProcess_GTT."Last Scan Text")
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
                    Promoted = true;
                    PromotedCategory = Category4;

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
                    Tooltip = 'Picture';
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Category4;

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
                action(PStatistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&Pack. Statistic';
                    Tooltip = '&Pack. Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowPackage(TempMDEProcess_GTT."Curr. Package to Pick in");
                    end;
                }
                action("Package Statistic &Details")
                {
                    ApplicationArea = All;
                    Caption = 'Package Statistic &Details';
                    Tooltip = 'Package Statistic &Details';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ShortCutKey = 'F6';

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowPackageDetails(TempMDEProcess_GTT."Curr. Package to Pick in");
                    end;
                }
                action(Statistic_N)
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic';
                    Tooltip = '&WS Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehouseShipmentStatistic(TempMDEProcess_GTT."Whse. Shipment No.");
                    end;
                }
                action("&WS Statistic Details")
                {
                    ApplicationArea = All;
                    Caption = '&WS Statistic Details';
                    Tooltip = '&WS Statistic Details';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    begin
                        MDEPickWhseMgt_GC.ShowWarehouseShipmentStatisticDetails(TempMDEProcess_GTT."Whse. Shipment No.");
                    end;
                }
            }
        }
        area(processing)
        {
            action("Paket schließen")
            {
                ApplicationArea = All;
                Caption = 'Paket schließen';
                Tooltip = 'Paket schließen';
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    MDEPickWhseMgt_GC.ClosePackage(TempMDEProcess_GTT);
                    UpdatePutBoxID();
                end;
            }
            action("Next SKU")
            {
                ApplicationArea = All;
                Caption = 'Next SKU';
                Tooltip = 'Next SKU';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    NextSKU();
                end;
            }
            action(Fehlmenge)
            {
                ApplicationArea = All;
                Caption = 'Fehlmenge';
                Tooltip = 'Fehlmenge';
                Promoted = true;
                PromotedCategory = Process;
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
            action("Warehouse Picks per Bin")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Picks per Bin';
                Tooltip = 'Warehouse Picks per Bin';
                Image = PickLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    ShowWhsePickperBin(TempMDEProcess_GTT);
                end;
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CheckAndUpdateClosePage();
    end;

    var
        WarehouseActivityHeader_GT: Record "Warehouse Activity Header";
        WarehouseActivityLine_GT: Record "Warehouse Activity Line";
        TempMDEProcess_GTT: Record "BET FN MDE Process" temporary;
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEPickWhseMgt_GC: Codeunit "BET FN MDE Pick Whse Mgt";
        ScannedValueIs_G: Option Error,"Whse.Document",Bin,EAN,Location,Quantity,Package;
        ErrorOption_G: Option "Ungültiger Wert","Fehler in CU","Kein Paket";
        AwaitingPackage_G: Boolean;
        DeactivateScan_G: Boolean;
        FromExternal_G: Boolean;
        ValueNotValidMsg: Label 'The value %1 is no valid %2.', Comment = '%1 %2';
        MoreThanOneWhseDocMsg: Label 'Pickung Document %1 included more than one Whse. Documents.\Please, start the process with multi picking.', Comment = '%1';
        PackageCannotBeUsedMsg: Label 'Package assigned to Picking No. %1. This Package cannot be use for current picking.', Comment = '%1';
        PackageNumberExistsMsg: Label 'Package Number exists.';
        PackageNumberExistsAsArchiveMsg: Label 'Package Number exists as archive.';
        LastLine_G: Text;
        TotalQty_G: Decimal;
        ScanQty_G: Decimal;
        PickLbl: Label 'Picking';
        ScanLocationLbl: Label 'Scan/Record Location';
        ActivateCancelLbl: Label 'Cancel Activate/Cancel Deactivate';
        RegisterPackageLbl: Label 'Register Package';
        RecordBinLbl: Label 'Record Bin';
        RecordBarcodeLbl: Label 'Record Barcode';
        ScanRecordPickLbl: Label 'Scan/Record Picking';

    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Create();
        CurrPage.BETADDButton.Text(PickLbl);
        CurrPage.BETADDButton.Width('100%');
        // Format(NodeID_G::GuidingButtonID)
    end;

    local procedure ValidateButton()
    begin
        MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT, TempMDEProcess_GTT, '', 0); //nur Singles anzeigen, Multi separat
        GetWarehouseActivityLine();
        MDEPickWhseMgt_GC.InitMDEProcessFromPick(TempMDEProcess_GTT, WarehouseActivityHeader_GT, WarehouseActivityLine_GT."Whse. Document No.");
        AwaitingPackage_G := (TempMDEProcess_GTT."Curr. Package to Pick in" = '');
        UpdatePutBoxID();
        UpdateQuantities();
        FillLines();

        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        if FromExternal_G then begin
            if TempMDEProcess_GTT."Curr. Package to Pick in" = '' then begin
                CurrPage.BETADDScanField.Create();
                CurrPage.BETADDScanField.Title(RegisterPackageLbl);
                CurrPage.BETADDScanField.Disable();
                // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
            end else begin
                if TempMDEProcess_GTT."Bin Code" = '' then begin
                    CurrPage.BETADDScanField.Create();
                    CurrPage.BETADDScanField.Title(RecordBinLbl);
                    CurrPage.BETADDScanField.Disable();
                    // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
                end else begin
                    CurrPage.BETADDScanField.Create();
                    CurrPage.BETADDScanField.Title(RecordBarcodeLbl);
                    CurrPage.BETADDScanField.Disable();
                    // Format(NodeID_G::PutBoxID), icon:keyboard,theme:default,keypressevent:true,scanActive:true');
                end;
            end;
        end else begin
            CurrPage.BETADDScanField.Create();
            CurrPage.BETADDScanField.Title(ScanRecordPickLbl);
            CurrPage.BETADDScanField.Disable();
            // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
        end;
    end;

    local procedure ValidateScanField(Value: Text)
    var
        HasError_L: Boolean;
    begin
        if (not DeactivateScan_G)/* and (EventName_P in ['change', 'keypress'])*/ then begin
            if Value <> '' then begin
                HasError_L := StrLen(Value) > 20;

                if not HasError_L then
                    // 0 --> kein richtiger Code
                    // 1 --> Lageraktivität und WA
                    // 2 --> Stellplatz
                    // 3 --> EAN
                    // 4 --> Lagerort
                    // 5 --> Menge
                    // 6 --> Paket (wenn vorhanden)
                    // 7 --> Wareneingang
                    ScannedValueIs_G := MDEGeneralMgt_GC.WhatIsScanned(Value);

                AwaitingPackage_G := TempMDEProcess_GTT."Curr. Package to Pick in" = '';
                if not (ScannedValueIs_G in [ScannedValueIs_G::"Whse.Document", ScannedValueIs_G::Bin, ScannedValueIs_G::EAN, ScannedValueIs_G::Quantity, ScannedValueIs_G::Package]) then begin
                    if not AwaitingPackage_G then begin
                        HasError_L := true;
                        ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
                    end;
                end;

                //    IF NOT HasError_P THEN
                //      UpdatePutBoxID();

                if not HasError_L then begin
                    case ScannedValueIs_G of
                        ScannedValueIs_G::"Whse.Document":
                            ScanWhseDocument(Value, HasError_L);
                        ScannedValueIs_G::Quantity:
                            ScanQuantity(Value);
                        ScannedValueIs_G::Bin:
                            ScanBin(Value, HasError_L);
                        ScannedValueIs_G::EAN:
                            ScanEAN(Value, HasError_L);
                        ScannedValueIs_G::Package:
                            ScanPackage(TempMDEProcess_GTT, Value, HasError_L);
                        else begin
                                CheckAndCreateAwaitingPackage(TempMDEProcess_GTT, HasError_L, Value);//Paket muss angescannt werden (neu, oder vorhanden)?
                                if HasError_L then begin
                                    ClearPutBox();
                                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueNotValidMsg, Value, MDEPickWhseMgt_GC.GetWhseActPickCaption()));
                                end;
                            end;
                    end;
                end;

                //FInish Kommissionierung
                FinishedPicking(TempMDEProcess_GTT);

                if HasError_L then begin
                    ClearPutBox();
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueNotValidMsg, Value, MDEPickWhseMgt_GC.GetWhseActPickCaption()));
                end else begin
                    UpdatePutBoxID()
                end;

            end;
        end else begin
            PlaySound(Enum::"BET ADD AudioType"::Error, StrSubstNo(ValueNotValidMsg, Value, MDEPickWhseMgt_GC.GetWhseActPickCaption()));
        end;
        UpdateQuantities();
        FillLines();

        ClearPutBox();
    end;

    local procedure InitializeToggleSwitch()
    begin
        CurrPage.BETADDToggleSwitch.Create();
        CurrPage.BETADDToggleSwitch.Text('Storno Aktiviert/Storno Deaktiviert');
        // FORMAT(NodeID_G::ToggleSwitch)
    end;

    local procedure ValidateToggleSwitch(Value: Boolean)
    begin
        Error('Aktuell kein Storno möglich.\Prozess über freie Entnahme/Einlagerung möglich!');
        TempMDEProcess_GTT."Is Cancel" := not TempMDEProcess_GTT."Is Cancel";
        UpdateQuantities();
        FillLines();

        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        Text001_L: Label 'Invalid value scanned.';
        Text002_L: Label 'Package or Carrier necessary.';
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

        case ErrorOption_G of
            ErrorOption_G::"Ungültiger Wert":
                Message_P := Text001_L;
            ErrorOption_G::"Fehler in CU":
                Message_P := GetLastErrorText;
            ErrorOption_G::"Kein Paket":
                Message_P := Text002_L;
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
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::PutBoxID),
            //   'keypressevent',
            //   'false')
        end else begin
            DeactivateScan_G := Activate_P;
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::PutBoxID),
            //   'keypressevent',
            //   'true');
        end;
    end;

    local procedure SetScanFactor()
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        DeactivateScan_G := true;
        TempMDEProcess_GTT.Quantity := MDEGeneralMgt_LC.LookupNumpad(TempMDEProcess_GTT.Quantity);
        DeactivateScan_G := false;
    end;

    local procedure UpdatePutBoxID()
    begin
        if TempMDEProcess_GTT."Source Document No." = '' then begin
            CurrPage.BETADDScanField.Text('');
            CurrPage.BETADDScanField.Title('Scanne/Erfasse Kommissionierung');
            CurrPage.BETADDScanField.Disable();
            // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
        end else
            if TempMDEProcess_GTT."Curr. Package to Pick in" = '' then begin
                CurrPage.BETADDScanField.Text('');
                CurrPage.BETADDScanField.Title('Registriere Paket');
                CurrPage.BETADDScanField.Disable();
                // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
            end else begin
                if TempMDEProcess_GTT."Bin Code" = '' then begin
                    CurrPage.BETADDScanField.Text('');
                    CurrPage.BETADDScanField.Title('Erfasse Stellplatz');
                    CurrPage.BETADDScanField.Disable();
                    // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
                end else begin
                    CurrPage.BETADDScanField.Text('');
                    CurrPage.BETADDScanField.Title('Erfasse Barcode');
                    CurrPage.BETADDScanField.Disable();
                    // Format(NodeID_G::PutBoxID),icon:keyboard,theme:default,keypressevent:true,scanActive:true');
                end;
            end;
    end;


    procedure SetParameters(LocationCode_P: Code[10]; UserID_P: Code[50]; WhseActivityNo_P: Code[20]; FromExternal_P: Boolean)
    begin
        FromExternal_G := FromExternal_P;
        WarehouseActivityHeader_GT.Get(WarehouseActivityHeader_GT.Type::Pick, WhseActivityNo_P);
        GetWarehouseActivityLine();
        MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT, TempMDEProcess_GTT, WarehouseActivityHeader_GT."No.", 0);
        MDEPickWhseMgt_GC.InitMDEProcessFromPick(TempMDEProcess_GTT, WarehouseActivityHeader_GT, WarehouseActivityLine_GT."Whse. Document No.");
        //geht hier nicht UpdateInfo;
        UpdateQuantities();
        FillLines();
    end;

    local procedure GetWarehouseActivityLine()
    begin
        if WarehouseActivityHeader_GT."No." = '' then
            exit;
        if not MDEPickWhseMgt_GC.CheckOnlyOneWhseDocumentInWhseActHeader(WarehouseActivityHeader_GT) then
            Error(StrSubstNo(MoreThanOneWhseDocMsg, WarehouseActivityHeader_GT."No."));
        WarehouseActivityLine_GT.Reset();
        WarehouseActivityLine_GT.SetRange("Activity Type", WarehouseActivityHeader_GT.Type);
        WarehouseActivityLine_GT.SetRange("No.", WarehouseActivityHeader_GT."No.");
        WarehouseActivityLine_GT.SetRange("Action Type", WarehouseActivityLine_GT."Action Type"::Take);
        WarehouseActivityLine_GT.FindFirst();

        WarehouseActivityHeader_GT.TestField("BET FN Whse Document No", WarehouseActivityLine_GT."Whse. Document No.");//!für Einzelkommissionierung!!
    end;

    local procedure ChecksBeforeScanScanAsPackage(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; Value_P: Text; var HasError_P: Boolean): Boolean
    var
        Bin_LT: Record Bin;
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        EAN_LT: Record "BET FN EAN";
        Text001_L: Label 'Scan is a %1. Please scan a package number.', Comment = '%1';
    begin
        if StrLen(Value_P) <= MaxStrLen(Bin_LT.Code) then begin
            if Bin_LT.Get(WarehouseActivityHeader_GT."Location Code", Value_P) then begin
                Message(StrSubstNo(Text001_L, Bin_LT.TableCaption));
                HasError_P := true;
                exit;
            end;
        end;
        if WarehouseActivityHeader_LT.Get(WarehouseActivityHeader_LT.Type, Value_P) then begin
            Message(StrSubstNo(Text001_L, WarehouseActivityHeader_LT.TableCaption));
            HasError_P := true;
            exit;
        end;

        if WarehouseShipmentHeader_LT.Get(Value_P) then begin
            Message(StrSubstNo(Text001_L, WarehouseShipmentHeader_LT.TableCaption));
            HasError_P := true;
            exit;
        end;

        if EAN_LT.Get(Value_P) then begin
            Message(StrSubstNo(Text001_L, EAN_LT.TableCaption));
            HasError_P := true;
            exit;
        end;

        exit(true);
    end;

    local procedure CheckAndCreateAwaitingPackage(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; var HasError_P: Boolean; Value_P: Text)
    begin
        AwaitingPackage_G := (MDEProcess_PTT."Curr. Package to Pick in" = '');
        if AwaitingPackage_G then begin
            //Paket generieren??
            if ChecksBeforeScanScanAsPackage(MDEProcess_PTT, Value_P, HasError_P) then begin
                ScanUnknownValue(Value_P, HasError_P);
            end else begin
                HasError_P := true;
                ErrorOption_G := ErrorOption_G::"Ungültiger Wert";
            end;
        end;
    end;

    local procedure ShowWhsePickperBin(var MDEProcess_PT: Record "BET FN MDE Process" temporary)
    var
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
    begin
        MDEPickWhseMgt_LC.ShowWhsePickperBin(MDEProcess_PT);
        UpdatePutBoxID();
    end;

    local procedure FinishedPicking(var MDEProcess_PTT: Record "BET FN MDE Process" temporary)
    begin
        if not MDEProcess_PTT."Picking Complete" then
            exit;

        Clear(WarehouseActivityHeader_GT);
        Clear(WarehouseActivityLine_GT);
        Clear(AwaitingPackage_G);
        Clear(ScannedValueIs_G);
    end;

    local procedure StartNodeQuantityField(Value_P: Text)
    var
        DecimalBuffer_L: Decimal;
    begin
        exit;//;Aktuell nicht vorgesehen!
        // IF NOT EVALUATE(DecimalBuffer_L,Value_P) THEN
        //  ERROR(Text002_G);
        // MDEProcess_GTT.Quantity := DecimalBuffer_L;
        // CurrPage.Xpansion.Focus(FORMAT(NodeID_G::PutBoxID));
    end;

    local procedure "###Start Scan###"()
    begin
    end;

    local procedure ScanWhseDocument(Value_P: Text; var HasError_P: Boolean)
    begin
        if not MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT, TempMDEProcess_GTT, Value_P, 0) then
            HasError_P := true;
        if not HasError_P then
            MDEPickWhseMgt_GC.InitMDEProcessFromPick(TempMDEProcess_GTT, WarehouseActivityHeader_GT, WarehouseActivityLine_GT."Whse. Document No.");
    end;

    local procedure ScanQuantity(Value_P: Text)
    begin
        Evaluate(TempMDEProcess_GTT.Quantity, Value_P);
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
        MDEPostDocuments_LC: Codeunit "BET FN MDE Post Documents";
    begin
        if TempMDEProcess_GTT."Curr. Package to Pick in" = '' then begin
            HasError_P := true;
            ErrorOption_G := ErrorOption_G::"Kein Paket";
        end;

        if not HasError_P then begin
            TempMDEProcess_GTT."Scan Input" := Value_P;
            if not MDEPostDocuments_LC.Run(TempMDEProcess_GTT) then begin
                HasError_P := true;
                ErrorOption_G := ErrorOption_G::"Fehler in CU";
            end;
        end;

        if not TempMDEProcess_GTT."Is Cancel" then begin
            CurrPage.BETADDToggleSwitch.Text('Storno Aktiviert/Storno Deaktiviert');
            CurrPage.BETADDToggleSwitch.State(false);
            CurrPage.BETADDToggleSwitch.Enable();
            // FORMAT(NodeID_G::ToggleSwitch)
        end;
        UpdatePutBoxID();
    end;

    local procedure ScanPackage(var MDEProcess_PTT: Record "BET FN MDE Process" temporary; Value_P: Text; var HasError_P: Boolean): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        //Package, Aufnahme des Paketes
        //1. Wenn noch kein Logistikbeleg gescannt, aber mit Paket gestartet wird (Einstieg über Paket)
        //2. Gehört dieses Paket zum richtigen WA
        //3. Wenn ja, WA und Kommissionierung aktivieren, das in diese Paket gescant wird
        PackageHeader_LT.Get(Value_P);
        PackageHeader_LT.TestField("Warehouse Activity No.");
        PackageHeader_LT.TestField("Shipment No.");
        PackageHeader_LT.TestField(Status, PackageHeader_LT.Status::Open);
        TempMDEProcess_GTT."Curr. Package to Pick in" := '';


        //1.
        //wenn mit Paket start weiter gemacht werden soll, dann einfach  weiter..
        if WarehouseActivityHeader_GT."No." = '' then begin
            WarehouseActivityHeader_GT.Get(WarehouseActivityHeader_GT.Type::Pick, PackageHeader_LT."Warehouse Activity No.");
            GetWarehouseActivityLine();
            MDEGeneralMgt_GC.LookUpActivityHeader(WarehouseActivityHeader_GT, TempMDEProcess_GTT, WarehouseActivityHeader_GT."No.", 0);
            MDEPickWhseMgt_GC.InitMDEProcessFromPick(TempMDEProcess_GTT, WarehouseActivityHeader_GT, WarehouseActivityLine_GT."Whse. Document No.");
            UpdatePutBoxID();
        end;

        //2.
        if (WarehouseActivityHeader_GT."No." <> PackageHeader_LT."Warehouse Activity No.") and (WarehouseActivityHeader_GT."No." <> '') then begin
            HasError_P := true;
            Message(StrSubstNo(PackageCannotBeUsedMsg, PackageHeader_LT."Warehouse Activity No."));
            exit(false);
        end;

        //3.
        TempMDEProcess_GTT."Curr. Package to Pick in" := PackageHeader_LT."No.";
        exit(true);
    end;

    local procedure ScanUnknownValue(Value_P: Text; var HasError_P: Boolean): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
    begin
        //kann dann nur noch ein neues Paket sein
        //Längen Prüfung einbauen?
        if TempMDEProcess_GTT."Curr. Package to Pick in" = '' then begin
            if PackageHeader_LT.Get(Value_P) then begin
                HasError_P := true;
                Message(PackageNumberExistsMsg);
                exit(false);
            end;

            if PackageHeaderArchive_LT.Get(Value_P) then begin
                HasError_P := true;
                Message(PackageNumberExistsAsArchiveMsg);
                exit(false);
            end;

            TempMDEProcess_GTT."Curr. Package to Pick in" := MDEPickWhseMgt_GC.CreatePackageForWhseShipment(WarehouseActivityLine_GT."Whse. Document No.", WarehouseActivityLine_GT."No.", Value_P, '');
            AwaitingPackage_G := false;
            UpdatePutBoxID();
            exit(true);
        end else begin
            exit(false);
        end;
    end;

    local procedure FillLines()
    var
        LastLineCapLbl: Label '%1 (%3 | %4) | %2', Comment = '%1 %2 %3 %4';
    begin
        LastLine_G := StrSubstNo(LastLineCapLbl, WarehouseActivityHeader_GT."No.", TempMDEProcess_GTT."Curr. Package to Pick in", ScanQty_G, TotalQty_G);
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
}

