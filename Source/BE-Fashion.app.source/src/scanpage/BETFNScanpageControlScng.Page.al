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
    Caption = 'Whse. Shipment Scanpage';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(ScanFrame)
            {
                Caption = 'Scan Value';
                usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
                {
                }

                usercontrol(BETADDFocusHandler; "BET ADD FocusHandler")
                {

                    Visible = false;
                    trigger OnReady()
                    begin
                        CurrPage.BETADDFocusHandler.Focus('Input');
                    end;
                }

                field(Input; Input_G)
                {
                    ToolTip = 'Specifies the Input.';
                    Caption = 'Input';
                    Editable = InputIsEditable_G;
                    QuickEntry = true;


                    trigger OnValidate()
                    begin
                        EvaluateInput();
                        MultiplierEditable_G := true;

                        if not TopMost_G then
                            TopMost_G := SetFormTopMost(true);
                    end;
                }
                field(Multiplier_N; Multiplier_G)
                {
                    ToolTip = 'Specifies the EAN.';
                    BlankZero = true;
                    Caption = 'Input EAN';
                    Editable = MultiplierIsEditable_G;
                    MinValue = 1;
                    QuickEntry = false;
                    Visible = MultiplierEditable_G;

                    trigger OnValidate()
                    begin
                        Input_G := '';

                        //BEDAV bf LT 03.03.16...
                        MultiplierIsEditable_G := false;
                        InputIsEditable_G := true;
                        //...BEDAV bf LT 03.03.16
                    end;
                }
                field("Error Msg"; ErrorMsg_G)
                {
                    ToolTip = 'Specifies the Error Message.';
                    Caption = 'Error Msg.';
                    Editable = false;
                    QuickEntry = false;
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field(Hint; Hint_G)
                {
                    ApplicationArea = All;
                    QuickEntry = false;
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
                        ToolTip = 'Specifies the Warehouse Shipment No.';
                        Caption = 'Whse. Shipment No.';
                        Editable = false;
                    }
                    field("Shipping Agent Code"; WarehouseShipmentHeader_GT."Shipping Agent Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Code.';
                        Caption = 'Shipping Agent';
                        Editable = false;
                    }
                    field("Shipping Agent Service Code"; WarehouseShipmentHeader_GT."Shipping Agent Service Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Service Code.';
                        Caption = 'Shipping Agent Service Code';
                        Editable = false;
                    }
                    field("Customer No."; Customer_GT."No.")
                    {
                        ToolTip = 'Specifies the Customer No.';
                        Caption = 'Customer No.';
                        Editable = false;
                    }
                    field("Customer_GT.Name"; Customer_GT.Name)
                    {
                        ToolTip = 'Specifies the Customer Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("Qty. Total To Pack"; QtyTotalToPack_G)
                    {
                        ToolTip = 'Specifies the Total Quantity To Pack.';
                        BlankZero = true;
                        Caption = 'Total Whs. Ship. to pick';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                    }
                    field(TotalQuantity; GetTextQtyRemOfTotal())
                    {
                        ToolTip = 'Specifies the total Quantity.';
                        Caption = 'Qty. packed / Total Qty.';
                        Editable = false;
                    }
                    field("Package Count"; PackageCount_G)
                    {
                        ToolTip = 'Specifies the number of Packages.';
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
                        ToolTip = 'Specifies the Ship-to Name.';
                        Caption = 'Ship-to Name';
                        Editable = false;
                    }
                    field("Ship-to Name 2"; WarehouseShipmentHeader_GT."BET FN Ship To Name 2")
                    {
                        ToolTip = 'Specifies the Ship-to Name 2.';
                        Caption = 'Ship-to Name 2';
                        Editable = false;
                    }
                    field("Ship-to Address Col"; WarehouseShipmentHeader_GT."BET FN Ship To Address")
                    {
                        ToolTip = 'Specifies the Ship-to Address Col.';
                        Caption = 'Ship-to Address';
                        Editable = false;
                    }
                    field("Ship-to Address 2"; WarehouseShipmentHeader_GT."BET FN Ship To Address 2")
                    {
                        ToolTip = 'Specifies the Ship-to Address 2.';
                        Caption = 'Ship-to Address 2';
                        Editable = false;
                    }
                    field("Ship-to Post Code"; WarehouseShipmentHeader_GT."BET FN Ship To Posting Code")
                    {
                        ToolTip = 'Specifies the Ship-to Post Code.';
                        Caption = 'Ship-to Post Code';
                        Editable = false;
                    }
                    field("Ship-to City"; WarehouseShipmentHeader_GT."BET FN Ship To City")
                    {
                        ToolTip = 'Specifies the Ship-to City.';
                        Caption = 'Ship-to City';
                        Editable = false;
                    }
                    field("Ship-to Country/Region Code"; WarehouseShipmentHeader_GT."BET FN Ship To Cntry Rgn Code")
                    {
                        ToolTip = 'Specifies the Ship-to Country/Region Code.';
                        Caption = 'Ship-to Country/Region Code';
                        Editable = false;
                    }
                }
                group("Package Informations")
                {
                    Caption = 'Package Information';
                    field("ShippingUnit_GT.Code"; ShippingUnit_GT.Code)
                    {
                        ToolTip = 'Specifies the Package Type.';
                        Caption = 'Package Type';
                        Editable = false;
                    }
                    field("ShippingUnit_GT.Description"; ShippingUnit_GT.Description)
                    {
                        ToolTip = 'Specifies the Package Type Description.';
                        Caption = 'Package Type Descr.';
                        Editable = false;
                    }
                    field("Package No."; PackageHeader_GT."No.")
                    {
                        ToolTip = 'Specifies the Package No.';
                        Caption = 'Package No.';
                        Editable = false;
                    }
                    field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
                    {
                        ToolTip = 'Specifies the Package Weight.';
                        BlankZero = true;
                        Caption = 'Package Weight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
                    {
                        ToolTip = 'Specifies the Items in Package.';
                        BlankZero = true;
                        Caption = 'Items in Package';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
                group("Item Informations")
                {
                    Caption = 'Item Information';
                    field("Item No."; Item_GT."No.")
                    {
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("Item No. 2"; Item_GT."No. 2")
                    {
                        ToolTip = 'Specifies the Item No. 2.';
                        Caption = 'Item No. 2';
                        Editable = false;
                    }
                    field("Item_GT.Description"; Item_GT.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                        Caption = 'Description';
                        Editable = false;
                    }
                    field("Colour_GT.Code"; Colour_GT.Code)
                    {
                        ToolTip = 'Specifies the Colour Code.';
                        Caption = 'Colour Code';
                        Editable = false;
                    }
                    field("Colour_GT.Description"; Colour_GT.Description)
                    {
                        ToolTip = 'Specifies the Colour Description.';
                        Caption = 'Colour Description';
                        Editable = false;
                    }
                    field("Size_GT.Code"; Size_GT.Code)
                    {
                        ToolTip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(Total; GetTextEanQtyRemOfTotal())
                    {
                        ToolTip = 'Specifies the Total.';
                        Caption = 'Actual No. / Total';
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                    }
                }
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
        area(Processing)
        {
            group("&Shipment")
            {
                Caption = 'Shipment';
                Image = Shipment;
                action("1 Choose Package manually")
                {
                    Caption = '1 Choose Package manually';
                    ToolTip = '1 Choose Package manually';
                    Image = CopyItem;

                    trigger OnAction()
                    begin
                        PackageLookUp('');
                    end;
                }
                action("2 &Retoure Scanning")
                {
                    Caption = '2 Returns Scan';
                    ToolTip = '2 Returns Scan';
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
                    Caption = '3 Delete Package';
                    ToolTip = '3 Delete Package';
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
                    Caption = '4 Open Whse. Shipment for posting';
                    ToolTip = '4 Open Whse. Shipment for posting';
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
                    Caption = '5 Post Shipment';
                    ToolTip = '5 Post Shipment';
                    Ellipsis = true;
                    Image = PostPrint;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    begin
                        DirectShipmentPosting();
                    end;
                }
                action(CreatePackage_N)
                {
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
                        Clear(IdentificationCard_GT);
                        Clear(ItemReference_GT);
                    end;
                }
                action(PackageWeighing_N)
                {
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
                    Caption = '90 Package modify package type';
                    ToolTip = '90 Package modify package type';
                    Ellipsis = true;
                    Image = UpdateDescription;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    begin
                        UpdatePackageType();
                    end;
                }
                action("95 Update Quantity Factor")
                {
                    Caption = '95 Update Quantity Factor';
                    ToolTip = '95 Update Quantity Factor';
                    Image = UpdateDescription;

                    trigger OnAction()
                    begin
                        //BEDAV bf LT 03.03.16...
                        MultiplierIsEditable_G := true;
                        InputIsEditable_G := false;
                        //...BEDAV bf LT 03.03.16
                    end;
                }
                action("96 Open Whse. Shipment")
                {
                    Caption = '96 Open Whse. Shipment';
                    ToolTip = '96 Open Whse. Shipment';
                    Image = PostedShipment;

                    trigger OnAction()
                    begin
                        //BEDAV bf LT 03.03.16
                        OpenShipment();
                    end;
                }
            }
        }
        area(Reporting)
        {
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
                        Clear(ScanformPackStatistic_GF);
                        ScanformPackStatistic_GF.SetPackage(PackageHeader_GT."No.");
                        ScanformPackStatistic_GF.CalculateValues();
                        ScanformPackStatistic_GF.Run();
                    end;
                }
                action("Package Statistic &Details")
                {
                    Caption = 'Package Statistic Details';
                    ToolTip = 'Package Statistic Details';
                    Image = Statistics;
                    ShortcutKey = 'F6';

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
                    Caption = 'WS Statistic Details';
                    ToolTip = 'WS Statistic Details';
                    Image = Statistics;
                    ShortcutKey = 'F7';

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
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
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
        OpenPageFunction();
        OnAfterOnOpenPage(TopMost_G);
    end;

    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Colour_GT: Record "BET FN Colour";
        EAN_GT: Record "BET FN EAN";
        PackageHeader_GT: Record "BET FN Package Header";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Size_GT: Record "BET FN Sizes Total";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        IdentificationCard_GT: Record "BET FN Identification Card";
        ItemReference_GT: Record "Item Reference";
        GeneralScanMgt_GC: Codeunit "BET FN General Scan Mgt";
        ScanformCreatePackage_GF: Page "BET FN Scanpage Create Package";
        ScanformPackStatistic_GF: Page "BET FN Scanpage Package Stats";
        ScanpagePackageTracking_GF: Page "BET FN Scanpage Package Trkg";
        ScanformPackageWeighing_GF: Page "BET FN Scanpage Package Weight";
        ScanformRetoureScanning_GF: Page "BET FN Scanpage Return Scng";
        ScanformStatistic_GF: Page "BET FN Scnp Whse Shpt Stats";
        InputIsEditable_G: Boolean;
        ModeWeight_G: Boolean;
        MultiplierEditable_G: Boolean;
        MultiplierIsEditable_G: Boolean;
        PlayScanConfirmSound: Boolean;
        PlayScanErrorSound: Boolean;
        ShowCustShipComments_G: Boolean;
        HideMsgAndThrowErr_G: Boolean;
        TopMost_G: Boolean;
        OpenPackage_G: Code[20];
        OpenShipment_G: Code[20];
        QtyEanPacked_G: Decimal;
        QtyEanTotal_G: Decimal;
        QtyTotal_G: Decimal;
        QtyTotalPacked_G: Decimal;
        QtyTotalToPack_G: Decimal;
        Multiplier_G: Integer;
        PackageCount_G: Integer;
        ChosenPackageManuallyTxt: Label 'Chosen package %1 manually', Comment = '%1';
        FieldNotEnteredTxt: Label 'Field %1 in %2 %3 is not entered.', Comment = '%1 %2 %3';
        InvalidValueTxt: Label 'Invalid Value. %1', Comment = '%1';
        NopackagesAvailForShipTxt: Label 'No packages available for Shipment %1', Comment = '%1';
        NoPackageSelectedTxt: Label 'No package selected';
        ScanWhseShipFirstTxt: Label 'Scan a Whse. Shipment first.';
        WeightExpectedTxt: Label 'Weight expected';
        ErrorMsg_G: Text;
        Hint_G: Text;
        Input_G: Text;
        ActualNumberFromTotalText_G: Text[30];

    local procedure CheckWhseShipQty(var WhseShipHeader_PT: Record "Warehouse Shipment Header"; AddQty_P: Integer): Boolean
    var
        QtyForShipExceededTxt: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
    begin
        WhseShipHeader_PT.CalcFields("BET FN Total Quantity", "BET FN Quantity In Package");
        if (WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) > WhseShipHeader_PT."BET FN Total Quantity" then
            SetError(StrSubstNo(QtyForShipExceededTxt, WhseShipHeader_PT."No."));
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
        NoShipLineTxt: Label 'No Ship. Line for %2 %1', Comment = '%1 %2';
        QtyExceededTxt: Label 'Qty. exceeded %1 (max. %2) EAN %3', Comment = '%1 %2 %3';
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

    local procedure CheckReferenceQty(ItemReference_PT: Record "Item Reference"; AddQty_P: Integer): Boolean
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        NoShipLineTxt: Label 'No Ship. Line for %2 %1', Comment = '%1 %2';
        QtyExceededTxt: Label 'Qty. exceeded %1 (max. %2) Reference No. %3', Comment = '%1 %2 %3';
    begin
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemReference_PT."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReference_PT."Variant Code");
        if WarehouseShipmentLine_LT.FindSet(false) then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters(), ItemReference_PT."Item No."));
            exit(false);
        end;

        QtyEanPacked_G := QtyPackage_L;
        QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L += AddQty_P;
        if QtyPackage_L > QtyWhSpt_L then
            SetError(StrSubstNo(QtyExceededTxt, QtyPackage_L, QtyWhSpt_L, ItemReference_PT."Reference No."));

        exit(QtyPackage_L <= QtyWhSpt_L);
    end;

    local procedure CheckIdentQty(IdentificationCard: Record "BET FN Identification Card"; AddQty_P: Integer): Boolean
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        NoShipLineTxt: Label 'No Ship. Line for %2 %1', Comment = '%1 %2';
        QtyExceededTxt: Label 'Qty. exceeded %1 (max. %2) Ident No. %3', Comment = '%1 %2 %3';
    begin
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", IdentificationCard."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", IdentificationCard."Variant Code");
        if WarehouseShipmentLine_LT.FindSet(false) then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters(), IdentificationCard."Item No."));
            exit(false);
        end;

        QtyEanPacked_G := QtyPackage_L;
        QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L += AddQty_P;
        if QtyPackage_L > QtyWhSpt_L then
            SetError(StrSubstNo(QtyExceededTxt, QtyPackage_L, QtyWhSpt_L, IdentificationCard."No."));

        exit(QtyPackage_L <= QtyWhSpt_L);
    end;

    local procedure UpdateQuantities()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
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
            if WarehouseShipmentLine_LT.FindSet(false) then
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
        PackageHeader_GT.GET(GeneralScanMgt_GC.CreatePackageHeader(WarehouseShipmentHeader_GT, ''));
        PackageHeader_GT.SetRecFilter();
        PackageCount_G += 1;
        Commit();
    end;

    local procedure DeletePackage()
    var
        PackageLine_LT: Record "BET FN Package Line";
        PackageLineCheck_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        DeletePackageQst: Label 'Do you want to delete the package %1?', Comment = '%1';
        LinesExistDeletePackageQst: Label 'Lines exists for package.\Delete the package?';
    begin
        if PackageHeader_GT."No." = '' then begin
            SetError(NoPackageSelectedTxt);
            exit;
        end;

        if not ConfirmManagement.GetResponse(StrSubstNo(DeletePackageQst, PackageHeader_GT."No."), false) then
            exit;

        PackageLineCheck_LT.Reset();
        PackageLineCheck_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if not PackageLineCheck_LT.IsEmpty() then
            if not ConfirmManagement.GetResponse(LinesExistDeletePackageQst, false) then
                exit;

        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if PackageLine_LT.FindSet(false) then
            repeat
                LogisticMgt_LC.ScannEANRetourePackage(PackageHeader_GT, PackageLine_LT."EAN-Code", PackageLine_LT.Quantity);
            until PackageLine_LT.Next() = 0;

        PackageHeader_GT.Delete(true);
        ClearValues(1);
        UpdateQuantities();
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

    end;

    local procedure SetError(ErrorMsg_P: Text)
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ErrorMsg_G := ErrorMsg_P;
        if PlayScanErrorSound then
            CurrPage.BETADDSoundHandler.Play("BET ADD AudioType"::ErrorScan);

        /*
        case XXX."Whse. Shipm. Scan Error Sound" of
          XXX."Whse. Shipm. Scan Error Sound"::"1"    : SystemSounds_L.Asterisk.Play();
          XXX."Whse. Shipm. Scan Error Sound"::"2"        : SystemSounds_L.Beep.Play();
          XXX."Whse. Shipm. Scan Error Sound"::"3" : SystemSounds_L.Exclamation.Play;
          XXX."Whse. Shipm. Scan Error Sound"::"4"        : SystemSounds_L.Hand.Play();
          XXX."Whse. Shipm. Scan Error Sound"::"5"    : SystemSounds_L.Question.Play();
        else
        */
        if HideMsgAndThrowErr_G then
            error(ErrorMsg_G);  // needed for automatic testing
        while not ConfirmManagement.GetResponse(ErrorMsg_G, false) do;

    end;

    procedure SetHideMessageAndTrowErrorIfThereIsAny(NewHideMessage_P: boolean)
    begin
        HideMsgAndThrowErr_G := NewHideMessage_P;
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

    /// <summary>
    /// CheckPackageType.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckPackageType(): Boolean
    var
        ScanPackageTypeFirstTxt: Label 'Scan package type first or select package manually.';
    begin
        if ShippingUnit_GT.Code = '' then begin
            if (BETFNBEWarehouseSetup."Main ScanPage Default ShipUnit" <> '') and (PackageHeader_GT."No." = '') then begin
                ShippingUnit_GT.get(BETFNBEWarehouseSetup."Main ScanPage Default ShipUnit");
                CreatePackage();
            end;
            if ShippingUnit_GT.Code = '' then begin
                SetError(ScanPackageTypeFirstTxt);
                exit(false);
            end;
        end;
        exit(true);
    end;

    /// <summary>
    /// CheckPackage.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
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

    /// <summary>
    /// CheckWeight.
    /// </summary>
    /// <param name="Weight_P">Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckWeight(Weight_P: Decimal): Boolean
    var
        EnterWeightTxt: Label 'Enter the weight';
        WeightMustNotBeNegativeTxt: Label 'The weight must not be negative';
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

    /// <summary>
    /// CheckStep.
    /// </summary>
    /// <param name="Step_P">Integer.</param>
    /// <param name="Input_P">Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckStep(Step_P: Integer; Input_P: Text): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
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

    /// <summary>
    /// EvaluateInput.
    /// </summary>
    procedure EvaluateInput()
    var
        EAN_LT: Record "BET FN EAN";
        PackageHeader_LT: Record "BET FN Package Header";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        IdentificationCard: Record "BET FN Identification Card";
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        PackageLine_LT: Record "BET FN Package Line";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        IsHandled: Boolean;
        CreatePackage_L: Boolean;
        Weight_L: Decimal;
        NoValidWeightTxt: Label 'No valid weight: %1', Comment = '%1';
        PackageTypeScannedTxt: Label 'Package Type %1 scanned', Comment = '%1';
        QtyOfItemScannedTxt: Label 'Qty. %1 of item %2 scanned into package', Comment = '%1 %2';
        WeightSavedToPackageTxt: Label 'Weight %1 saved to package %2', Comment = '%1 %2';
        WhseShipScannedTxt: Label 'Whse. Ship. %1 scanned', Comment = '%1';
    begin
        MultiplierEditable_G := false;
        ErrorMsg_G := '';
        Hint_G := '';
        if Input_G = '' then
            exit;

        if StrLen(Input_G) <= MaxStrLen(PackageHeader_GT."No.") then
            if PackageHeader_GT.Get(Input_G) then begin                                 // Package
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
            if WarehouseShipmentHeader_LT.Get(Input_G) then begin                       // Whse. Shipment
                if CheckStep(1, Input_G) then begin
                    WarehouseShipmentHeader_GT := WarehouseShipmentHeader_LT;
                    GetCustomer();
                    UpdateQuantities();
                    ClearValues(1);
                    Hint_G := StrSubstNo(WhseShipScannedTxt, WarehouseShipmentHeader_GT."No.");
                    if BETFNBEWarehouseSetup."ShipScanPage select open Pack." and (PackageHeader_GT."No." = '') then begin
                        PackageHeader_GT.Reset();
                        PackageHeader_GT.SetRange("Shipment no.", WarehouseShipmentHeader_GT."No.");
                        PackageHeader_GT.SetRange(status, PackageHeader_GT.Status::Open);
                        if PackageHeader_GT.FindLast() then begin
                            PackageHeader_GT.CalcFields(Quantity);
                            ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit");
                            ClearValues(2);
                        end;
                    end;
                    OnEvaluateInputOnAfterSetHintWhseShipment(WarehouseShipmentHeader_GT);
                    ScanConfirmSound();
                end else
                    ClearValues(0);

                exit;
            end;

        if not ModeWeight_G then
            if StrLen(Input_G) <= MaxStrLen(ShippingUnit_LT.Code) then
                if ShippingUnit_LT.Get(Input_G) then begin                              // Package Tye
                    if CheckStep(2, Input_G) then begin
                        if (ShippingUnit_GT.Code = ShippingUnit_LT.Code) and (ShippingUnit_LT.Code <> '') and (PackageHeader_GT."No." <> '') then begin
                            PackageLine_LT.Reset();
                            PackageLine_LT.setrange("Document No.", PackageHeader_GT."No.");
                            CreatePackage_L := not PackageLine_LT.isempty; // do not create repeatedly new empty packages if the same shipping unit code is scanned over and over
                        end else
                            CreatePackage_L := true;

                        if CreatePackage_L then begin
                            ShippingUnit_GT := ShippingUnit_LT;
                            CreatePackage();
                            Hint_G := StrSubstNo(PackageTypeScannedTxt, ShippingUnit_GT.Code);
                            if BETFNBEWarehouseSetup."ShipScanPage Print Pack.DefLbl" then
                                PackageHeader_GT.PrintDefaultLabel(PackageHeader_GT, false);
                        end;
                        ClearValues(2);
                        ScanConfirmSound();
                    end else
                        ClearValues(1);
                    exit;
                end;

        if StrLen(Input_G) <= MaxStrLen(BETFNBEWarehouseSetup."Scan Code Weight") then
            if Input_G = BETFNBEWarehouseSetup."Scan Code Weight" then begin            // Mode Weight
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
            if EAN_LT.Get(Input_G) then begin                                           // GTIN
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

        if BETFNBEWarehouseSetup."Main ScanPage enable Ident No." then
            if StrLen(Input_G) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(Input_G) then begin                         // Ident No.
                    if CheckStep(3, Input_G) then begin
                        if not GetItem(IdentificationCard."Item No.") then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not GetColour(IdentificationCard.Colour) then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not GetSize(IdentificationCard.Size) then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not CheckIdentQty(IdentificationCard, Multiplier_G) then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not CheckWhseShipQty(WarehouseShipmentHeader_GT, Multiplier_G) then begin
                            ClearValues(2);
                            exit;
                        end;
                        IdentificationCard_GT := IdentificationCard;
                        CheckCreateReservationEntry(IdentificationCard, Multiplier_G);
                        GeneralScanMgt_LC.ScanIdentNoToPackage(PackageHeader_GT, IdentificationCard, Multiplier_G);
                        Hint_G := StrSubstNo(QtyOfItemScannedTxt, Multiplier_G, Item_GT."No.");
                        UpdateQuantities();
                        ClearValues(3);
                        ScanConfirmSound();
                    end else
                        ClearValues(2);
                    exit;
                end;

        if BETFNBEWarehouseSetup."Main ScanPage enable Ident No." then                  // Reference No.
            if StrLen(Input_G) <= MaxStrLen(ItemReference."Reference No.") then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", Input_G);
                ItemReference.SetFilter("Variant Code", '<>%1', '');
                OnBeforeTryToFindScanValueInItemReferences(WarehouseShipmentHeader_GT, PackageHeader_GT, ItemReference, Input_G);
                if ItemReference.FindSet() and (ItemReference.Next() = 0) then begin  // the reference should be unique       
                    if CheckStep(3, Input_G) then begin
                        if not GetItem(ItemReference."Item No.") then begin
                            ClearValues(2);
                            exit;
                        end;
                        ItemVariant.get(ItemReference."Item No.", ItemReference."Variant Code");
                        if not GetColour(ItemVariant."BET FN Colour") then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not GetSize(ItemVariant."BET FN Size") then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not CheckReferenceQty(ItemReference, Multiplier_G) then begin
                            ClearValues(2);
                            exit;
                        end;
                        if not CheckWhseShipQty(WarehouseShipmentHeader_GT, Multiplier_G) then begin
                            ClearValues(2);
                            exit;
                        end;
                        ItemReference_GT := ItemReference;
                        GeneralScanMgt_LC.ScanRefNoToPackage(PackageHeader_GT, ItemReference, Multiplier_G);
                        Hint_G := StrSubstNo(QtyOfItemScannedTxt, Multiplier_G, Item_GT."No.");
                        UpdateQuantities();
                        ClearValues(3);
                        ScanConfirmSound();
                    end else
                        ClearValues(2);
                    exit;
                end;
            end;

        if ModeWeight_G then
            if Evaluate(Weight_L, Input_G) then begin                               // weight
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
                        Customer_GT."BET FN Package List"::Label:                   // on label
                            begin
                                PackageHeader_LT := PackageHeader_GT;
                                PackageHeader_LT.SetRecFilter();
                                Report.RunModal(Report::"BET FN Package Content Label", false, false, PackageHeader_LT);
                            end;

                        Customer_GT."BET FN Package List"::Document:                //on paper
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

                    // shipping label (UPS etc.)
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

        ClearValues(5);                                                          // volue not valid
    end;

    /// <summary>
    /// GetItem.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItem(ItemNo_P: Code[20]): Boolean
    var
        ItemNotFoundTxt: Label 'Item %1 not found', Comment = '%1';
    begin
        if not Item_GT.Get(ItemNo_P) then begin
            SetError(StrSubstNo(ItemNotFoundTxt, ItemNo_P));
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

    /// <summary>
    /// GetSize.
    /// </summary>
    /// <param name="Size_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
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

    /// <summary>
    /// PackageLookUp.
    /// </summary>
    /// <param name="OpenThisPackage_P">Code[20].</param>
    procedure PackageLookUp(OpenThisPackage_P: Code[20])
    var
        PackageHeader_LT: Record "BET FN Package Header";
        ManualPackageChoiceAbortedTxt: Label 'Manual Package Choice aborted';
        PackageDoesNotExistTxt: Label 'Package %1 does not exist', Comment = '%1';
        PackageHasNoPackageTypeTxt: Label 'Package %1 has no package type', Comment = '%1';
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

    /// <summary>
    /// OpenShipmentForPosting.
    /// </summary>
    procedure OpenShipmentForPosting()
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            if not CheckBeforePosting(false) then
                exit;
            Page.Run(Page::"Warehouse Shipment", WarehouseShipmentHeader_GT);
        end else
            SetError(ScanWhseShipFirstTxt);
    end;

    /// <summary>
    /// OpenShipment.
    /// </summary>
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

    /// <summary>
    /// DirectShipmentPosting.
    /// </summary>
    procedure DirectShipmentPosting()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
        BETFNC5763WhsePostShipManEH: Codeunit "BET FN C5763WhsePostShipManEH";
        WhsShipmentAdInform_LP: Page "BET FN Warehouse Shpt Add Info";
        PackWithNoWeight_L: Integer;
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            if not PackageHeader_LT.FindSet(false) then begin
                SetError(StrSubstNo(NopackagesAvailForShipTxt, WarehouseShipmentHeader_GT."No."));
                exit;
            end;

            BEWarehouseSetup_LT.Get();
            if not BEWarehouseSetup_LT."Weight Shipment No Weight Che." then begin
                repeat
                    if PackageHeader_LT.Weight = 0 then
                        PackWithNoWeight_L += 1;
                until PackageHeader_LT.Next() = 0;
                if PackWithNoWeight_L > 0 then begin
                    SetError(StrSubstNo(PacketsWithoutWeightTxt, PackWithNoWeight_L));
                    exit;
                end;
            end;
            if not CheckBeforePosting(true) then
                exit;

            Clear(WhsShipmentAdInform_LP);
            WhsShipmentAdInform_LP.SetWhsShipment(WarehouseShipmentHeader_GT);
            WhsShipmentAdInform_LP.RunModal();

            WhseShptLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WhseShptLine_LT.FindSet();

            if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
                // FN Warehouse Shipment Posting
                Clear(WhsePostShipmentFN_LC);
                WhsePostShipmentFN_LC.BETFNSetCreateInvoice(true);
                //WhsePostShipmentFN_LC.SetPostingSettings(true); doppelte VK Rechnungsbuchung
                WhsePostShipmentFN_LC.SetPrint(false);
                OnDirectShipmentPosting_OnBeforeWhsePostShipFNRun(PackageHeader_LT, WhseShptLine_LT, WhsePostShipmentFN_LC);
                WhsePostShipmentFN_LC.Run(WhseShptLine_LT);
                WhsePostShipmentFN_LC.GetResultMessage();
            end else begin
                Clear(WhsePostShipment);
                BETFNWhsePostShptFlags.SetCreateInvoice(true);
                WhsePostShipment.SetPostingSettings(true);
                BETFNWhsePostShptFlags.SetPrintDocuments(false);
                OnDirectShipmentPostingOnBeforeWhsePostShipRun(PackageHeader_LT, WhseShptLine_LT, WhsePostShipment);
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
            SetError(ScanWhseShipFirstTxt);
    end;

    /// <summary>
    /// CheckBeforePosting.
    /// </summary>
    /// <param name="ShowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckBeforePosting(ShowError_P: Boolean): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        PackWithNoWeight_L: Integer;
        NoPackageScannedForWhseShipQst: Label 'There was no package scanned for Whse. Shipment %1.\Do you want to continue?', Comment = '%1';
        PacketsWithoutWeightQst: Label 'There are %1 packets without weight.\Back to the scanning mask?', Comment = '%1';
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
        WhseShipNotFullyScannedQst: Label 'The Whse. Shipment %1 has not been fully scanned.\\Remaining Qty.: %2\\Do you want to under deliver?', Comment = '%1 %2';
    begin
        UpdateQuantities();
        if PackageCount_G = 0 then
            if ShowError_P then begin
                SetError(StrSubstNo(NopackagesAvailForShipTxt, WarehouseShipmentHeader_GT."No."));
                exit(false);
            end else
                if not ConfirmManagement.GetResponse(StrSubstNo(NoPackageScannedForWhseShipQst, WarehouseShipmentHeader_GT."No."), false) then
                    exit(false);
        if QtyTotalToPack_G > 0 then
            if not ConfirmManagement.GetResponse(StrSubstNo(WhseShipNotFullyScannedQst, WarehouseShipmentHeader_GT."No.", QtyTotalToPack_G), false) then
                exit(false);

        BEWarehouseSetup_LT.Get();
        if not BEWarehouseSetup_LT."Weight Shipment No Weight Che." then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            if PackageHeader_LT.FindSet(false) then
                repeat
                    if PackageHeader_LT.Weight = 0 then
                        PackWithNoWeight_L += 1;
                until PackageHeader_LT.Next() = 0;
            if PackWithNoWeight_L > 0 then
                if ShowError_P then begin
                    SetError(StrSubstNo(PacketsWithoutWeightTxt, WarehouseShipmentHeader_GT."No."));
                    exit(false);
                end else
                    if ConfirmManagement.GetResponse(StrSubstNo(PacketsWithoutWeightQst, PackWithNoWeight_L), true) then
                        exit(false);
        end;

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

    /// <summary>
    /// SetParameter.
    /// </summary>
    /// <param name="OpenShipment_P">Code[20].</param>
    /// <param name="OpenPackage_P">Code[20].</param>
    procedure SetParameter(OpenShipment_P: Code[20]; OpenPackage_P: Code[20])
    begin
        // theses variables are used when the page opens to preload the shipment and the package
        OpenShipment_G := OpenShipment_P;
        OpenPackage_G := OpenPackage_P;
    end;

    /// <summary>
    /// SetFormTopMost.
    /// </summary>
    /// <param name="NewTopMost_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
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

    /// <summary>
    /// SetInput.
    /// </summary>
    /// <param name="ExternalInput">Text.</param>
    procedure SetInput(ExternalInput: Text)
    begin
        Input_G := ExternalInput;
    end;

    local procedure ScanConfirmSound()
    begin
        if PlayScanConfirmSound then
            CurrPage.BETADDSoundHandler.Play("BET ADD AudioType"::Success);
    end;

    local procedure CheckCreateReservationEntry(IdentificationCard: Record "BET FN Identification Card"; Multiplier_P: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentLine2: Record "Warehouse Shipment Line";
        BETFNPackageLine: Record "BET FN Package Line";
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        TransferLine: Record "Transfer Line";
        BETFNIdentificationNoMgt: codeunit "BET FN Identification No Mgt";
        AlreadyInPackageErr: Label 'Ident No. %1 was already scanned to package %2.', comment = '%1 = Ident No., %2 = Package No.';
        SrcLnNotFoundErr: Label 'No Source Line with sufficent outstanding qty.not found.';
        VarRec_L: variant;
        FoundLine_L: boolean;
    begin
        BETFNPackageLine.Reset();
        BETFNPackageLine.setrange("shipment no.", WarehouseShipmentHeader_GT."No.");
        BETFNPackageLine.SetRange("Item No.", IdentificationCard."Item No.");
        BETFNPackageLine.SetRange("Variant Code", IdentificationCard."Variant Code");
        case IdentificationCard."Ident Numbers Type" of
            IdentificationCard."Ident Numbers Type"::"Single Ident":
                BETFNPackageLine.SetRange("serial No.", IdentificationCard."No.");
            IdentificationCard."Ident Numbers Type"::"Group Ident":
                BETFNPackageLine.SetRange("Lot No.", IdentificationCard."No.");
        end;
        if not BETFNPackageLine.isempty then
            error(AlreadyInPackageErr, IdentificationCard."No.", BETFNPackageLine."Document No.");

        WarehouseShipmentLine2.Reset();
        WarehouseShipmentLine2.setrange("item no.", IdentificationCard."Item No.");
        WarehouseShipmentLine2.setrange("variant code", IdentificationCard."variant code");
        WarehouseShipmentLine2.setfilter("Qty. Outstanding", '>%1', 0);
        if WarehouseShipmentLine2.findset(false) then
            repeat
                BETFNPackageLine.Reset();
                BETFNPackageLine.setrange("Shipment No.", WarehouseShipmentLine2."No.");
                BETFNPackageLine.setrange("Shipment Line No.", WarehouseShipmentLine2."Line No.");
                BETFNPackageLine.CalCsums(Quantity);
                if BETFNPackageLine.Quantity < WarehouseShipmentLine2."Qty. Outstanding" then begin
                    WarehouseShipmentLine := WarehouseShipmentLine2;
                    FoundLine_L := true;
                end;
            until FoundLine_L or (WarehouseShipmentLine2.next() = 0);
        if FoundLine_L then begin
            case WarehouseShipmentLine."Source Document" of
                WarehouseShipmentLine."Source Document"::"Sales Order":
                    begin
                        SalesLine.get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.");
                        VarRec_L := SalesLine;
                    end;
                WarehouseShipmentLine."Source Document"::"Outbound Transfer":
                    begin
                        TransferLine.get(WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.");
                        VarRec_L := TransferLine;
                    end;
                WarehouseShipmentLine."Source Document"::"Purchase Return Order":
                    begin
                        SalesLine.get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.");
                        VarRec_L := PurchaseLine;
                    end;
            end;
            BETFNIdentificationNoMgt.InsertReservationEntry(VarRec_L, IdentificationCard, Multiplier_P, false);
        end else
            error(SrcLnNotFoundErr);
    end;

    procedure OpenPageFunction()
    var
        BETFNWhseShipControlScan: codeunit "BET FN Whse-Ship Control Scan";
    begin
        // needed for automatic testing tosetup the page like it was startet for real
        BETFNWhseShipControlScan.InitializeVariables(BETFNBEWarehouseSetup, Multiplier_G);

        PlayScanConfirmSound := BETFNBEWarehouseSetup."Play Conf. Sound";
        PlayScanErrorSound := BETFNBEWarehouseSetup."Play Error Sound";
        MultiplierEditable_G := true;

        if OpenShipment_G <> '' then begin
            Input_G := OpenShipment_G;
            EvaluateInput();
        end;
        if OpenPackage_G <> '' then
            PackageLookUp(OpenPackage_G);
        OpenShipment_G := '';
        OpenPackage_G := '';

        ShowCustShipComments_G := false;
        MultiplierIsEditable_G := false;    //BEDAV bf LT 03.03.16
        InputIsEditable_G := true;          //BEDAV bf LT 03.03.16
    end;

    // [Obsolete('Replaced by OnDirectShipmentPostingOnBeforeWhsePostShipRun', '23.1')]
    [IntegrationEvent(false, false)]
    local procedure OnDirectShipmentPosting_OnBeforeWhsePostShipFNRun(var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDirectShipmentPostingOnBeforeWhsePostShipRun(var BETFNPackageHeader: Record "BET FN Package Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var WhsePostShipment: Codeunit "Whse.-Post Shipment")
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

    /// <summary>
    /// OnScanCodeWeightBeforeExit.
    /// </summary>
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTryToFindScanValueInItemReferences(WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header"; PackageHeader_GT: Record "BET FN Package Header"; var ItemReference: Record "Item Reference"; Input_G: Text)
    begin
    end;
}

