/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407704 "BET FN Scnp Repack Multi Order"
{
    Caption = 'Scan Page Repack Multi Order';
    UsageCategory = None;

    layout
    {
        area(content)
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
                        ApplicationArea = All;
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
                        ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Input';
                    ToolTip = 'Specifies the current input field.';

                    trigger OnValidate()
                    begin
                        EvaluateInput();
                    end;
                }
                // usercontrol(FocusHandler; "Beterna.NavAddins.FocusHandler")
                // {

                //     trigger AddinReady(sender: Variant; e: DotNet EventArgs)
                //     begin
                //     end;
                // }
                // usercontrol(PingPong; "Microsoft.Dynamics.Nav.Client.PingPong")
                // {

                //     trigger AddInReady()
                //     begin
                //         CurrPage.FocusHandler.SelectControl(Page::"Scan Page Repack Multi Order", 5079235);
                //     end;

                //     trigger Pong()
                //     begin
                //     end;
                // }
            }
            grid(Container)
            {
                Caption = 'Container';
                field("PickingCarriageLine_GT.Picture"; PickingCarriageLine_GT.Picture)
                {
                    ApplicationArea = All;
                    Caption = 'Containter Colour';
                    Editable = false;
                    ToolTip = 'Specifies current container colour.';
                }
            }
            group(InfoFrame)
            {
                Caption = 'Information';
                group("Shipment Informations")
                {
                    Caption = 'Shipment Informations';
                    field(WhseShipmentNo; WarehouseShipmentHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Whs. Shipment No.';
                        Editable = false;
                        ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    }
                    field(ShipmentAgent; WarehouseShipmentHeader_GT."Shipping Agent Code" + '  ' + WarehouseShipmentHeader_GT."BET FN Shipping Agent Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Shipment Agent';
                        Editable = false;
                        ToolTip = 'Specifies the code for the shipping agent who is transporting the items.';
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                        ObsoleteTag = '21.1';
                    }
                    field("Shipping Method"; WarehouseShipmentHeader_GT."Shipment Method Code" + '  ' + WarehouseShipmentHeader_GT."BET FN Shipment Method Desc")
                    {
                        ApplicationArea = All;
                        Caption = 'Shipping Method';
                        Editable = false;
                        ToolTip = 'Specifies the delivery conditions of the related shipment, such as free on board (FOB).';
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                        ObsoleteTag = '21.1';
                    }
                    field(CustomerNo; Customer_GT."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer No.';
                        Editable = false;
                        ToolTip = 'Specifies Customer Name of the current Whse. Shipment.';
                    }
                    field("Customer_GT.Name"; Customer_GT.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'Customer Name';
                        Editable = false;
                        ToolTip = 'Specifies Customer Name of the current Whse. Shipment.';
                    }
                    field(QtyTotalToPack_G; QtyTotalToPack_G)
                    {
                        ApplicationArea = All;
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
                        ApplicationArea = All;
                        Caption = 'Qty. packed / Total Qty.';
                        Editable = false;
                        ToolTip = 'Specifies the quantity packed an total quantity.';
                    }
                    field(PackageCount_G; PackageCount_G)
                    {
                        ApplicationArea = All;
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
                        ApplicationArea = All;
                        Caption = 'Ship-to Name';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToName2; WarehouseShipmentHeader_GT."BET FN Ship To Name 2")
                    {
                        ApplicationArea = All;
                        Caption = 'Ship-to Name 2';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToAddress; WarehouseShipmentHeader_GT."BET FN Ship To Address")
                    {
                        ApplicationArea = All;
                        Caption = 'Ship-to Address';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToAddress2; WarehouseShipmentHeader_GT."BET FN Ship To Address 2")
                    {
                        ApplicationArea = All;
                        Caption = 'Ship-to Address 2';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToPostCode; WarehouseShipmentHeader_GT."BET FN Ship To Posting Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Ship-to Post Code';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToCity; WarehouseShipmentHeader_GT."BET FN Ship To City")
                    {
                        ApplicationArea = All;
                        Caption = 'Ship-to City';
                        Editable = false;
                        ToolTip = 'Specifies the shipping address of the current Whse. Shipment.';
                    }
                    field(ShipToCounty; WarehouseShipmentHeader_GT."BET FN Ship To County")
                    {
                        ApplicationArea = All;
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
                        ApplicationArea = All;
                        Caption = 'Package Type';
                        Editable = false;
                        ToolTip = 'Specifies the Package Type of the current Package.';
                    }
                    field("ShippingUnit_GT.Description"; ShippingUnit_GT.Description)
                    {
                        ApplicationArea = All;
                        Caption = 'Package Type Descr.';
                        Editable = false;
                        ToolTip = 'Specifies the Package Type of the current Package.';
                    }
                    field(PackageNo; PackageHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Package No.';
                        Editable = false;
                        ToolTip = 'Specifies the Package Number.';
                    }
                    field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        Caption = 'Package Weight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        ToolTip = 'Specifies the weight of the current Package.';
                    }
                    field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
                    {
                        ApplicationArea = All;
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
                ApplicationArea = All;
                Editable = false;
            }
        }
        area(factboxes)
        {
            part(CustShipCommentsFactBox; "BET FN Cust Pick Cmts FactB")
            {
                ApplicationArea = All;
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

    var
        BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup";
        User_GT: Record "User Setup";
        PackageHeader_GT: Record "BET FN Package Header";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Customer_GT: Record Customer;
        EAN_GT: Record "BET FN EAN";
        PickingCarriageLine_GT: Record "BET FN Picking Carriage Line";
        GeneralScanMgt_GC: Codeunit "BET FN General Scan Mgt";
        MDEMultiPickWhseMgt_GC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        Information_G: Text[250];
        Multiplier_G: Integer;
        [InDataSet]
        MultiplierEditable_G: Boolean;
        ShowCustShipComments_G: Boolean;
        OpenShipment_G: Code[20];
        OpenPackage_G: Code[20];
        Input_G: Text;
        ErrorMsg_G: Text;
        Hint_G: Text;
        QuantityExceededErr: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
        ScanAtFirstWhsShipmentErr: Label 'Scan at first a Whse. Shipment.';
        InvalidValueErr: Label 'Invalid Value. %1', Comment = '%1';
        TwoPlaceHolderLbl: Label '%1 / %2', Comment = '%1 %2';
        ScanAtFirstPackTypErr: Label 'At first scan package type or select package manually.';
        NoPackageChooseErr: Label 'No package selected';
        PackageWasChooseLbl: Label 'Chosen package %1 manually', Comment = '%1';
        PackageHasNoTypErr: Label 'Package %1 has no package type', Comment = '%1';
        PackageNotExistsErr: Label 'Package %1 does not exist', Comment = '%1';
        NoPackageForWhsShipErr: Label 'No packages available for Shipment %1', Comment = '%1';
        CanceldChooseManPackageErr: Label 'Manual Package Choice aborted';
        PacktypNotExistsErr: Label 'Package type %1 does not exist', Comment = '%1';
        ThreePlaceHolderErr: Label 'Field %1 in %2 %3 is not entered.', Comment = '%1 %2 %3';
        WhsShipNoReleasedErr: Label 'Shipment %1 is not released.', Comment = '%1';
        QtyTotal_G: Decimal;
        QtyTotalPacked_G: Decimal;
        QtyEanPacked_G: Decimal;
        QtyEanTotal_G: Decimal;
        QtyTotalToPack_G: Decimal;
        PackageCount_G: Integer;
        InformationLbl: Label 'Repack Container to Package (1. Scan Container / 2. Scan Shipping Unit)';
        ContainerNoLbl: Label 'Container No. %1 scanned', Comment = '%1';
        PackageTypeLbl: Label 'Packagetype %1 scanned', Comment = '%1';
        ContainerNoErr: Label 'Please, scan Containerno. ';
        ContainerPackageNoErr: Label 'For Containernr %1 dont found a package.', Comment = '%1';

    local procedure InitOpenPage()
    begin
        Information_G := InformationLbl;
        InitPackageFilter();

        BEWarehouseSetup_GT.Get();
        BEWarehouseSetup_GT.TestField("Scan Code Weight");

        MultiplierEditable_G := true;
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
    end;


    procedure EvaluateInput()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        EAN_LT: Record "BET FN EAN";
        PackageHeader_LT: Record "BET FN Package Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
        ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        PickingCarriageFunctions_LC: Codeunit "BET FN Picking Carriage Funcs";
        ScanpageControlScanning_LP: Page "BET FN Scanpage Control Scng";
        NewPackageNo_L: Code[20];
        Weight_L: Decimal;
    begin
        MultiplierEditable_G := false;
        ErrorMsg_G := '';
        Hint_G := '';
        if Input_G = '' then
            exit;

        //1. Behälter
        if StrLen(Input_G) <= MaxStrLen(PickingCarriageLine_LT.Barcode) then begin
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
        end;

        //2. Pakettyp
        if StrLen(Input_G) <= MaxStrLen(ShippingUnit_LT.Code) then begin
            if ShippingUnit_LT.Get(Input_G) then begin    // Pakettyp
                                                          //Behälter muss als 1. gescannt werden
                if CheckStep(2, Input_G) then begin

                    ShippingUnit_GT := ShippingUnit_LT;
                    NewPackageNo_L := MDEMultiPickWhseMgt_GC.RePackContainer(PackageHeader_GT."No.", ShippingUnit_GT.Code, '');
                    PackageHeader_GT.Get(NewPackageNo_L);
                    Clear(ScanpageControlScanning_LP);
                    ScanpageControlScanning_LP.SetParameter(WarehouseShipmentHeader_GT."No.", PackageHeader_GT."No.");
                    ScanpageControlScanning_LP.Run();
                    ClearValues(0); // alles
                    Hint_G := StrSubstNo(PackageTypeLbl, ShippingUnit_GT.Code);
                    exit;
                end else begin
                    ClearValues(0);//alles;
                end;
            end;
        end;

        ClearValues(5);                                                          // ungültiger Wert
    end;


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
            ShowCustShipComments_G := not CommentLine_LT.IsEmpty;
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
                    QtyEanPacked_G := 0;
                    QtyEanTotal_G := 0;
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
                begin
                end;
            3: // EAN oder Gewicht-Barcode
                begin
                    //Multiplier_G := 1;
                end;
            4: // Gewichtseingabe
                begin
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                end;
            5: // ungültiger Wert
                begin
                    SetError(StrSubstNo(InvalidValueErr, Input_G));
                end;
        end;
        Input_G := '';
        // if OpenShipment_G = '' then
        //   CurrPage.PingPong.Ping(0);
    end;

    local procedure SetError(ErrorMsg_P: Text)
    begin
        ErrorMsg_G := ErrorMsg_P;

        while not Confirm(ErrorMsg_G, false) do;
    end;


    procedure CheckStep(Step_P: Integer; Input_P: Text): Boolean
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        case Step_P of
            1: // Warenausgang
                begin
                    WarehouseShipmentHeader_LT.Get(Input_P);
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
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        QtyEanPacked_G := 0;
        QtyEanTotal_G := 0;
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

        if EAN_GT.Code <> '' then begin
            WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
            WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WarehouseShipmentLine_LT.SetRange("Item No.", EAN_GT."Item No.");
            WarehouseShipmentLine_LT.SetRange("Variant Code", EAN_GT."Variant Code");
            if WarehouseShipmentLine_LT.FindSet() then
                repeat
                    WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                    QtyEanPacked_G += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                    QtyEanTotal_G += WarehouseShipmentLine_LT."Qty. Outstanding";
                until WarehouseShipmentLine_LT.Next() = 0;
        end;

        if PackageHeader_GT."No." <> '' then
            PackageHeader_GT.CalcFields(Quantity);
    end;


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


    procedure CheckPackageType(): Boolean
    begin
        if ShippingUnit_GT.Code = '' then begin
            SetError(ScanAtFirstPackTypErr);
            exit(false);
        end;
        exit(true);
    end;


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

    local procedure GetTextEanQtyRemOfTotal(): Text
    begin
        if (QtyEanPacked_G + QtyEanTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(TwoPlaceHolderLbl, QtyEanPacked_G, QtyEanTotal_G));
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
}

