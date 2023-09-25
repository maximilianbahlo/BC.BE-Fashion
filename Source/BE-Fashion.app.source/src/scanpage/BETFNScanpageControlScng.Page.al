/// <summary>
/// [scanpage]
/// Modules: [value-added-services]
/// </summary>
page 5407509 "BET FN Scanpage Control Scng"
{
    // beterna MTH 07.03.17 Anp. Caption + AddIn
    // beterna KWE 26.04.19 - Code-Isolierung: FocusHandler + PingPong entfernt

    ApplicationArea = All;
    UsageCategory = Tasks;
    Caption = 'Main Scanpage';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;

    layout
    {
        area(content)
        {
            group(ScanFrame)
            {
                Caption = 'Scan Value';
                usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
                {
                    ApplicationArea = All;
                }
                field(Input; Input_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Input.';
                    Caption = 'Input';
                    Editable = InputIsEditable_G;

                    trigger OnValidate()
                    begin
                        EvaluateInput();
                        //MultiplierEditable_G := UserSetup_GT."Allow Scan Multiplier Ship.";
                        MultiplierEditable_G := true;

                        if not TopMost_G then
                            TopMost_G := SetFormTopMost(true);
                    end;
                }
                field(Multiplier_N; Multiplier_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                    BlankZero = true;
                    Caption = 'Input EAN';
                    Editable = MultiplierIsEditable_G;
                    MinValue = 1;
                    Visible = MultiplierEditable_G;

                    trigger OnValidate()
                    var
                        FactorMustBe1Msg: Label 'The factor must be at least 1.';
                        NegativesNotAllowedMsg: Label 'Negatives not allowed.\To remove, you must use the return function.';
                    begin
                        if Multiplier_G = 0 then begin
                            Message(FactorMustBe1Msg);
                            Multiplier_G := 1;
                        end else
                            if Multiplier_G < 0 then begin
                                Message(NegativesNotAllowedMsg);
                                Multiplier_G := 1;
                            end;
                        Input_G := '';

                        //BEDAV bf LT 03.03.16...
                        MultiplierIsEditable_G := false;
                        InputIsEditable_G := true;
                        PingPongField_G := 66000;
                        //...BEDAV bf LT 03.03.16
                    end;
                }
                field("Error Msg"; ErrorMsg_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Message.';
                    Caption = 'Error Msg.';
                    Editable = false;
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field(Hint; Hint_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hint.';
                    Caption = 'Hint';
                    Editable = false;
                }
            }
            group(InfoFrame)
            {
                Caption = 'Information';
                group("Shipment Informations")
                {
                    Caption = 'Shipment Information';
                    field("Whse. Shipment No."; WarehouseShipmentHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Warehouse Shipment No.';
                        Caption = 'Whse. Shipment No.';
                        Editable = false;
                    }
                    field("Shipping Agent Code"; WarehouseShipmentHeader_GT."Shipping Agent Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Agent Code.';
                        Caption = 'Shipping Agent';
                        Editable = false;
                    }
                    field("Shipping Agent Service Code"; WarehouseShipmentHeader_GT."Shipping Agent Service Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Agent Service Code.';
                        Caption = 'Shipping Agent Service Code';
                        Editable = false;
                    }
                    field("Shipping Method"; WarehouseShipmentHeader_GT."Shipment Method Code" + '  ' + WarehouseShipmentHeader_GT."BET FN Shipment Method Desc")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Method.';
                        Caption = 'Shipping Method';
                        Editable = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                        ObsoleteTag = '21.1';
                    }
                    field("Customer No."; Customer_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer No.';
                        Caption = 'Customer No.';
                        Editable = false;
                    }
                    field("Customer_GT.Name"; Customer_GT.Name)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("Qty. Total To Pack"; QtyTotalToPack_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity To Pack.';
                        BlankZero = true;
                        Caption = 'Total Whs. Ship. to pick';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                    }
                    field(TotalQuantity; GetTextQtyRemOfTotal())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total Quantity.';
                        Caption = 'Qty. packed / Total Qty.';
                        Editable = false;
                    }
                    field("Package Count"; PackageCount_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Packages.';
                        BlankZero = true;
                        Caption = 'Package Count';
                        Editable = false;
                    }
                }
                group("Ship-to Address")
                {
                    Caption = 'Ship-to Address';
                    field("Ship-to Name"; WarehouseShipmentHeader_GT."BET FN Ship To Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to Name.';
                        Caption = 'Ship-to Name';
                        Editable = false;
                    }
                    field("Ship-to Name 2"; WarehouseShipmentHeader_GT."BET FN Ship To Name 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to Name 2.';
                        Caption = 'Ship-to Name 2';
                        Editable = false;
                    }
                    field("Ship-to Address Col"; WarehouseShipmentHeader_GT."BET FN Ship To Address")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to Address Col.';
                        Caption = 'Ship-to Address';
                        Editable = false;
                    }
                    field("Ship-to Address 2"; WarehouseShipmentHeader_GT."BET FN Ship To Address 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to Address 2.';
                        Caption = 'Ship-to Address 2';
                        Editable = false;
                    }
                    field("Ship-to Post Code"; WarehouseShipmentHeader_GT."BET FN Ship To Posting Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to Post Code.';
                        Caption = 'Ship-to Post Code';
                        Editable = false;
                    }
                    field("Ship-to City"; WarehouseShipmentHeader_GT."BET FN Ship To City")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to City.';
                        Caption = 'Ship-to City';
                        Editable = false;
                    }
                    field("Ship-to Country/Region Code"; WarehouseShipmentHeader_GT."BET FN Ship To Cntry Rgn Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ship-to Country/Region Code.';
                        Caption = 'Ship-to Country/Region Code';
                        Editable = false;
                    }
                }
                group("Package Informations")
                {
                    Caption = 'Package Information';
                    field("ShippingUnit_GT.Code"; ShippingUnit_GT.Code)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Package Type.';
                        Caption = 'Package Type';
                        Editable = false;
                    }
                    field("ShippingUnit_GT.Description"; ShippingUnit_GT.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Package Type Description.';
                        Caption = 'Package Type Descr.';
                        Editable = false;
                    }
                    field("Package No."; PackageHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Package No.';
                        Caption = 'Package No.';
                        Editable = false;
                    }
                    field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Package Weight.';
                        BlankZero = true;
                        Caption = 'Package Weight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Items in Package.';
                        BlankZero = true;
                        Caption = 'Items in Package';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
                group("Item Informations")
                {
                    Caption = 'Item Information';
                    field("Item No. 2"; Item_GT."No. 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. 2.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("Item_GT.Description"; Item_GT.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Caption = 'Description';
                        Editable = false;
                    }
                    field("Colour_GT.Code"; Colour_GT.Code)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Code.';
                        Caption = 'Colour Code';
                        Editable = false;
                    }
                    field("Colour_GT.Description"; Colour_GT.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Description.';
                        Caption = 'Colour Description';
                        Editable = false;
                    }
                    field("Size_GT.Code"; Size_GT.Code)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(Total; GetTextEanQtyRemOfTotal())
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total.';
                        Caption = 'Actual No. / Total';
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                    }
                }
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
        area(processing)
        {
            group("&Shipment")
            {
                Caption = 'Shipment';
                Image = Shipment;
                action("1 Choose Package manually")
                {
                    ApplicationArea = All;
                    Caption = '1 Choose Package manually';
                    Tooltip = '1 Choose Package manually';
                    Image = CopyItem;

                    trigger OnAction()
                    begin
                        PackageLookUp('');
                    end;
                }
                action("2 &Retoure Scanning")
                {
                    ApplicationArea = All;
                    Caption = '2 Retoure Scanning';
                    ToolTip = '2 Retoure Scanning';
                    Image = UntrackedQuantity;

                    trigger OnAction()
                    begin
                        Clear(ScanformRetoureScanning_GF);
                        ScanformRetoureScanning_GF.SetParameter(WarehouseShipmentHeader_GT."No.", PackageHeader_GT."No.");

                        ScanformRetoureScanning_GF.RunModal();

                        //Maske mit WA neu initialisieren
                        Input_G := WarehouseShipmentHeader_GT."No.";
                        EvaluateInput();
                        GetTextEanQtyRemOfTotal();
                        UpdateQuantities();
                        GetTextQtyRemOfTotal();
                        //...BEDAV bf LT 03.03.16
                    end;
                }
                action("3 Delete Package")
                {
                    ApplicationArea = All;
                    Caption = '3 Delete Package';
                    Tooltip = '3 Delete Package';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        DeletePackage();

                        //BEDAV bf LT 03.03.16...
                        Input_G := WarehouseShipmentHeader_GT."No.";
                        EvaluateInput();
                        GetTextEanQtyRemOfTotal();
                        UpdateQuantities();
                        GetTextQtyRemOfTotal();
                        //...BEDAV bf LT 03.03.16
                    end;
                }
                action("4 Open Whse. Shipment for posting")
                {
                    ApplicationArea = All;
                    Caption = '4 Open Whse. Shipment for posting';
                    Tooltip = '4 Open Whse. Shipment for posting';
                    Enabled = false;
                    Image = PostedShipment;
                    Visible = false;

                    trigger OnAction()
                    begin
                        OpenShipmentForPosting();
                    end;
                }
                action("5 P&ost Shipment")
                {
                    ApplicationArea = All;
                    Caption = '5 Post Shipment';
                    ToolTip = '5 Post Shipment';
                    Ellipsis = true;
                    Image = PostPrint;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        DirectShipmentPosting();
                    end;
                }
                action(CreatePackage_N)
                {
                    ApplicationArea = All;
                    Caption = '80 Create Package manual';
                    ToolTip = '80 Create Package manual';
                    Image = NewItem;

                    trigger OnAction()
                    begin
                        Clear(ScanformCreatePackage_GF);
                        ScanformCreatePackage_GF.Run();  //MODAL;

                        Clear(WarehouseShipmentHeader_GT);
                        Clear(PackageHeader_GT);
                        Clear(EAN_GT);
                        Clear(Customer_GT);
                        Clear(Item_GT);
                        Clear(Colour_GT);
                        Clear(Size_GT);
                        Clear(ActualNumberFromTotalText_G);
                    end;
                }
                action(PackageWeighing_N)
                {
                    ApplicationArea = All;
                    Caption = '80 Weighing Package';
                    ToolTip = '80 Weighing Package';
                    Image = Balance;

                    trigger OnAction()
                    begin
                        Clear(ScanformPackageWeighing_GF);
                        ScanformPackageWeighing_GF.Run();  //MODAL;
                    end;
                }
                action(PackageTracking_N)
                {
                    ApplicationArea = All;
                    Caption = '85 Scan Tracking';
                    ToolTip = '85 Scan Tracking';
                    Image = Track;

                    trigger OnAction()
                    begin
                        Clear(ScanpagePackageTracking_GF);
                        ScanpagePackageTracking_GF.Run();  //MODAL;
                    end;
                }
                action("90 Package modify package type")
                {
                    ApplicationArea = All;
                    Caption = '90 Package modify package type';
                    Tooltip = '90 Package modify package type';
                    Ellipsis = true;
                    Image = UpdateDescription;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        UpdatePackageType();
                    end;
                }
                action("95 Update Quantity Factor")
                {
                    ApplicationArea = All;
                    Caption = '95 Update Quantity Factor';
                    Tooltip = '95 Update Quantity Factor';
                    Image = UpdateDescription;

                    trigger OnAction()
                    begin
                        //BEDAV bf LT 03.03.16...
                        MultiplierIsEditable_G := true;
                        InputIsEditable_G := false;
                        PingPongField_G := 66011;
                        //...BEDAV bf LT 03.03.16
                    end;
                }
                action("96 Open Whse. Shipment")
                {
                    ApplicationArea = All;
                    Caption = '96 Open Whse. Shipment';
                    Tooltip = '96 Open Whse. Shipment';
                    Image = PostedShipment;

                    trigger OnAction()
                    begin
                        //BEDAV bf LT 03.03.16
                        OpenShipment();
                    end;
                }
            }
        }
        area(reporting)
        {
            group(Statistics)
            {
                Caption = 'Statistics';
                Image = Shipment;
                action(PStatistic_N)
                {
                    ApplicationArea = All;
                    Caption = 'Pack. Statistic';
                    ToolTip = 'Pack. Statistic';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        Clear(ScanformPackStatistic_GF);
                        ScanformPackStatistic_GF.SetPackage(PackageHeader_GT."No.");
                        ScanformPackStatistic_GF.CalculateValues();
                        ScanformPackStatistic_GF.Run();
                    end;
                }
                action("Package Statistic &Details")
                {
                    ApplicationArea = All;
                    Caption = 'Package Statistic Details';
                    ToolTip = 'Package Statistic Details';
                    Image = Statistics;
                    ShortCutKey = 'F6';

                    trigger OnAction()
                    var
                        ScanformPackStatisticDet_LF: Page "BET FN Scanpage Pkg Stats Dtl";
                    begin
                        ScanformPackStatisticDet_LF.SetPackageHeader(PackageHeader_GT);
                        ScanformPackStatisticDet_LF.CreateLines(PackageHeader_GT);
                        ScanformPackStatisticDet_LF.RunModal();
                    end;
                }
                action(Statistic_N)
                {
                    ApplicationArea = All;
                    Caption = 'WS Statistic';
                    ToolTip = 'WS Statistic';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        Clear(ScanformStatistic_GF);
                        ScanformStatistic_GF.SetWhsShipNo(WarehouseShipmentHeader_GT);
                        ScanformStatistic_GF.CalculateValues();
                        ScanformStatistic_GF.Run();
                    end;
                }
                action("&WS Statistic Details")
                {
                    ApplicationArea = All;
                    Caption = 'WS Statistic Details';
                    ToolTip = 'WS Statistic Details';
                    Image = Statistics;
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    var
                        ScanformStatisticDetails_LF: Page "BET FN Scnp Whse Shpt StatsDtl";
                    begin
                        ScanformStatisticDetails_LF.SetWhseShipmentHeader(WarehouseShipmentHeader_GT);
                        ScanformStatisticDetails_LF.RunModal();
                    end;
                }
            }
        }
        area(Navigation)
        {
            action("BET FN Value Added Service")
            {
                ApplicationArea = All;
                Caption = 'Value Added Services';
                Tooltip = 'Value Added Services';
                Image = ServiceAccessories;

                trigger OnAction()
                begin
                    GetValueAddedServices(0);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("1 Choose Package manually_Promoted"; "1 Choose Package manually")
                {
                }
                actionref("2 &Retoure Scanning_Promoted"; "2 &Retoure Scanning")
                {
                }
                actionref("3 Delete Package_Promoted"; "3 Delete Package")
                {
                }
                actionref("4 Open Whse. Shipment for posting_Promoted"; "4 Open Whse. Shipment for posting")
                {
                }
                actionref("5 P&ost Shipment_Promoted"; "5 P&ost Shipment")
                {
                }
                actionref("90 Package modify package type_Promoted"; "90 Package modify package type")
                {
                }
                actionref("95 Update Quantity Factor_Promoted"; "95 Update Quantity Factor")
                {
                }
                actionref("96 Open Whse. Shipment_Promoted"; "96 Open Whse. Shipment")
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
                Caption = 'Package', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(CreatePackage_N_Promoted; CreatePackage_N)
                {
                }
                actionref(PackageWeighing_N_Promoted; PackageWeighing_N)
                {
                }
                actionref(PackageTracking_N_Promoted; PackageTracking_N)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Warehouse Shipment', Comment = 'Generated from the PromotedActionCategories property index 4.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup.TestField("Scan Code Weight");

        PlayScanConfirmSound := BETFNBEWarehouseSetup."Play Conf. Sound";
        PlayScanErrorSound := BETFNBEWarehouseSetup."Play Error Sound";

        if not UserSetup_GT.Get(UserId()) then
            Clear(UserSetup_GT);

        //MultiplierEditable_G := UserSetup_GT."Allow Scan Multiplier Ship.";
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

        ShowCustShipComments_G := false;

        MultiplierIsEditable_G := false;   //BEDAV bf LT 03.03.16
        InputIsEditable_G := true;  //BEDAV bf LT 03.03.16

        OnAfterOnOpenPage(TopMost_G);
    end;

    var
        UserSetup_GT: Record "User Setup";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        PackageHeader_GT: Record "BET FN Package Header";
        EAN_GT: Record "BET FN EAN";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        Colour_GT: Record "BET FN Colour";
        Size_GT: Record "BET FN Sizes Total";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        GeneralScanMgt_GC: Codeunit "BET FN General Scan Mgt";
        ScanformRetoureScanning_GF: Page "BET FN Scanpage Return Scng";
        ScanformStatistic_GF: Page "BET FN Scnp Whse Shpt Stats";
        ScanformPackStatistic_GF: Page "BET FN Scanpage Package Stats";
        ScanformCreatePackage_GF: Page "BET FN Scanpage Create Package";
        ScanformPackageWeighing_GF: Page "BET FN Scanpage Package Weight";
        ScanpagePackageTracking_GF: Page "BET FN Scanpage Package Trkg";
        QtyTotalToPack_G: Decimal;
        QtyTotal_G: Decimal;
        QtyTotalPacked_G: Decimal;
        QtyEanPacked_G: Decimal;
        QtyEanTotal_G: Decimal;
        Multiplier_G: Integer;
        PackageCount_G: Integer;
        OpenShipment_G: Code[20];
        OpenPackage_G: Code[20];
        Input_G: Text;
        ErrorMsg_G: Text;
        Hint_G: Text;
        ActualNumberFromTotalText_G: Text[30];
        ModeWeight_G: Boolean;
        MultiplierEditable_G: Boolean;
        TopMost_G: Boolean;
        ShowCustShipComments_G: Boolean;
        MultiplierIsEditable_G: Boolean;
        InputIsEditable_G: Boolean;
        PlayScanConfirmSound: boolean;
        PlayScanErrorSound: boolean;
        PingPongField_G: Integer;
        ScanWhseShipFirstTxt: Label 'Scan a Whse. Shipment first.';
        InvalidValueTxt: Label 'Invalid Value. %1', Comment = '%1';
        NoPackageSelectedTxt: Label 'No package selected';
        WeightExpectedTxt: Label 'Weight expected';
        ChosenPackageManuallyTxt: Label 'Chosen package %1 manually', Comment = '%1';
        NopackagesAvailForShipTxt: Label 'No packages available for Shipment %1', Comment = '%1';
        FieldNotEnteredTxt: Label 'Field %1 in %2 %3 is not entered.', Comment = '%1 %2 %3';

    local procedure CheckWhseShipQty(var WhseShipHeader_PT: Record "Warehouse Shipment Header"; AddQty_P: Integer): Boolean
    var
        QtyForShipExceededTxt: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
    begin
        WhseShipHeader_PT.CalcFields("BET FN Total Quantity", "BET FN Quantity In Package");
        if (WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) > WhseShipHeader_PT."BET FN Total Quantity" then
            SetError(StrSubstNo(QtyForShipExceededTxt, WhseShipHeader_PT."No."));
        exit((WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) <= WhseShipHeader_PT."BET FN Total Quantity");
    end;

    procedure CheckWhseShipAddr(var WhseShipHeader_PT: Record "Warehouse Shipment Header"): Boolean
    begin
        // Adressprüfung
        if WhseShipHeader_PT."BET FN Ship To Name" = '' then begin
            SetError(StrSubstNo(FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Name"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Address" = '' then begin
            SetError(StrSubstNo(FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Address"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To City" = '' then begin
            SetError(StrSubstNo(FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To City"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Posting Code" = '' then begin
            SetError(StrSubstNo(FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Posting Code"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Cntry Rgn Code" = '' then begin
            SetError(StrSubstNo(FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Cntry Rgn Code"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;

        exit(true);

    end;

    local procedure CheckEanQty(EAN_PT: Record "BET FN EAN"; AddQty_P: Integer): Boolean
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        QtyExceededTxt: Label 'Qty. exceeded %1 (max. %2) EAN %3', Comment = '%1 %2 %3';
        NoShipLineTxt: Label 'No Ship. Line for %2 %1', Comment = '%1 %2';
    begin
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", EAN_PT."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", EAN_PT."Variant Code");
        if WarehouseShipmentLine_LT.FindSet() then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters(), EAN_PT."Item No."));
            exit(false);
        end;

        QtyEanPacked_G := QtyPackage_L;
        QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L += AddQty_P;
        if QtyPackage_L > QtyWhSpt_L then
            SetError(StrSubstNo(QtyExceededTxt, QtyPackage_L, QtyWhSpt_L, EAN_PT.Code));

        exit(QtyPackage_L <= QtyWhSpt_L);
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
            PackageCount_G := PackageHeader_LT.Count();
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

    local procedure CreatePackage()
    begin
        Clear(PackageHeader_GT);

        GeneralScanMgt_GC.SetShippingUnit(ShippingUnit_GT.Code);
        PackageHeader_GT."No." := GeneralScanMgt_GC.CreatePackageHeader(WarehouseShipmentHeader_GT, '');
        PackageHeader_GT.Find('=');
        PackageHeader_GT.SetRecFilter();
        PackageCount_G += 1;
        Commit();
    end;

    local procedure DeletePackage()
    var
        PackageLine_LT: Record "BET FN Package Line";
        PackageLineCheck_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        DeletePackageQst: Label 'Do you want to delete the package %1?', Comment = '%1';
        LinesExistDeletePackageQst: Label 'Lines exists for package.\Delete the package?';
    begin
        if PackageHeader_GT."No." = '' then begin
            SetError(NoPackageSelectedTxt);
            exit;
        end;

        if not Confirm(DeletePackageQst, false, PackageHeader_GT."No.") then
            exit;

        PackageLineCheck_LT.Reset();
        PackageLineCheck_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if not PackageLineCheck_LT.IsEmpty() then
            if not Confirm(LinesExistDeletePackageQst) then
                exit;

        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if PackageLine_LT.FindSet() then
            repeat
                LogisticMgt_LC.ScannEANRetourePackage(PackageHeader_GT, PackageLine_LT."EAN-Code", PackageLine_LT.Quantity);
            until PackageLine_LT.Next() = 0;

        PackageHeader_GT.Delete(true);
        ClearValues(1);
        UpdateQuantities();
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
            ShowCustShipComments_G := not CommentLine_LT.IsEmpty();
        end;

        OnAfterGetCustomer(Customer_GT);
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
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    Clear(EAN_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyTotalToPack_G := 0;
                    QtyTotalPacked_G := 0;
                    QtyTotal_G := 0;
                end;
            1: // Warenausgang
                begin
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    Clear(EAN_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                end;
            2: // Pakettyp
                begin
                    Clear(EAN_GT);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyEanPacked_G := 0;
                    QtyEanTotal_G := 0;
                end;
            3: // EAN oder Gewicht-Barcode
                begin
                    Multiplier_G := 1;
                    if ModeWeight_G then
                        Hint_G := WeightExpectedTxt;
                end;
            4: // Gewichtseingabe
                begin
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                    Clear(EAN_GT);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyEanPacked_G := 0;
                    QtyEanTotal_G := 0;
                end;
            5: // ungültiger Wert
                SetError(StrSubstNo(InvalidValueTxt, Input_G));
        end;
        Input_G := '';
        if OpenShipment_G = '' then
            PingPongField_G := 66000;   //BEDAV bf LT 03.03.16
    end;

    local procedure SetError(ErrorMsg_P: Text)
    var
    // [RunOnClient]
    // SystemSounds_L: DotNet SystemSounds;
    begin
        ErrorMsg_G := ErrorMsg_P;
        If PlayScanErrorSound then
            CurrPage.BETADDSoundHandler.Play("BET ADD Audiotype"::ErrorScan);

        /*
        case XXX."Whse. Shipm. Scan Error Sound" of
          XXX."Whse. Shipm. Scan Error Sound"::"1"    : SystemSounds_L.Asterisk.Play();
          XXX."Whse. Shipm. Scan Error Sound"::"2"        : SystemSounds_L.Beep.Play();
          XXX."Whse. Shipm. Scan Error Sound"::"3" : SystemSounds_L.Exclamation.Play;
          XXX."Whse. Shipm. Scan Error Sound"::"4"        : SystemSounds_L.Hand.Play();
          XXX."Whse. Shipm. Scan Error Sound"::"5"    : SystemSounds_L.Question.Play();
        else
        */

        while not Confirm(ErrorMsg_G, false) do;

    end;

    procedure CheckWhseShipment(): Boolean
    begin
        if WarehouseShipmentHeader_GT."No." = '' then begin
            SetError(ScanWhseShipFirstTxt);
            exit(false);
        end;
        if not CheckWhseShipQty(WarehouseShipmentHeader_GT, 0) then
            exit(false);
        exit(true);
    end;

    procedure CheckPackageType(): Boolean
    var
        ScanPackageTypeFirstTxt: Label 'Scan package type first or select package manually.';
    begin
        if ShippingUnit_GT.Code = '' then begin
            SetError(ScanPackageTypeFirstTxt);
            exit(false);
        end;
        exit(true);
    end;

    procedure CheckPackage(): Boolean
    var
        PackageDoesNotExistTxt: Label 'Package does not exist %1', Comment = '%1';
    begin
        if PackageHeader_GT."No." = '' then begin
            SetError(NoPackageSelectedTxt);
            exit(false);
        end;
        if not PackageHeader_GT.Get(PackageHeader_GT."No.") then begin
            SetError(StrSubstNo(PackageDoesNotExistTxt, PackageHeader_GT."No."));
            ClearValues(1);
            exit(false);
        end else
            PackageHeader_GT.CalcFields(Quantity);
        exit(true);
    end;

    procedure CheckWeight(Weight_P: Decimal): Boolean
    var
        WeightMustNotBeNegativeTxt: Label 'The weight must not be negative';
        EnterWeightTxt: Label 'Enter the weight';
    begin
        if Weight_P < 0 then begin
            SetError(WeightMustNotBeNegativeTxt);
            exit(false);
        end;
        if Weight_P = 0 then begin
            SetError(EnterWeightTxt);
            exit(false);
        end;
        exit(true);
    end;

    procedure CheckStep(Step_P: Integer; Input_P: Text): Boolean
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PackageHeader_LT: Record "BET FN Package Header";
        ShipmentNotReleasedTxt: Label 'Shipment %1 is not released.', Comment = '%1';
    begin
        case Step_P of
            //BEDAV bf LT 10.08.15...
            0:  //Paket
                PackageHeader_LT.Get(Input_P);
            //...BEDAV bf LT 10.08.15
            1: // Warenausgang
                begin
                    WarehouseShipmentHeader_LT.Get(Input_P);
                    if WarehouseShipmentHeader_LT.Status <> WarehouseShipmentHeader_LT.Status::Released then begin
                        SetError(StrSubstNo(ShipmentNotReleasedTxt, WarehouseShipmentHeader_LT."No."));
                        exit(false);
                    end;
                    if not CheckWhseShipAddr(WarehouseShipmentHeader_LT) then
                        exit(false);
                    if not CheckWhseShipQty(WarehouseShipmentHeader_LT, 0) then
                        exit(false);
                end;
            2: // Kartontyp
                if not CheckWhseShipment() then
                    exit(false);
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

    procedure EvaluateInput()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        EAN_LT: Record "BET FN EAN";
        PackageHeader_LT: Record "BET FN Package Header";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        Weight_L: Decimal;
        WeightSavedToPackageTxt: Label 'Weight %1 saved to package %2', Comment = '%1 %2';
        QtyOfItemScannedTxt: Label 'Qty. %1 of item %2 scanned into package', Comment = '%1 %2';
        PackageTypeScannedTxt: Label 'Package Type %1 scanned', Comment = '%1';
        WhseShipScannedTxt: Label 'Whse. Ship. %1 scanned', Comment = '%1';
        NoValidWeightTxt: Label 'No valid weight: %1', Comment = '%1';
        IsHandled: Boolean;
    begin
        MultiplierEditable_G := false;
        ErrorMsg_G := '';
        Hint_G := '';
        if Input_G = '' then
            exit;

        if StrLen(Input_G) <= MaxStrLen(PackageHeader_GT."No.") then
            if PackageHeader_GT.Get(Input_G) then begin
                PackageHeader_GT.CalcFields(Quantity);
                WarehouseShipmentHeader_LT.Get(PackageHeader_GT."Shipment No.");
                if CheckStep(1, WarehouseShipmentHeader_LT."No.") then begin
                    WarehouseShipmentHeader_GT := WarehouseShipmentHeader_LT;
                    GetCustomer();
                    UpdateQuantities();
                    Hint_G := StrSubstNo(ChosenPackageManuallyTxt, PackageHeader_GT."No.");
                    ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit");
                    ClearValues(2);
                    ScanConfirmSound();
                end else
                    ClearValues(0);
                exit;
            end;

        if StrLen(Input_G) <= MaxStrLen(WarehouseShipmentHeader_LT."No.") then
            if WarehouseShipmentHeader_LT.Get(Input_G) then begin                  // Warenausgang
                if CheckStep(1, Input_G) then begin
                    WarehouseShipmentHeader_GT := WarehouseShipmentHeader_LT;
                    GetCustomer();
                    UpdateQuantities();
                    ClearValues(1);
                    Hint_G := StrSubstNo(WhseShipScannedTxt, WarehouseShipmentHeader_GT."No.");
                    OnEvaluateInputOnAfterSetHintWhseShipment(WarehouseShipmentHeader_GT);
                    ScanConfirmSound();
                end else
                    ClearValues(0);

                exit;
            end;

        if not ModeWeight_G then
            if StrLen(Input_G) <= MaxStrLen(ShippingUnit_LT.Code) then
                if ShippingUnit_LT.Get(Input_G) then begin                              // Pakettyp
                    if CheckStep(2, Input_G) then begin
                        ShippingUnit_GT := ShippingUnit_LT;
                        CreatePackage();
                        Hint_G := StrSubstNo(PackageTypeScannedTxt, ShippingUnit_GT.Code);
                        PackageHeader_GT.PrintDefaultLabel(PackageHeader_GT, false);
                        ClearValues(2);
                        ScanConfirmSound();
                    end else
                        ClearValues(1);
                    exit;
                end;

        if StrLen(Input_G) <= MaxStrLen(BETFNBEWarehouseSetup."Scan Code Weight") then
            if Input_G = BETFNBEWarehouseSetup."Scan Code Weight" then begin                 // Modus Gewicht
                if CheckStep(3, Input_G) then begin
                    ModeWeight_G := true;
                    Hint_G := WeightExpectedTxt;
                    ClearValues(3);
                    ScanConfirmSound();
                    OnScanCodeWeightBeforeExit();
                    exit;
                end else
                    ClearValues(2);
                exit;
            end;

        if StrLen(Input_G) <= MaxStrLen(EAN_LT.Code) then
            if EAN_LT.Get(Input_G) then begin                         // EAN
                if CheckStep(3, Input_G) then begin
                    if not GetItem(EAN_LT."Item No.") then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not GetColour(EAN_LT."Colour Code") then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not GetSize(EAN_LT.Size) then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not CheckEanQty(EAN_LT, Multiplier_G) then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not CheckWhseShipQty(WarehouseShipmentHeader_GT, Multiplier_G) then begin
                        ClearValues(2);
                        exit;
                    end;
                    EAN_GT := EAN_LT;
                    GeneralScanMgt_LC.ScannEANToPackage(PackageHeader_GT, EAN_GT.Code, Multiplier_G);
                    Hint_G := StrSubstNo(QtyOfItemScannedTxt, Multiplier_G, Item_GT."No.");
                    UpdateQuantities();
                    ClearValues(3);
                    ScanConfirmSound();
                end else
                    ClearValues(2);
                exit;
            end;

        if ModeWeight_G then
            if Evaluate(Weight_L, Input_G) then begin                               // Gewicht
                if CheckStep(4, Input_G) then begin
                    if not CheckWeight(Weight_L) then begin
                        ClearValues(3);
                        exit;
                    end;

                    PackageHeader_GT.Validate(Weight, Weight_L);
                    PackageHeader_GT.Modify();
                    ScanConfirmSound();
                    Commit();

                    case Customer_GT."BET FN Package List" of
                        Customer_GT."BET FN Package List"::Label:                              // auf Etikett
                            begin
                                PackageHeader_LT := PackageHeader_GT;
                                PackageHeader_LT.SetRecFilter();
                                Report.RunModal(Report::"BET FN Package Content Label", false, false, PackageHeader_LT);
                            end;

                        Customer_GT."BET FN Package List"::Document:                         //Auf Papier
                            begin
                                PackageHeader_LT := PackageHeader_GT;
                                PackageHeader_LT.SetRecFilter();
                                IsHandled := false;
                                OnEvaluateInputPrintPackageContentListDocument(PackageHeader_LT, IsHandled);
                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
                            end;

                        Customer_GT."BET FN Package List"::"Label and Document":
                            begin
                                PackageHeader_LT := PackageHeader_GT;
                                PackageHeader_LT.SetRecFilter();
                                Report.RunModal(Report::"BET FN Package Content Label", true, false, PackageHeader_LT);

                                Clear(PackageHeader_LT);
                                PackageHeader_LT := PackageHeader_GT;
                                PackageHeader_LT.SetRecFilter();

                                IsHandled := false;
                                OnEvaluateInputPrintPackageContentListLabelAndDocument(PackageHeader_LT, IsHandled);
                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
                            end;
                    end;

                    //Versandaukfleber (UPS etc.)
                    PackageHeader_LT.PrintShippingAgentLabel(PackageHeader_GT, true);

                    Hint_G := StrSubstNo(WeightSavedToPackageTxt, Weight_L, PackageHeader_GT."No.");
                    ClearValues(4);
                end else
                    ClearValues(3);
                exit;
            end else begin
                SetError(StrSubstNo(NoValidWeightTxt, Input_G));
                ClearValues(3);
                exit;
            end;

        ClearValues(5);                                                          // ungültiger Wert
    end;

    procedure GetItem(ItemNo_P: Code[20]): Boolean
    var
        ItemNotFoundTxt: Label 'Item %1 not found', Comment = '%1';
    begin
        if not Item_GT.Get(ItemNo_P) then begin
            SetError(StrSubstNo(ItemNotFoundTxt, ItemNo_P));
            ClearValues(2);
            exit(false);
        end;
        // if Multiplier_G > 1 then begin
        //     /*aktuell nicht verwendet!
        //     if not Item_GT."Whs. Shipm. Scanfactor allowed" then begin
        //       SetError(StrSubstNo(Text036,ItemNo_P));
        //       ClearValues(2);
        //       exit(false);
        //     end;
        //     */
        // end;
        exit(true);

    end;

    procedure GetColour(Colour_P: Code[20]): Boolean
    var
        ColourNotFoundTxt: Label 'Colour %1 not found', Comment = '%1';
    begin
        if not Colour_GT.Get(Colour_P) then begin
            SetError(StrSubstNo(ColourNotFoundTxt, Colour_P));
            ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;

    procedure GetSize(Size_P: Code[20]): Boolean
    var
        SizeNotFoundTxt: Label 'Size %1 not found', Comment = '%1';
    begin
        if not Size_GT.Get(Size_P) then begin
            SetError(StrSubstNo(SizeNotFoundTxt, Size_P));
            ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;

    procedure PackageLookUp(OpenThisPackage_P: Code[20])
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHasNoPackageTypeTxt: Label 'Package %1 has no package type', Comment = '%1';
        PackageDoesNotExistTxt: Label 'Package %1 does not exist', Comment = '%1';
        ManualPackageChoiceAbortedTxt: Label 'Manual Package Choice aborted';
        PackageTypeDoesNotExistTxt: Label 'Package type %1 does not exist', Comment = '%1';
    begin
        ErrorMsg_G := '';
        Hint_G := '';
        Input_G := '';

        if WarehouseShipmentHeader_GT."No." = '' then begin
            SetError(ScanWhseShipFirstTxt);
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
                SetError(StrSubstNo(NopackagesAvailForShipTxt, WarehouseShipmentHeader_GT."No."));
                ClearValues(1);
                exit;
            end;
            if PackageHeader_LT.Count() > 1 then begin
                if Page.RunModal(0, PackageHeader_LT) <> Action::LookupOK then begin
                    SetError(ManualPackageChoiceAbortedTxt);
                    ClearValues(1);
                    exit;
                end;
            end else
                PackageHeader_LT.FindFirst();
            if not PackageHeader_GT.Get(PackageHeader_LT."No.") then begin
                SetError(StrSubstNo(PackageDoesNotExistTxt, PackageHeader_LT."No."));
                ClearValues(1);
                exit;
            end;
            if PackageHeader_GT."Shipping Unit" = '' then begin
                SetError(StrSubstNo(PackageHasNoPackageTypeTxt, PackageHeader_GT."No."));
                ClearValues(1);
                exit;
            end;
            if not ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit") then begin
                SetError(StrSubstNo(PackageTypeDoesNotExistTxt, PackageHeader_GT."Shipping Unit"));
                ClearValues(1);
                exit;
            end;
            PackageHeader_GT.CalcFields(Quantity);
            Hint_G := StrSubstNo(ChosenPackageManuallyTxt, PackageHeader_GT."No.");
            ClearValues(2);
        end else
            ClearValues(1);
    end;

    procedure OpenShipmentForPosting()
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            if not CheckBeforePosting(false) then
                exit;
            Page.Run(Page::"Warehouse Shipment", WarehouseShipmentHeader_GT);
        end else
            SetError(ScanWhseShipFirstTxt);
    end;

    procedure OpenShipment()
    begin
        //BEDAV bf LT 03.03.16...
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            Page.RunModal(Page::"Warehouse Shipment", WarehouseShipmentHeader_GT);
            WarehouseShipmentHeader_GT.Get(WarehouseShipmentHeader_GT."No.");
        end else
            SetError(ScanWhseShipFirstTxt);
        //...BEDAV bf LT 03.03.16
    end;

    procedure DirectShipmentPosting()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        WhsShipmentAdInform_LP: Page "BET FN Warehouse Shpt Add Info";
        PackWithNoWeight_L: Integer;
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            if not PackageHeader_LT.FindSet() then begin
                SetError(StrSubstNo(NopackagesAvailForShipTxt, WarehouseShipmentHeader_GT."No."));
                exit;
            end;
            repeat
                if PackageHeader_LT.Weight = 0 then
                    PackWithNoWeight_L += 1;
            until PackageHeader_LT.Next() = 0;
            if PackWithNoWeight_L > 0 then begin
                SetError(StrSubstNo(PacketsWithoutWeightTxt, PackWithNoWeight_L));
                exit;
            end;
            if not CheckBeforePosting(true) then
                exit;

            Clear(WhsShipmentAdInform_LP);
            WhsShipmentAdInform_LP.SetWhsShipment(WarehouseShipmentHeader_GT);
            WhsShipmentAdInform_LP.RunModal();

            WhseShptLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WhseShptLine_LT.FindSet();

            Clear(WhsePostShipmentFN_LC);
            WhsePostShipmentFN_LC.BETFNSetCreateInvoice(true);
            WhsePostShipmentFN_LC.SetPostingSettings(true);
            WhsePostShipmentFN_LC.SetPrint(false);
            OnDirectShipmentPosting_OnBeforeWhsePostShipFNRun(PackageHeader_LT, WhseShptLine_LT, WhsePostShipmentFN_LC);
            WhsePostShipmentFN_LC.Run(WhseShptLine_LT);
            WhsePostShipmentFN_LC.GetResultMessage();

            ClearValues(0);
        end else
            SetError(ScanWhseShipFirstTxt);
    end;

    procedure CheckBeforePosting(ShowError_P: Boolean): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackWithNoWeight_L: Integer;
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
        NoPackageScannedForWhseShipQst: Label 'There was no package scanned for Whse. Shipment %1.\Do you want to continue?', Comment = '%1';
        WhseShipNotFullyScannedQst: Label 'The Whse. Shipment %1 has not been fully scanned.\\Remaining Qty.: %2\\Do you want to under deliver?', Comment = '%1 %2';
        PacketsWithoutWeightQst: Label 'There are %1 packets without weight.\Back to the scanning mask?', Comment = '%1';
    begin
        UpdateQuantities();
        if PackageCount_G = 0 then
            if ShowError_P then begin
                SetError(StrSubstNo(NopackagesAvailForShipTxt, WarehouseShipmentHeader_GT."No."));
                exit(false);
            end else
                if not Confirm(NoPackageScannedForWhseShipQst, false, WarehouseShipmentHeader_GT."No.") then
                    exit(false);
        if QtyTotalToPack_G > 0 then
            /*
            if not UserSetup_LT.Get(UserId()) then begin
              SetError(StrSubstNo(Text002_L,USERID));
              exit(false);
            end;
            if not UserSetup_LT."Allow Underdel. Shipment" then begin
              SetError(StrSubstNo(Text003_L,USERID));
              exit(false);
            end;
            */
            if not Confirm(WhseShipNotFullyScannedQst, false, WarehouseShipmentHeader_GT."No.", QtyTotalToPack_G) then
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
                SetError(StrSubstNo(PacketsWithoutWeightTxt, WarehouseShipmentHeader_GT."No."));
                exit(false);
            end else
                if Confirm(PacketsWithoutWeightQst, true, PackWithNoWeight_L) then
                    exit(false);

        exit(true);

    end;

    local procedure GetTextEanQtyRemOfTotal(): Text
    var
        QtyEanTxt: Label '%1 / %2', Comment = '%1 %2';
    begin
        if (QtyEanPacked_G + QtyEanTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(QtyEanTxt, QtyEanPacked_G, QtyEanTotal_G));
    end;

    local procedure GetTextQtyRemOfTotal(): Text
    var
        QtyEanTxt: Label '%1 / %2', Comment = '%1 %2';
    begin
        if (QtyTotalPacked_G + QtyTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(QtyEanTxt, QtyTotalPacked_G, QtyTotal_G));
    end;

    procedure SetParameter(OpenShipment_P: Code[20]; OpenPackage_P: Code[20])
    begin
        OpenShipment_G := OpenShipment_P;
        OpenPackage_G := OpenPackage_P;
    end;

    procedure SetFormTopMost(NewTopMost_P: Boolean): Boolean
    begin
        // bringt die Windows Form in den Modus "always on top" - kein modales Fenster
        CurrPage.Activate();

        exit(false);
    end;

    local procedure UpdatePackageType()
    var
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
    begin
        Clear(GeneralScanMgt_LC);
        GeneralScanMgt_LC.UpdatePackageTypeOnPackage(PackageHeader_GT);

        if PackageHeader_GT."Shipping Unit" <> '' then
            ShippingUnit_LT.Get(PackageHeader_GT."Shipping Unit");
    end;

    // [value-added-services]
    local procedure GetValueAddedServices(Type_P: Option Document,Item)
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        BETFNValueAddedServAssLt_LP: Page "BET FN Value Added Serv Ass Lt";
    begin
        case Type_P of
            Type_P::Document:
                begin
                    ValueAddedServicesAssigned_LT.Reset();
                    ValueAddedServicesAssigned_LT.FilterGroup(4);
                    ValueAddedServicesAssigned_LT.SetRange("Source Table", Database::"Warehouse Shipment Header");
                    ValueAddedServicesAssigned_LT.SetRange("Source SystemId", WarehouseShipmentHeader_GT.SystemId);
                    ValueAddedServicesAssigned_LT.FilterGroup(0);
                end;
            Type_P::Item:
                begin
                    WarehouseShipmentLine_LT.Reset();
                    WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
                    WarehouseShipmentLine_LT.SetRange("Item No.", EAN_GT."Item No.");
                    if WarehouseShipmentLine_LT.FindFirst() then;

                    ValueAddedServicesAssigned_LT.Reset();
                    ValueAddedServicesAssigned_LT.FilterGroup(4);
                    ValueAddedServicesAssigned_LT.SetRange("Source Table", Database::"Warehouse Shipment Line");
                    ValueAddedServicesAssigned_LT.SetRange("Source SystemId", WarehouseShipmentLine_LT.SystemId);
                    ValueAddedServicesAssigned_LT.FilterGroup(0);
                end;
        end;

        BETFNValueAddedServAssLt_LP.SetTableView(ValueAddedServicesAssigned_LT);
        BETFNValueAddedServAssLt_LP.Run();
    end;

    procedure SetInput(ExternalInput: Text)
    begin
        Input_G := ExternalInput;
    end;

    local procedure ScanConfirmSound()
    begin
        if PlayScanConfirmSound then
            CurrPage.BETADDSoundHandler.Play("BET ADD AudioType"::Success);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDirectShipmentPosting_OnBeforeWhsePostShipFNRun(var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetCustomer(Customer: Record Customer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputOnAfterSetHintWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(true, false)]
    procedure OnScanCodeWeightBeforeExit()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentListDocument(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentListLabelAndDocument(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnOpenPage(var TopMost: Boolean)
    begin
    end;
}

