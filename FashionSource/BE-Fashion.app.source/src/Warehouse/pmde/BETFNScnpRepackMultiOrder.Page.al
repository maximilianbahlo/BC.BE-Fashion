/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407704 "BET FN Scnp Repack Multi Order"
{
    Caption = 'Scan Page Repack Multi Order';
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
                      tabledata "BET FN Package Header" = r,
                      tabledata "BET FN Package Line" = r,
                      tabledata "BET FN Picking Carriage Header" = r,
                      tabledata "BET FN Picking Carriage Line" = r,
                      tabledata "BET FN Shipping Station" = r,
                      tabledata "BET FN Shipping Unit" = r,
                      tabledata "Comment Line" = r,
                      tabledata "Customer" = r,
                      tabledata "Warehouse Shipment Header" = r;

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
                    field(Hint_G; Hint_G)
                    {
                        Caption = 'Hint';
                        Editable = false;
                        MultiLine = false;
                        ShowCaption = false;
                        ToolTip = 'Specifies the current Scan Value.';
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
                        ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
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
                    field(GetTextQtyRemOfTotalTxt; GetTextQtyRemOfTotal())
                    {
                        Caption = 'Qty. packed / Total Qty.';
                        Editable = false;
                        ToolTip = 'Specifies the quantity packed an total quantity.';
                    }
                    field(PackageCount_G; PackageCount_G)
                    {
                        BlankZero = true;
                        Caption = 'Package Count';
                        Editable = false;
                        ToolTip = 'Specifies no. of. Packages of the current Whse. Shipment.';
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
                    field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
                    {
                        BlankZero = true;
                        Caption = 'Package Weight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        ToolTip = 'Specifies the weight of the current Package.';
                    }
                    field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
                    {
                        BlankZero = true;
                        Caption = 'Items in Package';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        ToolTip = 'Specifies the pieces in the Package.';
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
        PackageHeader_GT: Record "BET FN Package Header";
        PickingCarriageLine_GT: Record "BET FN Picking Carriage Line";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Customer_GT: Record Customer;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        GeneralScanMgt_GC: Codeunit "BET FN General Scan Mgt";
        MDEMultiPickWhseMgt_GC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        ShowCustShipComments_G: Boolean;
        OpenPackage_G: Code[20];
        OpenShipment_G: Code[20];
        QtyTotal_G: Decimal;
        QtyTotalPacked_G: Decimal;
        QtyTotalToPack_G: Decimal;
        PackageCount_G: Integer;
        ShippingStationCode: Code[10];
        ShippingStationVisible: Boolean;
        IsHandled: Boolean;
        CanceldChooseManPackageErr: Label 'Manual Package Choice aborted';
        ContainerNoErr: Label 'Please, scan Containerno. ';
        ContainerNoLbl: Label 'Container No. %1 scanned', Comment = '%1';
        ContainerPackageNoErr: Label 'For Containernr %1 dont found a package.', Comment = '%1';
        InformationLbl: Label 'Repack Container to Package (1. Scan Container / 2. Scan Shipping Unit)', MaxLength = 250;
        InformationWithShpgStatLbl: Label 'Repack Container to Package (0. Scan Shipping Station / 1. Scan Container / 2. Scan Shipping Unit)', MaxLength = 250;
        InvalidValueErr: Label 'Invalid Value. %1', Comment = '%1';
        NoPackageChooseErr: Label 'No package selected';
        NoPackageForWhsShipErr: Label 'No packages available for Shipment %1', Comment = '%1';
        PackageHasNoTypErr: Label 'Package %1 has no package type', Comment = '%1';
        PackageNotExistsErr: Label 'Package %1 does not exist', Comment = '%1';
        PackageTypeLbl: Label 'Packagetype %1 scanned', Comment = '%1';
        PackageWasChooseLbl: Label 'Chosen package %1 manually', Comment = '%1';
        PacktypNotExistsErr: Label 'Package type %1 does not exist', Comment = '%1';
        QuantityExceededErr: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
        ScanAtFirstPackTypErr: Label 'At first scan package type or select package manually.';
        ScanAtFirstWhsShipmentErr: Label 'Scan at first a Whse. Shipment.';
        ThreePlaceHolderErr: Label 'Field %1 in %2 %3 is not entered.', Comment = '%1 %2 %3';
        TwoPlaceHolderLbl: Label '%1 / %2', Comment = '%1 %2';
        WhsShipNoReleasedErr: Label 'Shipment %1 is not released.', Comment = '%1';
        ErrorMsg_G: Text;
        Hint_G: Text;
        Input_G: Text;
        Information_G: Text[250];

    local procedure InitOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            Information_G := InformationWithShpgStatLbl
        else
            Information_G := InformationLbl;
        InitPackageFilter();

        BEWarehouseSetup_GT.Get();
        if BEWarehouseSetup_GT."Scan Code Weight" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_GT.FieldNo("Scan Code Weight"));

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

    /// <summary>
    /// EvaluateInput.
    /// </summary>
    procedure EvaluateInput()
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingStation: Record "BET FN Shipping Station";
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        PickingCarriageFunctions_LC: Codeunit "BET FN Picking Carriage Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNShpgStatFcts: Codeunit "BET FN Shpg Stat Function";
        ScanpageControlScanning_LP: Page "BET FN Scanpage Control Scng";
        NewPackageNo_L: Code[20];
        NoShippingStationTxt: Label 'No Shipping Station scanned, please scan Shipping Station first';
        UserAlreadyAssignedTxt: Label 'The current user is already assigned to shipping station %1. Please log out first.', Comment = '%1: ShippingStation.Code';

    begin
        ErrorMsg_G := '';
        Hint_G := '';
        if Input_G = '' then
            exit;

        //0. Versandplatz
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

        //1. Behälter
        if StrLen(Input_G) <= MaxStrLen(PickingCarriageLine_LT.Barcode) then
            if MDEMultiPickWhseMgt_LC.FindContainerNoFromBarCode(PickingCarriageLine_LT, Input_G) then begin

                PickingCarriageHeader_LT.Get(PickingCarriageLine_LT."Document No.");

                if PickingCarriageHeader_LT.Status = PickingCarriageHeader_LT.Status::"Picking Complete" then
                    PickingCarriageFunctions_LC.HandoverPackPickingCarriage(PickingCarriageHeader_LT);
                PickingCarriageHeader_LT.TestField(Type, PickingCarriageHeader_LT.Type::"Multi Order");
                PickingCarriageHeader_LT.TestField(Status, PickingCarriageHeader_LT.Status::Pack);
                PickingCarriageLine_GT := PickingCarriageLine_LT;
                PickingCarriageLine_GT.CalcFields(Picture);

                if not PackageHeader_GT.Get(PickingCarriageLine_LT.Barcode) then begin
                    SetError(StrSubstNo(ContainerPackageNoErr, PickingCarriageLine_LT.Barcode));
                    ClearValues(0);
                    exit;
                end;
                WarehouseShipmentHeader_LT.Get(PackageHeader_GT."Shipment No."); // Warenausgang
                WarehouseShipmentHeader_GT := WarehouseShipmentHeader_LT;

                GetCustomer();
                UpdateQuantities();
                CurrPage.PackageLines.Page.SetPackageNoFilter(PackageHeader_GT."No.");
                ClearValues(9); // --> nur Input
                Hint_G := StrSubstNo(ContainerNoLbl, PickingCarriageLine_GT.Barcode);
                exit;
            end;

        //2. Pakettyp
        if StrLen(Input_G) <= MaxStrLen(ShippingUnit_LT.Code) then
            if ShippingUnit_LT.Get(CopyStr(Input_G, 1, MaxStrLen(ShippingUnit_LT.Code))) then     // package type
                                                                                                  //Behälter muss als 1. gescannt werden
                if CheckStep(2, Input_G) then begin

                    ShippingUnit_GT := ShippingUnit_LT;
                    NewPackageNo_L := MDEMultiPickWhseMgt_GC.RePackContainer(PackageHeader_GT."No.", ShippingUnit_GT.Code, WarehouseShipmentHeader_GT."No.");
                    PackageHeader_GT.Get(NewPackageNo_L);
                    OnAfterGetPackage(PackageHeader_GT, ShippingUnit_GT, WarehouseShipmentHeader_GT);

                    IsHandled := false;
                    OnBeforeRunScanpageControlScanning(ShippingStationCode, WarehouseShipmentHeader_GT, PackageHeader_GT, IsHandled);
                    if not IsHandled then begin
                        Clear(ScanpageControlScanning_LP);
                        ScanpageControlScanning_LP.SetShippingStationCode(ShippingStationCode);
                        ScanpageControlScanning_LP.SetParameter(WarehouseShipmentHeader_GT."No.", PackageHeader_GT."No.");
                        ScanpageControlScanning_LP.Run();
                    end;
                    ClearValues(0); //clear all

                    Hint_G := StrSubstNo(PackageTypeLbl, ShippingUnit_GT.Code);
                    exit;
                end else
                    ClearValues(0); //clear all

        ClearValues(5);             // value not valid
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
                SetError(StrSubstNo(NoPackageForWhsShipErr, WarehouseShipmentHeader_GT."No."));
                ClearValues(1);
                exit;
            end;
            if PackageHeader_LT.Count > 1 then begin
                if Page.RunModal(0, PackageHeader_LT) <> Action::LookupOK then begin
                    SetError(CanceldChooseManPackageErr);
                    ClearValues(1);
                    exit;
                end;
            end else
                PackageHeader_LT.FindFirst();
            if not PackageHeader_GT.Get(PackageHeader_LT."No.") then begin
                SetError(StrSubstNo(PackageNotExistsErr, PackageHeader_LT."No."));
                ClearValues(1);
                exit;
            end;
            if PackageHeader_GT."Shipping Unit" = '' then begin
                SetError(StrSubstNo(PackageHasNoTypErr, PackageHeader_GT."No."));
                ClearValues(1);
                exit;
            end;
            if not ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit") then begin
                SetError(StrSubstNo(PacktypNotExistsErr, PackageHeader_GT."Shipping Unit"));
                ClearValues(1);
                exit;
            end;
            PackageHeader_GT.CalcFields(Quantity);
            Hint_G := StrSubstNo(PackageWasChooseLbl, PackageHeader_GT."No.");
            ClearValues(2);
        end else
            ClearValues(1);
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

    local procedure ClearValues(Step_P: Integer)
    begin
        case Step_P of
            0: // alles
                begin
                    Clear(WarehouseShipmentHeader_GT);
                    Clear(Customer_GT);
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                    Clear(PickingCarriageLine_GT);
                    QtyTotalToPack_G := 0;
                    QtyTotal_G := 0;
                    QtyTotalPacked_G := 0;
                    PackageCount_G := 0;
                    InitPackageFilter();
                    //Multiplier_G := 1;
                end;
            1: // Wareneingang
                begin
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                end;
            2: // Pakettyp
                ;
            3: // EAN oder Gewicht-Barcode
                ;
            //Multiplier_G := 1;
            4: // Gewichtseingabe
                begin
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                end;
            5: // ungültiger Wert
                SetError(StrSubstNo(InvalidValueErr, Input_G));
        end;
        Input_G := '';
        // if OpenShipment_G = '' then
        //   CurrPage.PingPong.Ping(0);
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
                        SetError(StrSubstNo(WhsShipNoReleasedErr, WarehouseShipmentHeader_LT."No."));
                        exit(false);
                    end;
                    if not CheckWhseShipAddr(WarehouseShipmentHeader_LT) then
                        exit(false);
                    if not CheckWhseShipQty(WarehouseShipmentHeader_LT, 0) then
                        exit(false);
                end;
            2: // Kartontyp
                begin
                    //Behälter muss gescannt sein
                    if PickingCarriageLine_GT."Document No." = '' then begin
                        SetError(ContainerNoErr);
                        exit;
                    end;

                    if not CheckWhseShipment() then
                        exit(false);
                end;
            3: // EAN
                begin
                    if not CheckWhseShipment() then
                        exit(false);
                    if not CheckPackageType() then
                        exit(false);
                    if not CheckPackage() then
                        exit(false);
                end;
            4: // Gewicht
                begin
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

    local procedure UpdateQuantities()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
    begin
        QtyTotalToPack_G := 0;
        QtyTotal_G := 0;
        QtyTotalPacked_G := 0;

        if WarehouseShipmentHeader_GT."No." <> '' then begin
            WarehouseShipmentHeader_GT.CalcFields("BET FN Total Quantity Outstd");
            QtyTotal_G := WarehouseShipmentHeader_GT."BET FN Total Quantity Outstd";

            PackageLine_LT.Reset();
            PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
            PackageLine_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageLine_LT.CalcSums(Quantity);
            QtyTotalPacked_G := PackageLine_LT.Quantity;
            QtyTotalToPack_G := WarehouseShipmentHeader_GT."BET FN Total Quantity Outstd" - QtyTotalPacked_G;

            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            PackageCount_G := PackageHeader_LT.Count;
        end;

        if PackageHeader_GT."No." <> '' then
            PackageHeader_GT.CalcFields(Quantity);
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
        if not CheckWhseShipQty(WarehouseShipmentHeader_GT, 0) then
            exit(false);
        exit(true);
    end;

    local procedure CheckWhseShipQty(var WhseShipHeader_PT: Record "Warehouse Shipment Header"; AddQty_P: Integer): Boolean
    begin
        WhseShipHeader_PT.CalcFields("BET FN Total Quantity", "BET FN Quantity In Package");
        if (WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) > WhseShipHeader_PT."BET FN Total Quantity" then
            SetError(StrSubstNo(QuantityExceededErr, WhseShipHeader_PT."No."));
        exit((WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) <= WhseShipHeader_PT."BET FN Total Quantity");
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
            SetError(StrSubstNo(ThreePlaceHolderErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Name"), WhseShipHeader_PT.TableCaption, WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Address" = '' then begin
            SetError(StrSubstNo(ThreePlaceHolderErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Address"), WhseShipHeader_PT.TableCaption, WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To City" = '' then begin
            SetError(StrSubstNo(ThreePlaceHolderErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To City"), WhseShipHeader_PT.TableCaption, WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Posting Code" = '' then begin
            SetError(StrSubstNo(ThreePlaceHolderErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Posting Code"), WhseShipHeader_PT.TableCaption, WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Cntry Rgn Code" = '' then begin
            SetError(StrSubstNo(ThreePlaceHolderErr, WhseShipHeader_PT.FieldCaption("BET FN Ship To Cntry Rgn Code"), WhseShipHeader_PT.TableCaption, WhseShipHeader_PT."No."));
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
            SetError(ScanAtFirstPackTypErr);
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
            SetError(NoPackageChooseErr);
            exit(false);
        end;
        if not PackageHeader_GT.Get(PackageHeader_GT."No.") then begin
            SetError(StrSubstNo(PackageNotExistsErr, PackageHeader_GT."No."));
            ClearValues(1);
            exit(false);
        end else
            PackageHeader_GT.CalcFields(Quantity);
        exit(true);
    end;

    local procedure GetTextQtyRemOfTotal(): Text
    begin
        if (QtyTotalPacked_G + QtyTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(TwoPlaceHolderLbl, QtyTotalPacked_G, QtyTotal_G));
    end;

    local procedure InitPackageFilter()
    begin
        CurrPage.PackageLines.Page.SetPackageNoFilter('XXXyy');
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetPackage(var PackageHeader_GT: Record "BET FN Package Header"; ShippingUnit_GT: Record "BET FN Shipping Unit"; WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRunScanpageControlScanning(ShippingStationCode: Code[10]; WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header"; PackageHeader_GT: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;
}

