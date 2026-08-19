/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407714 "BET FN Scnp Repack One ItemOrd"
{
    Caption = 'Scan Page Repack One Item Order';
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Colour" = r,
        tabledata "BET FN Package Header" = rm,
        tabledata "BET FN Package Line" = r,
        tabledata "BET FN Picking Carriage Header" = r,
        tabledata "BET FN Shipping Station" = r,
        tabledata "BET FN Shipping Unit" = r,
        tabledata "BET FN Sizes Total" = r,
        tabledata "Comment Line" = r,
        tabledata "Customer" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Warehouse Shipment Header" = r,
        tabledata "Warehouse Shipment Line" = r;

    layout
    {
        area(Content)
        {
            grid(Control5079240)
            {
                GridLayout = Columns;
                ShowCaption = false;
                group(Control5079239)
                {
                    ShowCaption = false;
                    field(Information_G; Information_G)
                    {
                        Caption = 'Item Advice';
                        ColumnSpan = 2;
                        Editable = false;
                        Importance = Promoted;
                        ShowCaption = false;
                        Style = Attention;
                        StyleExpr = true;
                        ToolTip = 'Specifies current proccess and the next scan steps.';
                    }
                    field(Information2_G; Information2_G)
                    {
                        Caption = 'Item Advice';
                        ColumnSpan = 2;
                        Editable = false;
                        Importance = Promoted;
                        ShowCaption = false;
                        Style = Attention;
                        StyleExpr = true;
                    }
                    field(Hint_G; Hint_G)
                    {
                        Caption = 'Hint';
                        Editable = false;
                        MultiLine = false;
                        ShowCaption = false;
                        ToolTip = 'Specifies current proccess and the next scan steps.';
                    }
                }
            }
            group(ScanFrame)
            {
                Caption = 'Scan Value';
                field(Input_G; Input_G)
                {
                    Caption = 'Input';
                    ToolTip = 'Specifies the current input field.';

                    trigger OnValidate()
                    begin
                        EvaluateInput();
                    end;
                }
            }
            grid(Container)
            {
                Caption = 'Container';
#pragma warning disable AW0009
                field("PickingCarriageLine_GT.Picture"; PickingCarriageLine_GT.Picture)
                {
#pragma warning restore AW0009
                    Caption = 'Containter Colour';
                    Editable = false;
                    ToolTip = 'Specifies current container colour.';
                }
            }
            group(InfoFrame)
            {
                Caption = 'Information';
                group("Shipping Station")
                {
                    Caption = 'Shipping Station';
                    Editable = false;
                    Visible = ShippingStationVisible;
                    field(ShippingStationCode; ShippingStationCode)
                    {
                        Caption = 'Shipping Station Code';
                        ToolTip = 'Specifies the Shipping Station Code.';
                        Editable = false;
                    }
                }
                group("Shipment Informations")
                {
                    Caption = 'Shipment Informations';
                    field(WhseShipmentNo; WarehouseShipmentHeader_GT."No.")
                    {
                        Caption = 'Whs. Shipment No.';
                        Editable = false;
                    }
                    field(CustomerNo; Customer_GT."No.")
                    {
                        Caption = 'Customer No.';
                        Editable = false;
                        ToolTip = 'Specifies Customer Name of the current Whse. Shipment.';
                    }
                    field("Customer_GT.Name"; Customer_GT.Name)
                    {
                        Caption = 'Customer Name';
                        Editable = false;
                        ToolTip = 'Specifies Customer Name of the current Whse. Shipment.';
                    }
                    field(QtyTotalToPack_G; QtyTotalToPack_G)
                    {
                        BlankZero = true;
                        Caption = 'Total Whs. Ship. to pick';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                        ToolTip = 'Specifies total quantity to pick.';
                    }
                }
                group("Ship-to Address")
                {
                    Caption = 'Ship-to Address';
                    field(ShipToName; WarehouseShipmentHeader_GT."BET FN Ship To Name")
                    {
                        Caption = 'Ship-to Name';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToName2; WarehouseShipmentHeader_GT."BET FN Ship To Name 2")
                    {
                        Caption = 'Ship-to Name 2';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToAddress; WarehouseShipmentHeader_GT."BET FN Ship To Address")
                    {
                        Caption = 'Ship-to Address';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToAddress2; WarehouseShipmentHeader_GT."BET FN Ship To Address 2")
                    {
                        Caption = 'Ship-to Address 2';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToPostCode; WarehouseShipmentHeader_GT."BET FN Ship To Posting Code")
                    {
                        Caption = 'Ship-to Post Code';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToCity; WarehouseShipmentHeader_GT."BET FN Ship To City")
                    {
                        Caption = 'Ship-to City';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToCounty; WarehouseShipmentHeader_GT."BET FN Ship To County")
                    {
                        Caption = 'Ship-to County';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                }
                group("Package Informations")
                {
                    Caption = 'Package Informations';
                    field("ShippingUnit_GT.Code"; ShippingUnit_GT.Code)
                    {
                        Caption = 'Package Type';
                        Editable = false;
                    }
                    field("ShippingUnit_GT.Description"; ShippingUnit_GT.Description)
                    {
                        Caption = 'Package Type Descr.';
                        Editable = false;
                    }
                    field(PackageNo; PackageHeader_GT."No.")
                    {
                        Caption = 'Package No.';
                        Editable = false;
                        ToolTip = 'Specifies the Package Number.';
                    }
                }
            }
            part(PackageLines; "BET FN Scan Package Lines")
            {
                Editable = false;
            }
        }
        area(FactBoxes)
        {
            part(CustShipCommentsFactBox; "BET FN Cust Pick Cmts FactB")
            {
                Visible = ShowCustShipComments_G;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        InitPackageFilter();
    end;

    trigger OnAfterGetRecord()
    begin
        InitPackageFilter();
    end;

    trigger OnOpenPage()
    begin
        InitOpenPage();
    end;

    trigger OnClosePage()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
    begin
        if BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            BETFNShpgStatFunction.ClosePageFunction();
    end;

    var
        BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup";
        Colour_GT: Record "BET FN Colour";
        ItemReference: Record "Item Reference";
        NewPackageHeaderG_GT: Record "BET FN Package Header";
        PackageHeader_GT: Record "BET FN Package Header";
        PackageLine_GT: Record "BET FN Package Line";
        PickingCarriageLine_GT: Record "BET FN Picking Carriage Line";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Size_GT: Record "BET FN Sizes Total";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        GeneralScanMgt_GC: Codeunit "BET FN General Scan Mgt";
        MDEMultiPickWhseMgt_GC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        ModeWeight_G: Boolean;
        ShowCustShipComments_G: Boolean;
        OpenPackage_G: Code[20];
        OpenShipment_G: Code[20];
        QtyTotalPacked_G: Decimal;
        QtyTotalToPack_G: Decimal;
        Multiplier_G: Integer;
        PackageCount_G: Integer;
        ShippingStationCode: Code[10];
        ShippingStationVisible: Boolean;
        ChooseNoPackageErr: Label 'No package selected';
        EanNotIncludeContainerErr: Label 'EAN %1 not included in Container %2.', Comment = '%1 %2';
        ExpectWeightMsg: Label 'Weight expected';
        FourPlaceHoldersErr: Label 'Field %1 in %2 %3 is not entered.', Comment = '%1 %2 %3';
        InvalidValueOnePlaceHolderErr: Label 'Invalid Value. %1', Comment = '%1';
        NoColourErr: Label 'Colour %1 not found', Comment = '%1';
        NoItemErr: Label 'Item %1 not found', Comment = '%1';
        NoPackageForContainerErr: Label 'For Containernr %1 dont found a package.', Comment = '%1';
        NoPackageForWhsShipmentErr: Label 'No packages available for Shipment %1', Comment = '%1';
        NoPackageScanErr: Label 'There was still no package scanned for Whse. Shipment %1.\Do you want to continue?', Comment = '%1';
        NoSizeErr: Label 'Size %1 not found', Comment = '%1';
        NotCompletlyScannedErr: Label 'The Whse. Shipment %1 has not been fully scanned.\\Remaining Qty.: %2\\Do you want to under deliver?', Comment = '%1 %2';
        NotReleasedErr: Label 'Shipment %1 is not released.', Comment = '%1';
        NotValiWeightErr: Label 'No valid weight: %1', Comment = '%1';
        PackageChooseMsg: Label 'Chosen package %1 manually', Comment = '%1';
        PackageNoExistsErr: Label 'Package %1 does not exist', Comment = '%1';
        PackageNoTypErr: Label 'Package %1 has no package type', Comment = '%1';
        PackagesWithoutWeightErr: Label 'There are %1 packets without weight.\Back to the scanning mask?', Comment = '%1';
        PackageTypNoExistsErr: Label 'Package type %1 does not exist', Comment = '%1';
        PickingCarriageIsEmptyMsg: Label 'Picking Carriage are empty. All piece are shipped.';
        QtyOverInWhsShipmentErr: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
        RepackContainerMsg: Label 'Repack Container to Package', MaxLength = 250;
        SaveWeightMsg: Label 'Weight %1 saved to package %2', Comment = '%1 %2';
        ScanAtFirstEANErr: Label 'Scan at first a EAN Code.';
        ScanAtFirstPackageTypeErr: Label 'At first scan package type or select package manually.';
        ScanAtFirstWhsShipmentErr: Label 'Scan at first a Whse. Shipment.';
        ScanContainerNoErr: Label 'Please, scan Containerno. ';
        ScannedContainerLbl: Label 'Container No. %1 scanned', Comment = '%1';
        ScannedPackageTypeLbl: Label 'Packagetype %1 scanned', Comment = '%1';
        ScannedValueTwoPlaceHolderMsg: Label 'Qty. %1 of item %2 scanned into package', Comment = '%1 %2';
        ScanSequenceLbl: Label '1. Scan Container / 2. Scan GTIN / 3. Scan Shipping Unit / 4. Scan Weight', MaxLength = 250;
        ScanSequenceWithShpgStatLbl: Label '0. Scan Shipping Station / 1. Scan Container / 2. Scan GTIN / 3. Scan Shipping Unit / 4. Scan Weight', MaxLength = 250;
        ShippingAgendMustbeFilledErr: Label 'Shipping Agend must be filled in Whse. Shipment %1.', Comment = '%1';
        SkipChoosePackageErr: Label 'Manual Package Choice aborted';
        WeightMsg: Label 'Enter the weight';
        WeightNotNegativeErr: Label 'The weight must not be negative';
        ErrorMsg_G: Text;
        Hint_G: Text;
        Input_G: Text;
        Information2_G: Text[250];
        Information_G: Text[250];

    local procedure InitOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        Information_G := RepackContainerMsg;
        if BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            Information2_G := ScanSequenceWithShpgStatLbl
        else
            Information2_G := ScanSequenceLbl;
        InitPackageFilter();

        BEWarehouseSetup_GT.Get();
        if BEWarehouseSetup_GT."Scan Code Weight" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_GT.FieldNo("Scan Code Weight"));

        Multiplier_G := 1;

        if OpenShipment_G <> '' then begin
            Input_G := OpenShipment_G;
            EvaluateInput();
        end;
        if OpenPackage_G <> '' then
            PackageLookUp(OpenPackage_G);

        OpenShipment_G := '';
        OpenPackage_G := '';
        CurrPage.Update(true);

        //Visibility of Shipping Station
        ShippingStationVisible := BETFNShpgStatFunction.SetShippingStationVisibility();
    end;

    local procedure InitPackageFilter()
    begin
        CurrPage.PackageLines.Page.SetPackageNoFilter('XXXyy');
    end;


    /// <summary>
    /// EvaluateInput.
    /// </summary>
    procedure EvaluateInput()
    var
        ItemReference2: Record "Item Reference";
        PackageHeader_LT: Record "BET FN Package Header";
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        ShippingStation: Record "BET FN Shipping Station";
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        PickingCarriageFunctions_LC: Codeunit "BET FN Picking Carriage Funcs";
        BETFNShpgStatFcts: Codeunit "BET FN Shpg Stat Function";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        IsHandled: Boolean;
        NewPackageNo_L: Code[20];
        Weight_L: Decimal;
        NoShippingStationTxt: Label 'No Shipping Station scanned, please scan Shipping Station first';
        UserAlreadyAssignedTxt: Label 'The current user is already assigned to shipping station %1. Please log out first.', Comment = '%1: ShippingStation.Code';
    begin
        //0. Versandplatz
        //1. Behälter (bleibt stehen)
        //2. EAN
        //3. Pakettyp
        //4. Gewicht --> WA direkt buchen

        ErrorMsg_G := '';
        Hint_G := '';
        if Input_G = '' then
            exit;

        if BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            if ShippingStationCode = '' then begin
                if StrLen(this.Input_G) <= MaxStrLen(ShippingStation.Code) then
                    if ShippingStation.Get(CopyStr(this.Input_G, 1, MaxStrLen(ShippingStation.Code))) then begin
                        if not BETFNShpgStatFcts.CheckShippingStation(Input_G) then begin
                            SetError(StrSubstNo(UserAlreadyAssignedTxt, BETFNShpgStatFcts.GetShippingStationCode()));
                            ClearValues(10);
                            exit;
                        end;
                        ShippingStationCode := BETFNShpgStatFcts.UpdateShippingStationValue(ShippingStation);
                        ClearValues(10);
                        BETFNShpgStatFcts.UpdatePrinterSelection(ShippingStationCode);
                        exit;
                    end else begin
                        SetError(NoShippingStationTxt);
                        ClearValues(10);
                        exit;
                    end;
            end else
                if StrLen(this.Input_G) <= MaxStrLen(ShippingStation.Code) then
                    if ShippingStation.Get(CopyStr(this.Input_G, 1, MaxStrLen(ShippingStation.Code))) then begin
                        if not BETFNShpgStatFcts.CheckShippingStation(Input_G) then
                            SetError(StrSubstNo(UserAlreadyAssignedTxt, BETFNShpgStatFcts.GetShippingStationCode()));
                        ClearValues(10);
                        exit;
                    end;

        if StrLen(Input_G) <= MaxStrLen(BEWarehouseSetup_GT."Scan Code Weight") then
            if Input_G = BEWarehouseSetup_GT."Scan Code Weight" then begin                  // Modus Gewicht
                if CheckStep(3, Input_G) then begin
                    ModeWeight_G := true;
                    Hint_G := ExpectWeightMsg;
                    ClearValues(3);
                    exit;
                end else
                    ClearValues(2);
                exit;
            end;

        //1. Behälter
        if StrLen(Input_G) <= MaxStrLen(PickingCarriageLine_LT.Barcode) then
            if MDEMultiPickWhseMgt_LC.FindContainerNoFromBarCode(PickingCarriageLine_LT, Input_G) then begin

                PickingCarriageHeader_LT.Get(PickingCarriageLine_LT."Document No.");

                if PickingCarriageHeader_LT.Status = PickingCarriageHeader_LT.Status::"Picking Complete" then
                    PickingCarriageFunctions_LC.HandoverPackPickingCarriage(PickingCarriageHeader_LT);
                PickingCarriageHeader_LT.TestField(Status, PickingCarriageHeader_LT.Status::Pack);
                PickingCarriageHeader_LT.TestField(Type, PickingCarriageHeader_LT.Type::"One Item Order");
                PickingCarriageLine_GT := PickingCarriageLine_LT;
                PickingCarriageLine_GT.CalcFields(Picture);

                if not PackageHeader_GT.Get(PickingCarriageLine_LT.Barcode) then begin
                    SetError(StrSubstNo(NoPackageForContainerErr, PickingCarriageLine_LT.Barcode));
                    ClearValues(0);
                    exit;
                end;

                CurrPage.PackageLines.Page.SetPackageNoFilter(PackageHeader_GT."No.");
                ClearValues(9); // --> nur Input
                Hint_G := StrSubstNo(ScannedContainerLbl, PickingCarriageLine_GT.Barcode);
                OnAfterScanPickingCarriage(Hint_G, PickingCarriageHeader_LT, PickingCarriageLine_LT);
                exit;
            end;

        //2. EAN
        if StrLen(Input_G) <= 20 then begin
            ItemReference2.Reset();
            ItemReference2.BETFNSetGTINReferenceTypeFilter();
            ItemReference2.SetRange("Reference No.", Input_G);

            if ItemReference2.FindFirst() then begin                                      // EAN
                if CheckStep(3, Input_G) then begin
                    if not GetItem(ItemReference2."Item No.") then begin
                        ClearValues(2);
                        exit;
                    end;

                    if not GetColour(ItemReference2."BET FN Colour") then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not Get_Size(ItemReference2."BET FN Size") then begin
                        ClearValues(2);
                        exit;
                    end;

                    //Ermittlung WA Zeile aus Paketzeile über EAN
                    if not GetWhsShipmentLineFromPackageLine(ItemReference2, PackageHeader_GT) then begin
                        ClearValues(2);
                        exit;
                    end;

                    if not CheckShippingAgent() then begin
                        ClearValues(1);
                        exit;
                    end;
                    ItemReference := ItemReference2;
                    Hint_G := StrSubstNo(ScannedValueTwoPlaceHolderMsg, Multiplier_G, Item_GT."No.");
                    UpdateQuantities();
                    ClearValues(3);
                    OnAfterScanGTIN(Hint_G, ItemReference2, PackageHeader_GT, WarehouseShipmentHeader_GT);
                end else
                    ClearValues(2);
                exit;
            end;
        end;

        //3. Pakettyp
        if StrLen(Input_G) <= MaxStrLen(ShippingUnit_LT.Code) then
            if ShippingUnit_LT.Get(CopyStr(Input_G, 1, MaxStrLen(ShippingUnit_LT.Code))) then     // Pakettyp
                                                                                                  //Behälter muss als 1. gescannt werden
                if CheckStep(2, Input_G) then begin

                    ShippingUnit_GT := ShippingUnit_LT;
                    ClearValues(9); // alles
                    Hint_G := StrSubstNo(ScannedPackageTypeLbl, ShippingUnit_GT.Code);
                    OnAfterScanShippingUnitsGTIN(Hint_G, ItemReference, PackageHeader_GT, WarehouseShipmentHeader_GT, PickingCarriageLine_GT);
                    exit;
                end else
                    ClearValues(0);//alles;

        //4. Gewicht
        if ModeWeight_G then
            if Evaluate(Weight_L, Input_G) then begin                               // Gewicht
                if CheckStep(4, Input_G) then begin
                    if not CheckWeight(Weight_L) then begin
                        ClearValues(3);
                        exit;
                    end;

                    //Umpacken eines Zeile (=1 WA)
                    NewPackageNo_L := MDEMultiPickWhseMgt_GC.RePackContainer(PackageHeader_GT."No.", ShippingUnit_GT.Code, WarehouseShipmentHeader_GT."No.");
                    NewPackageHeaderG_GT.Get(NewPackageNo_L);

                    NewPackageHeaderG_GT.Validate(Weight, Weight_L);
                    NewPackageHeaderG_GT.Modify();

                    //nach Umpacken nochmal prüfen ob Mengen passen
                    if not CheckWhseShipQty(WarehouseShipmentHeader_GT) then begin
                        ClearValues(2);
                        exit;
                    end;
                    Commit(); // persist the repack changes before printing the package documents
                    case Customer_GT."BET FN Package List" of
                        Customer_GT."BET FN Package List"::Label:                              // auf Etikett
                            begin
                                PackageHeader_LT := NewPackageHeaderG_GT;
                                PackageHeader_LT.SetRecFilter();
                                IsHandled := false;
                                OnEvaluateInputPrintPackageContentLabel(PackageHeader_LT, IsHandled);
                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content Label", false, false, PackageHeader_LT);
                            end;

                        Customer_GT."BET FN Package List"::Document:                         //Auf Papier
                            begin
                                PackageHeader_LT := NewPackageHeaderG_GT;
                                PackageHeader_LT.SetRecFilter();

                                IsHandled := false;
                                OnEvaluateInputPrintPackageContentListDocument(PackageHeader_LT, IsHandled);
                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
                            end;

                        Customer_GT."BET FN Package List"::"Label and Document":
                            begin
                                PackageHeader_LT := NewPackageHeaderG_GT;
                                PackageHeader_LT.SetRecFilter();
                                Report.RunModal(Report::"BET FN Package Content Label", true, false, PackageHeader_LT);

                                Clear(PackageHeader_LT);
                                PackageHeader_LT := NewPackageHeaderG_GT;
                                PackageHeader_LT.SetRecFilter();

                                IsHandled := false;
                                OnEvaluateInputPrintPackageContentListLabelAndDocument(PackageHeader_LT, IsHandled);

                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
                            end;
                    end;

                    //Versandaukfleber (UPS etc.)
                    IsHandled := false;
#pragma warning disable AL0432
                    OnBeforePrintShippingAgentLabel(NewPackageHeaderG_GT, IsHandled);
#pragma warning restore AL0432
                    if not IsHandled then
                        PackageHeader_LT.PrintShippingAgentLabel(NewPackageHeaderG_GT, true);

                    Hint_G := StrSubstNo(SaveWeightMsg, Weight_L, NewPackageHeaderG_GT."No.");
                    //WA Direkt buchen
                    DirectShipmentPosting();

                    //Meldung wenn Wagen leer
                    MessageIfPickingCarriageIsEmpty();

                    ClearValues(4);

                    exit;
                end else
                    ClearValues(3);
                exit;
            end else begin
                SetError(StrSubstNo(NotValiWeightErr, Input_G));
                ClearValues(3);
                exit;
            end;

        ClearValues(5);                                                          // ungültiger Wert
    end;


    /// <summary>
    /// PackageLookUp.
    /// </summary>
    /// <param name="OpenThisPackage_P">Code[20].</param>
    procedure PackageLookUp(OpenThisPackage_P: Code[20])
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        ErrorMsg_G := '';
        Hint_G := '';
        Input_G := '';

        if WarehouseShipmentHeader_GT."No." = '' then begin
            SetError(ScanAtFirstWhsShipmentErr);
            exit;
        end;

        if CheckStep(2, '') then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.FilterGroup(10);
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageHeader_LT.FilterGroup(0);
            if OpenThisPackage_P <> '' then
                PackageHeader_LT.SetRange("No.", OpenThisPackage_P);
            if PackageHeader_LT.IsEmpty() then begin
                SetError(StrSubstNo(NoPackageForWhsShipmentErr, WarehouseShipmentHeader_GT."No."));
                ClearValues(1);
                exit;
            end;
            if PackageHeader_LT.Count() > 1 then begin
                if Page.RunModal(0, PackageHeader_LT) <> Action::LookupOK then begin
                    SetError(SkipChoosePackageErr);
                    ClearValues(1);
                    exit;
                end;
            end else
                PackageHeader_LT.FindFirst();
            if not PackageHeader_GT.Get(PackageHeader_LT."No.") then begin
                SetError(StrSubstNo(PackageNoExistsErr, PackageHeader_LT."No."));
                ClearValues(1);
                exit;
            end;
            if PackageHeader_GT."Shipping Unit" = '' then begin
                SetError(StrSubstNo(PackageNoTypErr, PackageHeader_GT."No."));
                ClearValues(1);
                exit;
            end;
            if not ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit") then begin
                SetError(StrSubstNo(PackageTypNoExistsErr, PackageHeader_GT."Shipping Unit"));
                ClearValues(1);
                exit;
            end;
            PackageHeader_GT.CalcFields(Quantity);
            Hint_G := StrSubstNo(PackageChooseMsg, PackageHeader_GT."No.");
            ClearValues(2);
        end else
            ClearValues(1);
    end;

    local procedure SetError(ErrorMsg_P: Text)
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ErrorMsg_G := ErrorMsg_P;

        while not ConfirmManagement.GetResponse(ErrorMsg_G, false) do;
    end;


    /// <summary>
    /// CheckStep.
    /// </summary>
    /// <param name="Step_P">Integer.</param>
    /// <param name="Input_P">Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckStep(Step_P: Integer; Input_P: Text): Boolean
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        case Step_P of
            1: // Warenausgang
                begin
                    WarehouseShipmentHeader_LT.Get(CopyStr(Input_P, 1, MaxStrLen(WarehouseShipmentHeader_LT."No.")));
                    if WarehouseShipmentHeader_LT.Status <> WarehouseShipmentHeader_LT.Status::Released then begin
                        SetError(StrSubstNo(NotReleasedErr, WarehouseShipmentHeader_LT."No."));
                        exit(false);
                    end;
                    if not CheckWhseShipAddr(WarehouseShipmentHeader_LT) then
                        exit(false);
                    if not CheckWhseShipQty(WarehouseShipmentHeader_LT) then
                        exit(false);
                end;
            2: // Kartontyp
                begin
                    //Behälter muss gescannt sein
                    if PickingCarriageLine_GT."Document No." = '' then begin
                        SetError(ScanContainerNoErr);
                        exit;
                    end;
                    if ItemReference."Reference No." = '' then begin
                        SetError(ScanAtFirstEANErr);
                        exit;
                    end;
                    if not CheckWhseShipment() then
                        exit(false);
                end;
            3: // EAN
                //Behälter muss gescannt sein
                if PickingCarriageLine_GT."Document No." = '' then begin
                    SetError(ScanContainerNoErr);
                    exit;
                end;
            //WA wird über EAN Scan und Paket ermittelt, da N WAs drin stecken
            //      if not CheckWhseShipment then
            //        exit(false);
            //      if not CheckPackageType then
            //        exit(false);
            //      if not CheckPackage then
            //        exit(false);
            4: // Gewicht
                begin
                    if ItemReference."Reference No." = '' then begin
                        SetError(ScanAtFirstEANErr);
                        exit;
                    end;

                    if not CheckWhseShipment() then
                        exit(false);
                    if not CheckPackageType() then
                        exit(false);
                    if not CheckPackage() then
                        exit(false);
                end;
            else
                exit(true);
        end;
        exit(true);
    end;


    /// <summary>
    /// CheckWeight.
    /// </summary>
    /// <param name="Weight_P">Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckWeight(Weight_P: Decimal): Boolean
    var
        IsValid: Boolean;
        ErrorTxt: Text;
    begin
        if Weight_P < 0 then begin
            SetError(WeightNotNegativeErr);
            exit(false);
        end;
        if Weight_P = 0 then begin
            SetError(WeightMsg);
            exit(false);
        end;
        IsValid := true;
        OnBeforeFinishCheckWeight(Weight_P, Input_G, IsValid, ErrorTxt);
        if not IsValid then begin
            SetError(ErrorTxt);
            exit(false);
        end;
        exit(true);
    end;


    /// <summary>
    /// CheckWhseShipment.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckWhseShipment(): Boolean
    begin
        if WarehouseShipmentHeader_GT."No." = '' then begin
            SetError(ScanAtFirstWhsShipmentErr);
            exit(false);
        end;
        if not CheckWhseShipQty(WarehouseShipmentHeader_GT) then
            exit(false);
        exit(true);
    end;

    local procedure CheckWhseShipQty(var WhseShipHeader_PT: Record "Warehouse Shipment Header"): Boolean
    begin
        WhseShipHeader_PT.CalcFields("BET FN Total Quantity", "BET FN Quantity In Package");
        if (WhseShipHeader_PT."BET FN Quantity In Package") > WhseShipHeader_PT."BET FN Total Quantity" then
            SetError(StrSubstNo(QtyOverInWhsShipmentErr, WhseShipHeader_PT."No."));
        exit((WhseShipHeader_PT."BET FN Quantity In Package") <= WhseShipHeader_PT."BET FN Total Quantity");
    end;


    /// <summary>
    /// CheckWhseShipAddr.
    /// </summary>
    /// <param name="WhseShipHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckWhseShipAddr(var WhseShipHeader_PT: Record "Warehouse Shipment Header"): Boolean
    begin
        // Adressprüfung
        if WhseShipHeader_PT."BET FN Ship To Name" = '' then begin
            SetError(StrSubstNo(FourPlaceHoldersErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Name"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Address" = '' then begin
            SetError(StrSubstNo(FourPlaceHoldersErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Address"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To City" = '' then begin
            SetError(StrSubstNo(FourPlaceHoldersErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To City"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Posting Code" = '' then begin
            SetError(StrSubstNo(FourPlaceHoldersErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Posting Code"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Cntry Rgn Code" = '' then begin
            SetError(StrSubstNo(FourPlaceHoldersErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Cntry Rgn Code"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;

        exit(true);
    end;


    /// <summary>
    /// CheckPackageType.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckPackageType(): Boolean
    begin
        if ShippingUnit_GT.Code = '' then begin
            SetError(ScanAtFirstPackageTypeErr);
            exit(false);
        end;
        exit(true);
    end;


    /// <summary>
    /// CheckPackage.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckPackage(): Boolean
    begin
        if PackageHeader_GT."No." = '' then begin
            SetError(ChooseNoPackageErr);
            exit(false);
        end;
        if not PackageHeader_GT.Get(PackageHeader_GT."No.") then begin
            SetError(StrSubstNo(PackageNoExistsErr, PackageHeader_GT."No."));
            ClearValues(1);
            exit(false);
        end else
            PackageHeader_GT.CalcFields(Quantity);
        exit(true);
    end;

    local procedure CheckShippingAgent(): Boolean
    begin
        if WarehouseShipmentHeader_GT."No." = '' then
            exit(false);

        if WarehouseShipmentHeader_GT."Shipping Agent Code" = '' then begin
            SetError(StrSubstNo(ShippingAgendMustbeFilledErr, WarehouseShipmentHeader_GT."No."));
            exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// GetCustomer.
    /// </summary>
    procedure GetCustomer()
    var
        CommentLine_LT: Record "Comment Line";
        CustNo_L: Code[20];
        CustFromCompany_L: Text[30];
    begin
        GeneralScanMgt_GC.GetCustNoForWhsShip(WarehouseShipmentHeader_GT, CustNo_L, CustFromCompany_L);
        Clear(Customer_GT);
        Customer_GT.ChangeCompany(CustFromCompany_L);
        if not Customer_GT.Get(CustNo_L) then begin
            Clear(Customer_GT);
            CurrPage.CustShipCommentsFactBox.Page.SetCustomerFilter('');
            ShowCustShipComments_G := false;
        end else begin
            CurrPage.CustShipCommentsFactBox.Page.SetCustomerFilter(Customer_GT."No.");

            CommentLine_LT.Reset();
            CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::Customer);
            CommentLine_LT.SetRange("No.", Customer_GT."No.");
            CommentLine_LT.SetRange("BET FN Picking Document", true);
            ShowCustShipComments_G := not CommentLine_LT.IsEmpty();
        end;
    end;


    /// <summary>
    /// GetItem.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItem(ItemNo_P: Code[20]): Boolean
    begin
        if not Item_GT.Get(ItemNo_P) then begin
            SetError(StrSubstNo(NoItemErr, ItemNo_P));
            ClearValues(2);
            exit(false);
        end;
        exit(true);
    end;


    /// <summary>
    /// GetColour.
    /// </summary>
    /// <param name="Colour_P">Code[35].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetColour(Colour_P: Code[35]): Boolean
    begin
        if not Colour_GT.Get(Colour_P) then begin
            SetError(StrSubstNo(NoColourErr, Colour_P));
            ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;


    /// <summary>
    /// GetSize.
    /// </summary>
    /// <param name="Size_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('replaced with Get_Size(Size_P:Code[10])', '26.3')]
    procedure GetSize(Size_P: Code[20]): Boolean
    begin
        if not Size_GT.Get(Size_P) then begin
            SetError(StrSubstNo(NoSizeErr, Size_P));
            ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;

    /// <summary>
    /// GetSize.
    /// </summary>
    /// <param name="Size_P">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure Get_Size(Size_P: Code[10]): Boolean
    begin
        if not Size_GT.Get(Size_P) then begin
            SetError(StrSubstNo(NoSizeErr, Size_P));
            ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;

    local procedure GetWhsShipmentLineFromPackageLine(ItemReference2: Record "Item Reference"; PackageHeader_PT: Record "BET FN Package Header"): Boolean
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        PackageLine_LT.SetRange("GTIN Code", ItemReference2."Reference No.");
        if not PackageLine_LT.FindFirst() then begin
            SetError(StrSubstNo(EanNotIncludeContainerErr, ItemReference2."Reference No.", PackageHeader_PT."No."));
            exit(false);
        end;

        PackageLine_GT := PackageLine_LT;

        WarehouseShipmentHeader_LT.Get(PackageLine_LT."Shipment No."); // Warenausgang
        WarehouseShipmentHeader_GT := WarehouseShipmentHeader_LT;

        GetCustomer();
        UpdateQuantities();

        exit(true);
    end;

    local procedure ClearValues(Step_P: Integer)
    begin
        case Step_P of
            0: // alles
                begin
                    Clear(WarehouseShipmentHeader_GT);
                    Clear(Customer_GT);
                    Clear(ShippingUnit_GT);
                    //Clear(PackageHeader_GT);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    Clear(ItemReference);
                    // Clear(PickingCarriageLine_GT);
                    // Clear(PackageLine_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyTotalToPack_G := 0;
                    QtyTotalPacked_G := 0;
                end;
            1: // Warenausgang
                begin
                    Clear(ShippingUnit_GT);
                    //Clear(PackageHeader_GT);
                    //Clear(PackageLine_GT);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    Clear(ItemReference);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                end;
            2: // Pakettyp
                begin
                    Clear(ItemReference);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                end;
            3: // EAN oder Gewicht-Barcode
                begin
                    Multiplier_G := 1;
                    if ModeWeight_G then
                        Hint_G := ExpectWeightMsg;
                end;
            4: // Gewichtseingabe
                begin
                    Clear(ShippingUnit_GT);
                    //Clear(PackageHeader_GT);
                    //Clear(PackageLine_GT);
                    Clear(ItemReference);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                end;
            5: // ungültiger Wert
                SetError(StrSubstNo(InvalidValueOnePlaceHolderErr, Input_G));
        end;
        Input_G := '';
    end;

    local procedure UpdateQuantities()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        QtyTotalToPack_G := 0;
        QtyTotalPacked_G := 0;

        if WarehouseShipmentHeader_GT."No." <> '' then begin
            WarehouseShipmentHeader_GT.CalcFields("BET FN Total Quantity Outstd");

            PackageLine_LT.Reset();
            PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
            PackageLine_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageLine_LT.CalcSums(Quantity);
            QtyTotalPacked_G := PackageLine_LT.Quantity;
            QtyTotalToPack_G := WarehouseShipmentHeader_GT."BET FN Total Quantity Outstd" - QtyTotalPacked_G;

            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageCount_G := PackageHeader_LT.Count();
        end;

        if ItemReference."Reference No." <> '' then begin
            WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
            WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WarehouseShipmentLine_LT.SetRange("Item No.", ItemReference."Item No.");
            WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
            if WarehouseShipmentLine_LT.FindSet() then
                repeat
                    WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                until WarehouseShipmentLine_LT.Next() = 0;
        end;

        if PackageHeader_GT."No." <> '' then
            PackageHeader_GT.CalcFields(Quantity);
    end;


    /// <summary>
    /// DirectShipmentPosting.
    /// </summary>
    procedure DirectShipmentPosting()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
        BETFNC5763WhsePostShipManEH: Codeunit "BET FN C5763WhsePostShipManEH";
        WhsePostShipmentYesNoFunc: Codeunit "BET FN WhsePostShpt YesNo Func";
        CreateInvoice_L: Boolean;
        PackWithNoWeight_L: Integer;
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            if not PackageHeader_LT.FindSet() then begin
                SetError(StrSubstNo(NoPackageForWhsShipmentErr, WarehouseShipmentHeader_GT."No."));
                exit;
            end;
            repeat
                if PackageHeader_LT.Weight = 0 then
                    PackWithNoWeight_L += 1;
            until PackageHeader_LT.Next() = 0;
            if PackWithNoWeight_L > 0 then begin
                SetError(StrSubstNo(PackagesWithoutWeightErr, PackWithNoWeight_L));
                exit;
            end;
            if not CheckBeforePosting(true) then
                exit;


            WhseShptLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WhseShptLine_LT.FindSet();
            CreateInvoice_L := not WhsePostShipmentYesNoFunc.IfCombineShipment_FN(WhseShptLine_LT);

            if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
                // FN Warehouse Shipment Posting
                Clear(WhsePostShipmentFN_LC);
                WhsePostShipmentFN_LC.BETFNSetCreateInvoice(CreateInvoice_L);
                WhsePostShipmentFN_LC.SetPrint(true);
                OnDirectShipmentPostOnBeforeWhsePostShipmentRun(WhsePostShipmentFN_LC, Customer_GT, WarehouseShipmentHeader_GT);
                WhsePostShipmentFN_LC.Run(WhseShptLine_LT);
                WhsePostShipmentFN_LC.GetResultMessage();
            end else begin
                Clear(WhsePostShipmentFN_LC);
                BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_L);
                BETFNWhsePostShptFlags.SetPrintDocuments(true);

                OnAfterSetPrintDocuments(BETFNWhsePostShptFlags);

                OnDirectShipmentPostOnBeforeWhsePostShipmentRunCronus(WhsePostShipment, Customer_GT, WarehouseShipmentHeader_GT);
                WhsePostShipment.SetSuppressCommit(true);
                Clear(BETFNC5763WhsePostShipManEH);
                BETFNC5763WhsePostShipManEH.SetWarehouseShipmentHeaderNo(WhseShptLine_LT."No.");
                BindSubscription(BETFNC5763WhsePostShipManEH);
                WhsePostShipment.Run(WhseShptLine_LT);
                UnbindSubscription(BETFNC5763WhsePostShipManEH);
                BETFNWhsePostShptFlags.ClearBufferAndFlags();
                WhsePostShipment.GetResultMessage();
            end;

            ClearValues(0);
        end else
            SetError(ScanAtFirstWhsShipmentErr);
    end;


    /// <summary>
    /// CheckBeforePosting.
    /// </summary>
    /// <param name="ShowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckBeforePosting(ShowError_P: Boolean): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        ConfirmManagement: Codeunit "Confirm Management";
        PackWithNoWeight_L: Integer;
    begin
        UpdateQuantities();
        if PackageCount_G = 0 then
            if ShowError_P then begin
                SetError(StrSubstNo(NoPackageForWhsShipmentErr, WarehouseShipmentHeader_GT."No."));
                exit(false);
            end else
                if not ConfirmManagement.GetResponse(StrSubstNo(NoPackageScanErr, WarehouseShipmentHeader_GT."No."), false) then
                    exit(false);
        if QtyTotalToPack_G > 0 then
            if not ConfirmManagement.GetResponse(StrSubstNo(NotCompletlyScannedErr, WarehouseShipmentHeader_GT."No.", QtyTotalToPack_G), false) then
                exit(false);

        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
        if PackageHeader_LT.FindSet() then
            repeat
                if PackageHeader_LT.Weight = 0 then
                    PackWithNoWeight_L += 1;
            until PackageHeader_LT.Next() = 0;
        if PackWithNoWeight_L > 0 then
            if ShowError_P then begin
                SetError(StrSubstNo(PackagesWithoutWeightErr, WarehouseShipmentHeader_GT."No."));
                exit(false);
            end else
                if ConfirmManagement.GetResponse(StrSubstNo(PackagesWithoutWeightErr, PackWithNoWeight_L), true) then
                    exit(false);

        exit(true);
    end;

    local procedure MessageIfPickingCarriageIsEmpty()
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
    begin
        PickingCarriageLine_GT.TestField(Barcode);
        PickingCarriageHeader_LT.Get(PickingCarriageLine_GT."Document No.");
        PickingCarriageHeader_LT.CalcFields("No. Of Container in Used");
        if PickingCarriageHeader_LT."No. Of Container in Used" = 0 then begin
            Message(PickingCarriageIsEmptyMsg);
            ClearValues(4);
        end;
    end;

    #region Event Publisher
    [IntegrationEvent(false, false)]
    local procedure OnDirectShipmentPostOnBeforeWhsePostShipmentRun(var BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt"; Customer: Record Customer; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDirectShipmentPostOnBeforeWhsePostShipmentRunCronus(var WhsePostShipment: Codeunit "Whse.-Post Shipment"; Customer: Record Customer; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentListDocument(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentListLabelAndDocument(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#38558: replaced by OnAfterScanGTIN, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432    
    local procedure OnAfterScanEAN(var Hint: Text; BETFNEAN: Record "BET FN EAN"; var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
#pragma warning restore AL0432    
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanGTIN(var Hint: Text; ItemReference: Record "Item Reference"; var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [Obsolete('#38558: replaced by OnAfterScanShippingUnitsGTIN, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnAfterScanShippingUnits(var Hint: Text; BETFNEAN: Record "BET FN EAN"; var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line")
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanShippingUnitsGTIN(var Hint: Text; ItemReference: Record "Item Reference"; var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScanPickingCarriage(var Hint: Text; BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"; var BETFNPickingCarriageLine: Record "BET FN Picking Carriage Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentLabel(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)', '28.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintShippingAgentLabel(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#47890: replaced by OnBeforeFinishCheckWeight, switch to the new event immediately.', '27.4')]
    local procedure OnAfterCheckWeight(var Weight_P: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishCheckWeight(var Weight_P: Decimal; Input_G: Text; var IsValid: Boolean; var ErrorTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPrintDocuments(var BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags")
    begin
    end;
    #endregion Event Publisher

}

