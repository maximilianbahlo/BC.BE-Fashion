/// <summary>
/// [scanpage]
/// Modules: [value-added-services]
/// </summary>
page 5407509 "BET FN Scanpage Control Scng"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Whse. Shipment Scanpage';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    Extensible = true;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Colour" = r,
        tabledata "BET FN Identification Card" = r,
        tabledata "BET FN Package Header" = rmd,
        tabledata "BET FN Package Line" = r,
        tabledata "BET FN Shipping Station" = r,
        tabledata "BET FN Shipping Unit" = r,
        tabledata "BET FN Sizes Total" = r,
        tabledata "BET FN Value Added Serv. Ass." = r,
        tabledata "Comment Line" = r,
        tabledata "Customer" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Sales Line" = r,
        tabledata "Transfer Line" = r,
        tabledata "Warehouse Shipment Header" = r,
        tabledata "Warehouse Shipment Line" = r;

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

                field(Input; this.Input_G)
                {
                    ToolTip = 'Specifies the Input.';
                    Caption = 'Input';
                    Editable = InputIsEditable_G;
                    QuickEntry = true;


                    trigger OnValidate()
                    begin
                        this.EvaluateInput();
                        this.MultiplierEditable_G := true;

                        if not this.TopMost_G then
                            this.TopMost_G := this.SetFormTopMost(true);
                    end;
                }
                field(NextScan; this.Instruction_G)
                {
                    ToolTip = 'Specifies the next expected scan action. Please follow the displayed instructions.';
                    ShowCaption = false;
                    Editable = false;
                    QuickEntry = false;
                    Style = Ambiguous;
                    StyleExpr = true;
                }
                field(Multiplier_N; this.Multiplier_G)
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
                        this.Input_G := '';

                        this.MultiplierIsEditable_G := false;
                        this.InputIsEditable_G := true;
                    end;
                }
                field("Error Msg"; this.ErrorMsg_G)
                {
                    ToolTip = 'Specifies the Error Message.';
                    Caption = 'Error Msg.';
                    Editable = false;
                    QuickEntry = false;
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field(Hint; this.Hint_G)
                {
                    QuickEntry = false;
                    ToolTip = 'Specifies the Hint.';
                    Caption = 'Hint';
                    Editable = false;
                }
                field("Shipping Station Code"; this.ShippingStationCode)
                {
                    ToolTip = 'Specifies the Shipping Station Code.';
                    Caption = 'Shipping Station Code';
                    Editable = false;
                    Visible = ShippingStationEnabled;
                }
            }
            group(InfoFrame)
            {
                Caption = 'Information';
                group("Shipment Informations")
                {
                    Caption = 'Shipment Information';
                    field("Whse. Shipment No."; this.WarehouseShipmentHeader."No.")
                    {
                        ToolTip = 'Specifies the Warehouse Shipment No.';
                        Caption = 'Whse. Shipment No.';
                        Editable = false;
                    }
                    field("Shipping Agent Code"; this.WarehouseShipmentHeader."Shipping Agent Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Code.';
                        Caption = 'Shipping Agent';
                        Editable = false;
                    }
                    field("Shipping Agent Service Code"; this.WarehouseShipmentHeader."Shipping Agent Service Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Service Code.';
                        Caption = 'Shipping Agent Service Code';
                        Editable = false;
                    }
                    field("Customer No."; this.Customer_GT."No.")
                    {
                        ToolTip = 'Specifies the Customer No.';
                        Caption = 'Customer No.';
                        Editable = false;
                    }
                    field("Customer_GT.Name"; this.Customer_GT.Name)
                    {
                        ToolTip = 'Specifies the Customer Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("Qty. Total To Pack"; this.QtyTotalToPack_G)
                    {
                        ToolTip = 'Specifies the Total Quantity To Pack.';
                        BlankZero = true;
                        Caption = 'Total Whs. Ship. to pick';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                    }
                    field(TotalQuantity; this.GetTextQtyRemOfTotal())
                    {
                        ToolTip = 'Specifies the total Quantity.';
                        Caption = 'Qty. packed / Total Qty.';
                        Editable = false;
                    }
                    field("Package Count"; this.PackageCount_G)
                    {
                        ToolTip = 'Specifies the number of Packages.';
                        BlankZero = true;
                        Caption = 'Package Count';
                        Editable = false;

                        trigger OnAssistEdit()
                        var
                            PackageHeader: Record "BET FN Package Header";
                            PackageListPage: Page "BET FN Package List";
                        begin
                            if WarehouseShipmentHeader."No." <> '' then begin
                                PackageHeader.SetCurrentKey("Shipment No.");
                                PackageHeader.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
                                if not PackageHeader.IsEmpty() then begin
                                    PackageListPage.SetTableView(PackageHeader);
                                    PackageListPage.Editable(false);
                                    PackageListPage.Run();
                                end;
                            end;
                        end;
                    }
                }
                group("Ship-to Address")
                {
                    Caption = 'Ship-to Address';
                    field("Ship-to Name"; this.WarehouseShipmentHeader."BET FN Ship To Name")
                    {
                        Caption = 'Ship-to Name';
                        Editable = false;
                    }
                    field("Ship-to Name 2"; this.WarehouseShipmentHeader."BET FN Ship To Name 2")
                    {
                        Caption = 'Ship-to Name 2';
                        Editable = false;
                    }
                    field("Ship-to Address Col"; this.WarehouseShipmentHeader."BET FN Ship To Address")
                    {
                        ToolTip = 'Specifies the Ship-to Address Col.';
                        Caption = 'Ship-to Address';
                        Editable = false;
                    }
                    field("Ship-to Address 2"; this.WarehouseShipmentHeader."BET FN Ship To Address 2")
                    {
                        Caption = 'Ship-to Address 2';
                        Editable = false;
                    }
                    field("Ship-to Post Code"; this.WarehouseShipmentHeader."BET FN Ship To Posting Code")
                    {
                        Caption = 'Ship-to Post Code';
                        Editable = false;
                    }
                    field("Ship-to City"; this.WarehouseShipmentHeader."BET FN Ship To City")
                    {
                        Caption = 'Ship-to City';
                        Editable = false;
                    }
                    field("Ship-to Country/Region Code"; this.WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code")
                    {
                        Caption = 'Ship-to Country/Region Code';
                        Editable = false;
                    }
                }
                group("Package Informations")
                {
                    Caption = 'Package Information';
                    field("ShippingUnit_GT.Code"; this.ShippingUnit_GT.Code)
                    {
                        ToolTip = 'Specifies the Package Type.';
                        Caption = 'Package Type';
                        Editable = false;
                    }
                    field("ShippingUnit_GT.Description"; this.ShippingUnit_GT.Description)
                    {
                        ToolTip = 'Specifies the Package Type Description.';
                        Caption = 'Package Type Descr.';
                        Editable = false;
                    }
                    field("Package No."; this.PackageHeader."No.")
                    {
                        ToolTip = 'Specifies the Package No.';
                        Caption = 'Package No.';
                        Editable = false;
                    }
                    field("PackageHeader_GT.Weight"; this.PackageHeader.Weight)
                    {
                        ToolTip = 'Specifies the Package Weight.';
                        BlankZero = true;
                        Caption = 'Package Weight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("PackageHeader_GT.Quantity"; this.PackageHeader.Quantity)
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
                    field("Item No."; this.Item_GT."No.")
                    {
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("Item No. 2"; this.Item_GT."No. 2")
                    {
                        ToolTip = 'Specifies the Item No. 2.';
                        Caption = 'Item No. 2';
                        Editable = false;
                    }
                    field("Item_GT.Description"; this.Item_GT.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                        Caption = 'Description';
                        Editable = false;
                    }
                    field("Colour_GT.Code"; this.Colour_GT.Code)
                    {
                        Caption = 'Colour Code';
                        Editable = false;
                    }
                    field("Colour_GT.Description"; this.Colour_GT.Description)
                    {
                        Caption = 'Colour Description';
                        Editable = false;
                    }
                    field("Size_GT.Code"; this.Size_GT.Code)
                    {
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(Total; this.GetTextEanQtyRemOfTotal())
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
            part(ValueAddedServicesDocument; "BET FN Value Add Serv Ass FB")
            {
                Caption = 'VAS';
                Visible = VASFactboxVisibleDocument;

            }
            part(ValueAddedServicesItem; "BET FN Value Add Serv Ass FB")
            {
                Caption = 'VAS Item';
                Visible = VASFactboxVisibleItem;

            }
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
                    Caption = 'Choose Package manually';
                    ToolTip = 'Enables the page to scan an existing package to further process it.';
                    Image = CopyItem;

                    trigger OnAction()
                    begin
                        this.PackageLookUp('');
                    end;
                }
                action("2 &Retoure Scanning")
                {
                    Caption = 'Unpack Package';
                    ToolTip = 'Opens a new scanpage to unpack items from a package.';
                    Image = UntrackedQuantity;

                    trigger OnAction()
                    begin
                        Clear(this.ScanformRetoureScanning_GF);
                        this.ScanformRetoureScanning_GF.SetParameter(this.WarehouseShipmentHeader."No.", this.PackageHeader."No.");

                        this.ScanformRetoureScanning_GF.RunModal();

                        //Maske mit WA neu initialisieren
                        this.Input_G := this.WarehouseShipmentHeader."No.";
                        this.EvaluateInput();
                        this.GetTextEanQtyRemOfTotal();
                        this.UpdateQuantities();
                        this.GetTextQtyRemOfTotal();
                    end;
                }
                action("3 Delete Package")
                {
                    Caption = 'Delete Package';
                    ToolTip = 'Deletes the selected package.';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        this.DeletePackage();
                        this.Input_G := this.WarehouseShipmentHeader."No.";
                        this.EvaluateInput();
                        this.GetTextEanQtyRemOfTotal();
                        this.UpdateQuantities();
                        this.GetTextQtyRemOfTotal();
                    end;
                }
                action("4 Open Whse. Shipment for posting")
                {
                    Caption = 'Open Whse. Shipment for posting';
                    ToolTip = 'Opens the warehouse shipment only if it is ready for posting.';
                    Enabled = false;
                    Image = PostedShipment;
                    Visible = false;

                    trigger OnAction()
                    begin
                        this.OpenShipmentForPosting();
                    end;
                }
                action("5 P&ost Shipment")
                {
                    Caption = 'Post and Print';
                    ToolTip = 'Posts the shipment and prints the necessary documents.';
                    Ellipsis = true;
                    Image = PostPrint;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    begin
                        this.DirectShipmentPosting();
                    end;
                }
                action(CreatePackage_N)
                {
                    Caption = 'Create Package manually';
                    ToolTip = 'Opens a new scanpage to create a package by scanning a warehouse shipment.';
                    Image = NewItem;

                    trigger OnAction()
                    begin
                        Clear(this.ScanformCreatePackage_GF);
                        this.ScanformCreatePackage_GF.Run();  //MODAL;

                        Clear(this.WarehouseShipmentHeader);
                        Clear(this.PackageHeader);
                        Clear(this.ItemReferenceGTIN);
                        Clear(this.Customer_GT);
                        Clear(this.Item_GT);
                        Clear(this.Colour_GT);
                        Clear(this.Size_GT);
                        Clear(this.ActualNumberFromTotalText_G);
                        Clear(this.IdentificationCard_GT);
                        Clear(this.ItemReference_GT);
                    end;
                }
                action(PackageWeighing_N)
                {
                    Caption = 'Weighting Package';
                    ToolTip = 'Opens a new page to enter the weight of the package.';
                    Image = Balance;

                    trigger OnAction()
                    begin
                        Clear(this.ScanformPackageWeighing_GF);
                        this.ScanformPackageWeighing_GF.Run();  //MODAL;
                    end;
                }
                action(PackageTracking_N)
                {
                    Caption = 'Scan Tracking';
                    ToolTip = 'Opens a new page to scan tracking information for the package.';
                    Image = Track;

                    trigger OnAction()
                    begin
                        Clear(this.ScanpagePackageTracking_GF);
                        this.ScanpagePackageTracking_GF.Run();  //MODAL;
                    end;
                }
                action("90 Package modify package type")
                {
                    Caption = 'Modify Package Type';
                    ToolTip = 'Opens a list of available package types to select from and assign to the package.';
                    Ellipsis = true;
                    Image = UpdateDescription;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    begin
                        this.UpdatePackageType();
                    end;
                }
                action("95 Update Quantity Factor")
                {
                    Caption = 'Modify Quantity Factor';
                    ToolTip = 'Enables the page to update the quantity factor for the scanned items, which is used to assign the items to the correct package.';
                    Image = UpdateDescription;

                    trigger OnAction()
                    begin
                        this.MultiplierIsEditable_G := true;
                        this.InputIsEditable_G := false;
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
                    Caption = 'Package Statistic';
                    ToolTip = 'Opens a page to view general package statistics.';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        Clear(this.ScanformPackStatistic_GF);
                        this.ScanformPackStatistic_GF.SetPackage(this.PackageHeader."No.");
                        this.ScanformPackStatistic_GF.CalculateValues();
                        this.ScanformPackStatistic_GF.Run();
                    end;
                }
                action("Package Statistic &Details")
                {
                    Caption = 'Package Statistic Details';
                    ToolTip = 'Opens a page to view detailed package statistics like the packaged items.';
                    Image = Statistics;
                    ShortcutKey = 'F6';

                    trigger OnAction()
                    var
                        ScanformPackStatisticDet_LF: Page "BET FN Scanpage Pkg Stats Dtl";
                    begin
                        ScanformPackStatisticDet_LF.SetPackageHeader(this.PackageHeader);
                        ScanformPackStatisticDet_LF.CreateLines(this.PackageHeader);
                        ScanformPackStatisticDet_LF.RunModal();
                    end;
                }
                action(Statistic_N)
                {
                    Caption = 'Whse. Shipment Statistic';
                    ToolTip = 'Opens a page to view general statistics of the assigned warehouse shipment.';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        Clear(this.ScanformStatistic_GF);
                        this.ScanformStatistic_GF.SetWhsShipNo(this.WarehouseShipmentHeader);
                        this.ScanformStatistic_GF.CalculateValues();
                        this.ScanformStatistic_GF.Run();
                    end;
                }
                action("&WS Statistic Details")
                {
                    Caption = 'Whse. Shipment Statistic Details';
                    ToolTip = 'Opens a page to view detailed statistics of the assigned warehouse shipment like the shipped items.';
                    Image = Statistics;
                    ShortcutKey = 'F7';

                    trigger OnAction()
                    var
                        ScanformStatisticDetails_LF: Page "BET FN Scnp Whse Shpt StatsDtl";
                    begin
                        ScanformStatisticDetails_LF.SetWhseShipmentHeader(this.WarehouseShipmentHeader);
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
                ToolTip = 'Opens a page to show the value added services for the shipment and the items.';
                Image = ServiceAccessories;

                trigger OnAction()
                begin
                    this.GetValueAddedServices(0);
                end;
            }

            action("96 Open Whse. Shipment")
            {
                Caption = 'Warehouse Shipment';
                ToolTip = 'Opens the warehouse shipment document related to the current package.';
                Image = PostedShipment;

                trigger OnAction()
                begin
                    this.OpenShipment();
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
                actionref("5 P&ost Shipment_Promoted"; "5 P&ost Shipment")
                {
                }
                actionref("96 Open Whse. Shipment_Promoted"; "96 Open Whse. Shipment")
                {
                }
                actionref("4 Open Whse. Shipment for posting_Promoted"; "4 Open Whse. Shipment for posting")
                {
                }
#pragma warning disable AL0432
                actionref("95 Update Quantity Factor_Promoted"; "95 Update Quantity Factor")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#42565. Pending removal - Warehouse Shipment Scanpage Rework (will be removed in version 27.6)';
                    ObsoleteTag = '27.4';
                    Visible = false;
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

                actionref("2 &Retoure Scanning_Promoted"; "2 &Retoure Scanning")
                {
                }
                actionref("3 Delete Package_Promoted"; "3 Delete Package")
                {
                }
                actionref("90 Package modify package type_Promoted"; "90 Package modify package type")
                {
                }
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
        this.OpenPageFunction();
        this.OnAfterOnOpenPage(this.TopMost_G);
    end;

    trigger OnClosePage()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
    begin
        if BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            BETFNShpgStatFunction.ClosePageFunction();
    end;

    protected var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        PackageHeader: Record "BET FN Package Header";

    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Colour_GT: Record "BET FN Colour";
        ItemReferenceGTIN: Record "Item Reference";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Size_GT: Record "BET FN Sizes Total";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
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
        NextScanShipStationTxt: Label 'Please scan/enter the shipping station.';
        NextScanWhseShptPackageTxt: Label 'Please scan/enter the warehouse shipment or the package.';
        NextScanPackageTypeTxt: Label 'Please scan/enter the package type.';
        NextScanItemTxt: Label 'Please scan/enter the item.';
        NextScanWeightTxt: Label 'Please enter the weight of the package.';
        ErrorMsg_G: Text;
        Hint_G: Text;
        Input_G: Text;
        Instruction_G: Text;
        ActualNumberFromTotalText_G: Text[30];

        ShippingStationCode: Code[10];
        ShippingStationEnabled: Boolean;
        VASFactboxVisibleDocument: Boolean;
        VASFactboxVisibleItem: Boolean;

    local procedure CheckWhseShipQty(var WhseShipHeader_PT: Record "Warehouse Shipment Header"; AddQty_P: Integer): Boolean
    var
        QtyForShipExceededTxt: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
    begin
        WhseShipHeader_PT.CalcFields("BET FN Total Quantity", "BET FN Quantity In Package");
        if (WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) > WhseShipHeader_PT."BET FN Total Quantity" then
            this.SetError(StrSubstNo(QtyForShipExceededTxt, WhseShipHeader_PT."No."));
        exit((WhseShipHeader_PT."BET FN Quantity In Package" + AddQty_P) <= WhseShipHeader_PT."BET FN Total Quantity");
    end;

    /// <summary>
    /// CheckWhseShipAddr.
    /// </summary>
    /// <param name="WhseShipHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckWhseShipAddr(var WhseShipHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        IsHandled, OnBeforeReturnValue : Boolean;
    begin
        IsHandled := false;
        OnBeforeReturnValue := false;
        OnBeforeCheckWhseShipAddr(WhseShipHeader_PT, OnBeforeReturnValue, IsHandled);
        if IsHandled then
            exit(OnBeforeReturnValue);

        // Adressprüfung
        if WhseShipHeader_PT."BET FN Ship To Name" = '' then begin
            this.SetError(StrSubstNo(this.FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Name"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Address" = '' then begin
            this.SetError(StrSubstNo(this.FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Address"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To City" = '' then begin
            this.SetError(StrSubstNo(this.FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To City"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Posting Code" = '' then begin
            this.SetError(StrSubstNo(this.FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Posting Code"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;
        if WhseShipHeader_PT."BET FN Ship To Cntry Rgn Code" = '' then begin
            this.SetError(StrSubstNo(this.FieldNotEnteredTxt, WhseShipHeader_PT.FieldCaption(WhseShipHeader_PT."BET FN Ship To Cntry Rgn Code"), WhseShipHeader_PT.TableCaption(), WhseShipHeader_PT."No."));
            exit(false);
        end;

        exit(true);

    end;

    local procedure CheckGTINQty(ItemReference: Record "Item Reference"; AddQty_P: Integer): Boolean
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        NoShipLineTxt: Label 'No Ship. Line for %2 %1', Comment = '%1 %2';
        QtyExceededTxt: Label 'Qty. exceeded %1 (max. %2) GTIN %3', Comment = '%1 %2 %3';
    begin
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetRange("No.", this.WarehouseShipmentHeader."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemReference."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
        if WarehouseShipmentLine_LT.FindSet() then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            this.SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters(), ItemReference."Item No."));
            exit(false);
        end;

        this.QtyEanPacked_G := QtyPackage_L;
        this.QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L += AddQty_P;
        if QtyPackage_L > QtyWhSpt_L then
            this.SetError(StrSubstNo(QtyExceededTxt, QtyPackage_L, QtyWhSpt_L, ItemReference."Reference No."));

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
        WarehouseShipmentLine_LT.SetRange("No.", this.WarehouseShipmentHeader."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemReference_PT."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReference_PT."Variant Code");
        if WarehouseShipmentLine_LT.FindSet(false) then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            this.SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters(), ItemReference_PT."Item No."));
            exit(false);
        end;

        this.QtyEanPacked_G := QtyPackage_L;
        this.QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L += AddQty_P;
        if QtyPackage_L > QtyWhSpt_L then
            this.SetError(StrSubstNo(QtyExceededTxt, QtyPackage_L, QtyWhSpt_L, ItemReference_PT."Reference No."));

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
        WarehouseShipmentLine_LT.SetRange("No.", this.WarehouseShipmentHeader."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", IdentificationCard."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", IdentificationCard."Variant Code");
        if WarehouseShipmentLine_LT.FindSet(false) then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            this.SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters(), IdentificationCard."Item No."));
            exit(false);
        end;

        this.QtyEanPacked_G := QtyPackage_L;
        this.QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L += AddQty_P;
        if QtyPackage_L > QtyWhSpt_L then
            this.SetError(StrSubstNo(QtyExceededTxt, QtyPackage_L, QtyWhSpt_L, IdentificationCard."No."));

        exit(QtyPackage_L <= QtyWhSpt_L);
    end;

    local procedure UpdateQuantities()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        this.QtyEanPacked_G := 0;
        this.QtyEanTotal_G := 0;
        this.QtyTotalToPack_G := 0;
        this.QtyTotal_G := 0;
        this.QtyTotalPacked_G := 0;

        if this.WarehouseShipmentHeader."No." <> '' then begin
            this.WarehouseShipmentHeader.CalcFields("BET FN Total Quantity Outstd");
            this.QtyTotal_G := this.WarehouseShipmentHeader."BET FN Total Quantity Outstd";

            PackageLine_LT.Reset();
            PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
            PackageLine_LT.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
            PackageLine_LT.CalcSums(Quantity);
            this.QtyTotalPacked_G := PackageLine_LT.Quantity;
            this.QtyTotalToPack_G := this.WarehouseShipmentHeader."BET FN Total Quantity Outstd" - this.QtyTotalPacked_G;

            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
            this.PackageCount_G := PackageHeader_LT.Count();
        end;

        if this.ItemReferenceGTIN."Reference No." <> '' then begin
            WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
            WarehouseShipmentLine_LT.SetRange("No.", this.WarehouseShipmentHeader."No.");
            WarehouseShipmentLine_LT.SetRange("Item No.", this.ItemReferenceGTIN."Item No.");
            WarehouseShipmentLine_LT.SetRange("Variant Code", this.ItemReferenceGTIN."Variant Code");
            if WarehouseShipmentLine_LT.FindSet(false) then
                repeat
                    WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                    this.QtyEanPacked_G += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                    this.QtyEanTotal_G += WarehouseShipmentLine_LT."Qty. Outstanding";
                until WarehouseShipmentLine_LT.Next() = 0;
        end;

        if this.PackageHeader."No." <> '' then
            this.PackageHeader.CalcFields(Quantity);
    end;

    local procedure UpdateVASFilterDocument()
    var
        AssVASTable: Record "BET FN Value Added Serv. Ass.";
        RecRef: RecordRef;
        WarehouseShipmentID: Guid;
    begin
        RecRef.GetTable(WarehouseShipmentHeader);
        WarehouseShipmentID := RecRef.Field(RecRef.SystemIdNo()).Value();

        AssVASTable.Reset();
        AssVASTable.SetRange("Source Table", Database::"Warehouse Shipment Header");
        AssVASTable.SetRange("Source SystemId", WarehouseShipmentID);
        if not AssVASTable.IsEmpty() then begin
            VASFactboxVisibleDocument := true;
            CurrPage.ValueAddedServicesDocument.Page.SetFBFilters(AssVASTable);
        end else
            VASFactboxVisibleDocument := false;
    end;

    local procedure UpdateVASFilterItem()
    var
        AssVASTable: Record "BET FN Value Added Serv. Ass.";
        WhseShipmentLine: Record "Warehouse Shipment Line";
        RecRef: RecordRef;
        ItemID: Guid;
        NoItemFoundTxt: Label 'No Warehouse Shipment Line Found, please check the EAN Code';
    begin

        WhseShipmentLine.Reset();
        WhseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WhseShipmentLine.SetRange("Item No.", ItemReferenceGTIN."Item No.");

        if WhseShipmentLine.FindFirst() then begin
            RecRef.GetTable(WhseShipmentLine);
            ItemID := RecRef.Field(RecRef.SystemIdNo()).Value();
        end else begin
            SetError(NoItemFoundTxt);
            exit;
        end;

        AssVASTable.Reset();
        AssVASTable.SetRange("Source Table", Database::"Warehouse Shipment Line");
        AssVASTable.SetRange("Source SystemId", ItemID);
        if not AssVASTable.IsEmpty() then begin
            VASFactboxVisibleItem := true;
            CurrPage.ValueAddedServicesItem.Page.SetFBFilters(AssVASTable);
        end else
            VASFactboxVisibleItem := false;

    end;

    local procedure CreatePackage()
    begin
        Clear(this.PackageHeader);

        this.GeneralScanMgt_GC.SetShippingUnit(this.ShippingUnit_GT.Code);
        this.PackageHeader.Get(this.GeneralScanMgt_GC.CreatePackageHeader(this.WarehouseShipmentHeader, ''));
        this.PackageHeader.SetRecFilter();
        this.PackageCount_G += 1;
        Commit(); // persist the created package header before continuing package scanning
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
        if this.PackageHeader."No." = '' then begin
            this.SetError(this.NoPackageSelectedTxt);
            exit;
        end;

        if not ConfirmManagement.GetResponse(StrSubstNo(DeletePackageQst, this.PackageHeader."No."), false) then
            exit;

        PackageLineCheck_LT.Reset();
        PackageLineCheck_LT.SetRange("Document No.", this.PackageHeader."No.");
        if not PackageLineCheck_LT.IsEmpty() then
            if not ConfirmManagement.GetResponse(LinesExistDeletePackageQst, false) then
                exit;

        PackageLine_LT.SetRange("Document No.", this.PackageHeader."No.");
        if PackageLine_LT.FindSet(false) then
            repeat
                LogisticMgt_LC.ScannEANRetourePackage(this.PackageHeader, CopyStr(PackageLine_LT."GTIN Code", 1, 20), PackageLine_LT.Quantity);
            until PackageLine_LT.Next() = 0;

        this.PackageHeader.Delete(true);
        this.ClearValues(1);
        this.UpdateQuantities();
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
        this.GeneralScanMgt_GC.GetCustNoForWhsShip(this.WarehouseShipmentHeader, CustNo_L, CustFromCompany_L);
        Clear(this.Customer_GT);
        this.Customer_GT.ChangeCompany(CustFromCompany_L);
        if not this.Customer_GT.Get(CustNo_L) then begin
            Clear(this.Customer_GT);
            CurrPage.CustShipCommentsFactBox.Page.SetCustomerFilter('');
            this.ShowCustShipComments_G := false;
        end else begin
            CurrPage.CustShipCommentsFactBox.Page.SetCompany(CustFromCompany_L);
            CurrPage.CustShipCommentsFactBox.Page.SetCustomerFilter(this.Customer_GT."No.");

            CommentLine_LT.Reset();
            CommentLine_LT.SetRange("Table Name", CommentLine_LT."Table Name"::Customer);
            CommentLine_LT.SetRange("No.", this.Customer_GT."No.");
            CommentLine_LT.SetRange("BET FN Picking Document", true);
            CommentLine_LT.ChangeCompany(CustFromCompany_L);
            this.ShowCustShipComments_G := not CommentLine_LT.IsEmpty();
        end;

        this.OnAfterGetCustomer(this.Customer_GT);
    end;

    local procedure ClearValues(Step_P: Integer)
    begin
        case Step_P of
            0: // alles
                begin
                    Clear(this.WarehouseShipmentHeader);
                    Clear(this.Customer_GT);
                    Clear(this.ShippingUnit_GT);
                    Clear(this.PackageHeader);
                    Clear(this.Item_GT);
                    Clear(this.Colour_GT);
                    Clear(this.Size_GT);
                    Clear(this.ItemReferenceGTIN);
                    //Multiplier_G := 1;
                    this.ModeWeight_G := false;
                    this.QtyTotalToPack_G := 0;
                    this.QtyTotalPacked_G := 0;
                    this.QtyTotal_G := 0;
                end;
            1: // Warenausgang
                begin
                    Clear(this.ShippingUnit_GT);
                    Clear(this.PackageHeader);
                    Clear(this.Item_GT);
                    Clear(this.Colour_GT);
                    Clear(this.Size_GT);
                    Clear(this.ItemReferenceGTIN);
                    //Multiplier_G := 1;
                    this.ModeWeight_G := false;
                end;
            2: // Pakettyp
                begin
                    Clear(this.ItemReferenceGTIN);
                    Clear(this.Item_GT);
                    Clear(this.Colour_GT);
                    Clear(this.Size_GT);
                    //Multiplier_G := 1;
                    this.ModeWeight_G := false;
                    this.QtyEanPacked_G := 0;
                    this.QtyEanTotal_G := 0;
                end;
            3: // EAN oder Gewicht-Barcode
                begin
                    this.Multiplier_G := 1;
                    if this.ModeWeight_G then
                        this.Hint_G := this.WeightExpectedTxt;
                end;
            4: // Gewichtseingabe
                begin
                    Clear(this.ShippingUnit_GT);
                    Clear(this.PackageHeader);
                    Clear(this.ItemReferenceGTIN);
                    Clear(this.Item_GT);
                    Clear(this.Colour_GT);
                    Clear(this.Size_GT);
                    //Multiplier_G := 1;
                    this.ModeWeight_G := false;
                    this.QtyEanPacked_G := 0;
                    this.QtyEanTotal_G := 0;
                end;
            5: // ungültiger Wert
                this.SetError(StrSubstNo(this.InvalidValueTxt, this.Input_G));

            10: // Versandplatz
                Clear(Input_G);
        end;
        this.Input_G := '';

    end;

    local procedure SetError(ErrorMsg_P: Text)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ErrorInfo: ErrorInfo;
    begin
        this.ErrorMsg_G := ErrorMsg_P;
        if this.PlayScanErrorSound then
            CurrPage.BETADDSoundHandler.Play("BET ADD AudioType"::ErrorScan);

        if this.HideMsgAndThrowErr_G then begin
            ErrorInfo.Message(this.ErrorMsg_G);
            Error(ErrorInfo);  // needed for automatic testing
        end;

        while not ConfirmManagement.GetResponse(this.ErrorMsg_G, false) do;
    end;

    procedure SetHideMessageAndTrowErrorIfThereIsAny(NewHideMessage_P: Boolean)
    begin
        this.HideMsgAndThrowErr_G := NewHideMessage_P;
    end;

    procedure CheckWhseShipment(): Boolean
    begin
        if this.WarehouseShipmentHeader."No." = '' then begin
            this.SetError(this.ScanWhseShipFirstTxt);
            exit(false);
        end;
        if not this.CheckWhseShipQty(this.WarehouseShipmentHeader, 0) then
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
        if this.ShippingUnit_GT.Code = '' then begin
            if (this.BETFNBEWarehouseSetup."Main ScanPage Default ShipUnit" <> '') and (this.PackageHeader."No." = '') then begin
                this.ShippingUnit_GT.Get(this.BETFNBEWarehouseSetup."Main ScanPage Default ShipUnit");
                this.CreatePackage();
            end;
            if this.ShippingUnit_GT.Code = '' then begin
                this.SetError(ScanPackageTypeFirstTxt);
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
        if this.PackageHeader."No." = '' then begin
            this.SetError(this.NoPackageSelectedTxt);
            exit(false);
        end;
        if not this.PackageHeader.Get(this.PackageHeader."No.") then begin
            this.SetError(StrSubstNo(PackageDoesNotExistTxt, this.PackageHeader."No."));
            this.ClearValues(1);
            exit(false);
        end else
            this.PackageHeader.CalcFields(Quantity);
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
            this.SetError(WeightMustNotBeNegativeTxt);
            exit(false);
        end;
        if Weight_P = 0 then begin
            this.SetError(EnterWeightTxt);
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
            0:  //Paket
                PackageHeader_LT.Get(CopyStr(Input_P, 1, MaxStrLen(PackageHeader_LT."No.")));
            1: // Warenausgang
                begin
                    WarehouseShipmentHeader_LT.Get(CopyStr(Input_P, 1, MaxStrLen(WarehouseShipmentHeader_LT."No.")));
                    if WarehouseShipmentHeader_LT.Status <> WarehouseShipmentHeader_LT.Status::Released then begin
                        this.SetError(StrSubstNo(ShipmentNotReleasedTxt, WarehouseShipmentHeader_LT."No."));
                        exit(false);
                    end;
                    if not this.CheckWhseShipAddr(WarehouseShipmentHeader_LT) then
                        exit(false);
                    if not this.CheckWhseShipQty(WarehouseShipmentHeader_LT, 0) then
                        exit(false);
                end;
            2: // Kartontyp
                if not this.CheckWhseShipment() then
                    exit(false);
            3: // EAN
                begin
                    if not this.CheckWhseShipment() then
                        exit(false);
                    if not this.CheckPackageType() then
                        exit(false);
                    if not this.CheckPackage() then
                        exit(false);
                end;
            4: // Gewicht
                begin
                    if not this.CheckWhseShipment() then
                        exit(false);
                    if not this.CheckPackageType() then
                        exit(false);
                    if not this.CheckPackage() then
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
        ItemReferenceGTIN2: Record "Item Reference";
        PackageHeader_LT: Record "BET FN Package Header";
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        IdentificationCard: Record "BET FN Identification Card";
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        PackageLine_LT: Record "BET FN Package Line";
        ShippingStation: Record "BET FN Shipping Station";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
        BETFNShpgStatFcts: Codeunit "BET FN Shpg Stat Function";
        IsHandled: Boolean;
        CreatePackage_L: Boolean;
        Weight_L: Decimal;
        NoValidWeightTxt: Label 'No valid weight: %1', Comment = '%1';
        PackageTypeScannedTxt: Label 'Package Type %1 scanned', Comment = '%1';
        QtyOfItemScannedTxt: Label 'Qty. %1 of item %2 scanned into package', Comment = '%1 %2';
        WeightSavedToPackageTxt: Label 'Weight %1 saved to package %2', Comment = '%1 %2';
        WhseShipScannedTxt: Label 'Whse. Ship. %1 scanned', Comment = '%1';
        NoShippingStationTxt: Label 'No Shipping Station scanned, please scan Shipping Station first';
        UserAlreadyAssignedTxt: Label 'The current user is already assigned to shipping station %1. Please log out first.', Comment = '%1: ShippingStation.Code';

    begin
        this.MultiplierEditable_G := false;
        this.ErrorMsg_G := '';
        this.Hint_G := '';
        if this.Input_G = '' then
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
                        this.UpdateInstructionText();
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

        if StrLen(this.Input_G) <= MaxStrLen(this.PackageHeader."No.") then begin
            IsHandled := false;
            this.OnBeforeGetPackageHeader(Input_G, IsHandled);
            if not IsHandled then
                if this.PackageHeader.Get(CopyStr(this.Input_G, 1, MaxStrLen(this.PackageHeader."No."))) then begin                                 // Package
                    this.PackageHeader.CalcFields(Quantity);
                    WarehouseShipmentHeader_LT.Get(this.PackageHeader."Shipment No.");
                    if this.CheckStep(1, WarehouseShipmentHeader_LT."No.") then begin
                        this.WarehouseShipmentHeader := WarehouseShipmentHeader_LT;
                        this.GetCustomer();
                        this.UpdateQuantities();
                        this.UpdateVASFilterDocument();
                        this.Hint_G := StrSubstNo(this.ChosenPackageManuallyTxt, this.PackageHeader."No.");
                        this.ShippingUnit_GT.Get(this.PackageHeader."Shipping Unit");
                        this.ClearValues(2);
                        this.ScanConfirmSound();
                        this.UpdateInstructionText();
                    end else
                        this.ClearValues(0);
                    exit;
                end;
        end;

        if StrLen(this.Input_G) <= MaxStrLen(WarehouseShipmentHeader_LT."No.") then
            if WarehouseShipmentHeader_LT.Get(CopyStr(this.Input_G, 1, MaxStrLen(WarehouseShipmentHeader_LT."No."))) then begin                       // Whse. Shipment
                if this.CheckStep(1, this.Input_G) then begin
                    this.WarehouseShipmentHeader := WarehouseShipmentHeader_LT;
                    this.GetCustomer();
                    this.UpdateQuantities();
                    this.UpdateVASFilterDocument();
                    this.ClearValues(1);
                    this.Hint_G := StrSubstNo(WhseShipScannedTxt, this.WarehouseShipmentHeader."No.");
                    if this.BETFNBEWarehouseSetup."ShipScanPage select open Pack." and (this.PackageHeader."No." = '') then begin
                        this.PackageHeader.Reset();
                        this.PackageHeader.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
                        this.PackageHeader.SetRange(Status, this.PackageHeader.Status::Open);
                        if this.PackageHeader.FindLast() then begin
                            this.PackageHeader.CalcFields(Quantity);
                            this.ShippingUnit_GT.Get(this.PackageHeader."Shipping Unit");
                            this.ClearValues(2);
                        end;
                    end;
                    this.OnEvaluateInputOnAfterSetHintWhseShipment(this.WarehouseShipmentHeader);
                    this.ScanConfirmSound();
                    this.UpdateInstructionText();
                end else
                    this.ClearValues(0);

                exit;
            end;

        if not this.ModeWeight_G then
            if StrLen(this.Input_G) <= MaxStrLen(ShippingUnit_LT.Code) then
                if ShippingUnit_LT.Get(CopyStr(this.Input_G, 1, MaxStrLen(ShippingUnit_LT.Code))) then begin                              // Package Tye
                    if this.CheckStep(2, this.Input_G) then begin
                        if (this.ShippingUnit_GT.Code = ShippingUnit_LT.Code) and (ShippingUnit_LT.Code <> '') and (this.PackageHeader."No." <> '') then begin
                            PackageLine_LT.Reset();
                            PackageLine_LT.SetRange("Document No.", this.PackageHeader."No.");
                            CreatePackage_L := not PackageLine_LT.IsEmpty(); // do not create repeatedly new empty packages if the same shipping unit code is scanned over and over
                        end else
                            CreatePackage_L := true;

                        if CreatePackage_L then begin
                            this.ShippingUnit_GT := ShippingUnit_LT;
                            this.CreatePackage();
                            this.Hint_G := StrSubstNo(PackageTypeScannedTxt, this.ShippingUnit_GT.Code);
                            if this.BETFNBEWarehouseSetup."ShipScanPage Print Pack.DefLbl" then
                                this.PackageHeader.PrintDefaultLabel(this.PackageHeader, false);
                        end;
                        this.ClearValues(2);
                        this.ScanConfirmSound();
                        this.UpdateInstructionText();
                    end else
                        this.ClearValues(1);
                    exit;
                end;

        if StrLen(this.Input_G) <= MaxStrLen(this.BETFNBEWarehouseSetup."Scan Code Weight") then
            if this.Input_G = this.BETFNBEWarehouseSetup."Scan Code Weight" then begin            // Mode Weight
                if this.CheckStep(3, this.Input_G) then begin
                    this.ModeWeight_G := true;
                    this.Hint_G := this.WeightExpectedTxt;
                    this.ClearValues(3);
                    this.ScanConfirmSound();
                    this.UpdateInstructionText();
#pragma warning disable AL0432
                    this.OnScanCodeWeightBeforeExit();
#pragma warning restore AL0432
                    this.OnAfterScanCodeWeightBeforeExit();
                    exit;
                end else
                    this.ClearValues(2);
                exit;
            end;

        if StrLen(this.Input_G) <= 20 then begin
            ItemReferenceGTIN2.Reset();
            ItemReferenceGTIN2.BETFNSetGTINReferenceTypeFilter();
            ItemReferenceGTIN2.SetRange("Reference No.", this.Input_G);

            if ItemReferenceGTIN2.FindFirst() then begin
                if this.CheckStep(3, this.Input_G) then begin
                    if not this.GetItem(ItemReferenceGTIN2."Item No.") then begin
                        this.ClearValues(2);
                        exit;
                    end;
                    if not this.GetColour(ItemReferenceGTIN2."BET FN Colour") then begin
                        this.ClearValues(2);
                        exit;
                    end;
                    if not this.CheckGetSize(ItemReferenceGTIN2."BET FN Size") then begin
                        this.ClearValues(2);
                        exit;
                    end;
                    if not this.CheckGTINQty(ItemReferenceGTIN2, this.Multiplier_G) then begin
                        this.ClearValues(2);
                        exit;
                    end;
                    if not this.CheckWhseShipQty(this.WarehouseShipmentHeader, this.Multiplier_G) then begin
                        this.ClearValues(2);
                        exit;
                    end;
                    this.ItemReferenceGTIN := ItemReferenceGTIN2;
                    GeneralScanMgt_LC.ScannEANToPackage(this.PackageHeader, CopyStr(this.ItemReferenceGTIN."Reference No.", 1, 20), this.Multiplier_G);
                    this.Hint_G := StrSubstNo(QtyOfItemScannedTxt, this.Multiplier_G, this.Item_GT."No.");
                    this.UpdateQuantities();
                    this.UpdateVASFilterItem();
                    this.ClearValues(3);
                    this.ScanConfirmSound();
                    this.UpdateInstructionText();
                end else
                    this.ClearValues(2);
                exit;
            end;
        end;

        if this.BETFNBEWarehouseSetup."Main ScanPage enable Ident No." then
            if StrLen(this.Input_G) <= MaxStrLen(IdentificationCard."No.") then
                if IdentificationCard.Get(CopyStr(this.Input_G, 1, MaxStrLen(IdentificationCard."No."))) then begin                         // Ident No.
                    if this.CheckStep(3, this.Input_G) then begin
                        if not this.GetItem(IdentificationCard."Item No.") then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.GetColour(IdentificationCard.Colour) then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.CheckGetSize(IdentificationCard.Size) then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.CheckIdentQty(IdentificationCard, this.Multiplier_G) then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.CheckWhseShipQty(this.WarehouseShipmentHeader, this.Multiplier_G) then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        this.IdentificationCard_GT := IdentificationCard;
                        this.CheckCreateReservationEntry(IdentificationCard, this.Multiplier_G);
                        GeneralScanMgt_LC.ScanIdentNoToPackage(this.PackageHeader, IdentificationCard, this.Multiplier_G);
                        this.Hint_G := StrSubstNo(QtyOfItemScannedTxt, this.Multiplier_G, this.Item_GT."No.");
                        this.UpdateQuantities();
                        this.ClearValues(3);
                        this.ScanConfirmSound();
                        this.UpdateInstructionText();
                    end else
                        this.ClearValues(2);
                    exit;
                end;

        if this.BETFNBEWarehouseSetup."Main ScanPage enable Ref. No." then                  // Reference No.
            if StrLen(this.Input_G) <= MaxStrLen(ItemReference."Reference No.") then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", this.Input_G);
                ItemReference.SetFilter("Variant Code", '<>%1', '');
                this.OnBeforeTryToFindScanValueInItemReferences(this.WarehouseShipmentHeader, this.PackageHeader, ItemReference, this.Input_G);
                if ItemReference.FindSet() and (ItemReference.Next() = 0) then begin  // the reference should be unique       
                    if this.CheckStep(3, this.Input_G) then begin
                        if not this.GetItem(ItemReference."Item No.") then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
                        if not this.GetColour(ItemVariant."BET FN Colour") then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.CheckGetSize(ItemVariant."BET FN Size") then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.CheckReferenceQty(ItemReference, this.Multiplier_G) then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        if not this.CheckWhseShipQty(this.WarehouseShipmentHeader, this.Multiplier_G) then begin
                            this.ClearValues(2);
                            exit;
                        end;
                        this.ItemReference_GT := ItemReference;
                        GeneralScanMgt_LC.ScanRefNoToPackage(this.PackageHeader, ItemReference, this.Multiplier_G);
                        this.Hint_G := StrSubstNo(QtyOfItemScannedTxt, this.Multiplier_G, this.Item_GT."No.");
                        this.UpdateQuantities();
                        this.ClearValues(3);
                        this.ScanConfirmSound();
                        this.UpdateInstructionText();
                    end else
                        this.ClearValues(2);
                    exit;
                end;
            end;

        if this.ModeWeight_G then
            if Evaluate(Weight_L, this.Input_G) then begin                               // weight
                if this.CheckStep(4, this.Input_G) then begin
                    if not this.CheckWeight(Weight_L) then begin
                        this.ClearValues(3);
                        exit;
                    end;

                    this.PackageHeader.Validate(Weight, Weight_L);
                    this.PackageHeader.Modify();
                    this.ScanConfirmSound();
                    this.UpdateInstructionText();
                    Commit(); // persist the updated package before printing the package output
                    case this.Customer_GT."BET FN Package List" of
                        this.Customer_GT."BET FN Package List"::Label:                   // on label
                            begin
                                PackageHeader_LT := this.PackageHeader;
                                PackageHeader_LT.SetRecFilter();
                                Report.RunModal(Report::"BET FN Package Content Label", false, false, PackageHeader_LT);
                            end;

                        this.Customer_GT."BET FN Package List"::Document:                //on paper
                            begin
                                PackageHeader_LT := this.PackageHeader;
                                PackageHeader_LT.SetRecFilter();
                                IsHandled := false;
                                this.OnEvaluateInputPrintPackageContentListDocument(PackageHeader_LT, IsHandled);
                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
                            end;

                        this.Customer_GT."BET FN Package List"::"Label and Document":
                            begin
                                PackageHeader_LT := this.PackageHeader;
                                PackageHeader_LT.SetRecFilter();
                                Report.RunModal(Report::"BET FN Package Content Label", true, false, PackageHeader_LT);

                                Clear(PackageHeader_LT);
                                PackageHeader_LT := this.PackageHeader;
                                PackageHeader_LT.SetRecFilter();

                                IsHandled := false;
                                this.OnEvaluateInputPrintPackageContentListLabelAndDocument(PackageHeader_LT, IsHandled);
                                if not IsHandled then
                                    Report.RunModal(Report::"BET FN Package Content List", false, false, PackageHeader_LT);
                            end;
                    end;

                    // shipping label (UPS etc.)
                    IsHandled := false;
#pragma warning disable AL0432
                    OnBeforePrintShippingAgentLabel(this.PackageHeader, IsHandled);
#pragma warning restore AL0432
                    if not IsHandled then
                        PackageHeader_LT.PrintShippingAgentLabel(this.PackageHeader, true);

                    this.Hint_G := StrSubstNo(WeightSavedToPackageTxt, Weight_L, this.PackageHeader."No.");
                    this.ClearValues(4);
                end else
                    this.ClearValues(3);
                exit;
            end else begin
                this.SetError(StrSubstNo(NoValidWeightTxt, this.Input_G));
                this.ClearValues(3);
                exit;
            end;

        this.ClearValues(5);                                                          // volue not valid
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
        if not this.Item_GT.Get(ItemNo_P) then begin
            this.SetError(StrSubstNo(ItemNotFoundTxt, ItemNo_P));
            this.ClearValues(2);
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
        if not this.Colour_GT.Get(Colour_P) then begin
            this.SetError(StrSubstNo(ColourNotFoundTxt, Colour_P));
            this.ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;

    /// <summary>
    /// GetSize.
    /// </summary>
    /// <param name="Size_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#48402 Pending removal - Size_P has false length (29.5)', '27.5')]
    procedure GetSize(Size_P: Code[20]): Boolean
    var
        SizeNotFoundTxt: Label 'Size %1 not found', Comment = '%1';
    begin
        if not this.Size_GT.Get(Size_P) then begin
            this.SetError(StrSubstNo(SizeNotFoundTxt, Size_P));
            this.ClearValues(2);
            exit(false);
        end else
            exit(true);
    end;

    procedure CheckGetSize(Size_P: Code[10]): Boolean
    var
        SizeNotFoundTxt: Label 'Size %1 not found', Comment = '%1';
    begin
        if not this.Size_GT.Get(Size_P) then begin
            this.SetError(StrSubstNo(SizeNotFoundTxt, Size_P));
            this.ClearValues(2);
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
        this.ErrorMsg_G := '';
        this.Hint_G := '';
        this.Input_G := '';

        if this.WarehouseShipmentHeader."No." = '' then begin
            this.SetError(this.ScanWhseShipFirstTxt);
            exit;
        end;

        if this.CheckStep(2, '') then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.FilterGroup(10);
            PackageHeader_LT.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
            PackageHeader_LT.FilterGroup(0);
            if OpenThisPackage_P <> '' then
                PackageHeader_LT.SetRange("No.", OpenThisPackage_P);
            if PackageHeader_LT.IsEmpty() then begin
                this.SetError(StrSubstNo(this.NopackagesAvailForShipTxt, this.WarehouseShipmentHeader."No."));
                this.ClearValues(1);
                exit;
            end;
            if PackageHeader_LT.Count() > 1 then begin
                if Page.RunModal(0, PackageHeader_LT) <> Action::LookupOK then begin
                    this.SetError(ManualPackageChoiceAbortedTxt);
                    this.ClearValues(1);
                    exit;
                end;
            end else
                PackageHeader_LT.FindFirst();
            if not this.PackageHeader.Get(PackageHeader_LT."No.") then begin
                this.SetError(StrSubstNo(PackageDoesNotExistTxt, PackageHeader_LT."No."));
                this.ClearValues(1);
                exit;
            end;
            if this.PackageHeader."Shipping Unit" = '' then begin
                this.SetError(StrSubstNo(PackageHasNoPackageTypeTxt, this.PackageHeader."No."));
                this.ClearValues(1);
                exit;
            end;
            if not this.ShippingUnit_GT.Get(this.PackageHeader."Shipping Unit") then begin
                this.SetError(StrSubstNo(PackageTypeDoesNotExistTxt, this.PackageHeader."Shipping Unit"));
                this.ClearValues(1);
                exit;
            end;
            this.PackageHeader.CalcFields(Quantity);
            this.Hint_G := StrSubstNo(this.ChosenPackageManuallyTxt, this.PackageHeader."No.");
            this.ClearValues(2);
        end else
            this.ClearValues(1);
    end;

    /// <summary>
    /// OpenShipmentForPosting.
    /// </summary>
    procedure OpenShipmentForPosting()
    begin
        if this.WarehouseShipmentHeader."No." <> '' then begin
            if not this.CheckBeforePosting(false) then
                exit;
            Page.Run(Page::"Warehouse Shipment", this.WarehouseShipmentHeader);
        end else
            this.SetError(this.ScanWhseShipFirstTxt);
    end;

    /// <summary>
    /// OpenShipment.
    /// </summary>
    procedure OpenShipment()
    begin
        if this.WarehouseShipmentHeader."No." <> '' then begin
            Page.RunModal(Page::"Warehouse Shipment", this.WarehouseShipmentHeader);
            this.WarehouseShipmentHeader.Get(this.WarehouseShipmentHeader."No.");
        end else
            this.SetError(this.ScanWhseShipFirstTxt);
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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
        BETFNC5763WhsePostShipManEH: Codeunit "BET FN C5763WhsePostShipManEH";
        WhsePostShipmentYesNoFunc: Codeunit "BET FN WhsePostShpt YesNo Func";
        CreateInvoice_L: Boolean;
        PackWithNoWeight_L: Integer;
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
    begin
        if this.WarehouseShipmentHeader."No." <> '' then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
            if not PackageHeader_LT.FindSet(false) then begin
                this.SetError(StrSubstNo(this.NopackagesAvailForShipTxt, this.WarehouseShipmentHeader."No."));
                exit;
            end;

            BEWarehouseSetup_LT.Get();
            if not BEWarehouseSetup_LT."Weight Shipment No Weight Che." then begin
                repeat
                    if PackageHeader_LT.Weight = 0 then
                        PackWithNoWeight_L += 1;
                until PackageHeader_LT.Next() = 0;
                if PackWithNoWeight_L > 0 then begin
                    this.SetError(StrSubstNo(PacketsWithoutWeightTxt, PackWithNoWeight_L));
                    exit;
                end;
            end;
            if not this.CheckBeforePosting(true) then
                exit;

            // Clear(WhsShipmentAdInform_LP);
            // WhsShipmentAdInform_LP.SetWhsShipment(WarehouseShipmentHeader_GT);
            // WhsShipmentAdInform_LP.RunModal();

            WhseShptLine_LT.SetRange("No.", this.WarehouseShipmentHeader."No.");
            WhseShptLine_LT.FindSet();
            CreateInvoice_L := not WhsePostShipmentYesNoFunc.IfCombineShipment_FN(WhseShptLine_LT);

            if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
                // FN Warehouse Shipment Posting
                Clear(WhsePostShipmentFN_LC);
                WhsePostShipmentFN_LC.BETFNSetCreateInvoice(CreateInvoice_L);
                WhsePostShipmentFN_LC.SetPrint(true);
                this.OnDirectShipmentPosting_OnBeforeWhsePostShipFNRun(PackageHeader_LT, WhseShptLine_LT, WhsePostShipmentFN_LC);
                WhsePostShipmentFN_LC.Run(WhseShptLine_LT);
                WhsePostShipmentFN_LC.GetResultMessage();
            end else begin
                Clear(WhsePostShipment);
                BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_L);
                BETFNWhsePostShptFlags.SetPrintDocuments(true);

                OnAfterSetPrintDocuments(BETFNWhsePostShptFlags);

                this.OnDirectShipmentPostingOnBeforeWhsePostShipRun(PackageHeader_LT, WhseShptLine_LT, WhsePostShipment);
                WhsePostShipment.SetSuppressCommit(true);
                Clear(BETFNC5763WhsePostShipManEH);
                BETFNC5763WhsePostShipManEH.SetWarehouseShipmentHeaderNo(WhseShptLine_LT."No.");
                BindSubscription(BETFNC5763WhsePostShipManEH);
                WhsePostShipment.Run(WhseShptLine_LT);
                UnbindSubscription(BETFNC5763WhsePostShipManEH);
                BETFNWhsePostShptFlags.ClearBufferAndFlags();
                WhsePostShipment.GetResultMessage();
            end;

            this.ClearValues(0);
        end else
            this.SetError(this.ScanWhseShipFirstTxt);

        this.UpdateInstructionText();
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
        this.UpdateQuantities();
        if this.PackageCount_G = 0 then
            if ShowError_P then begin
                this.SetError(StrSubstNo(this.NopackagesAvailForShipTxt, this.WarehouseShipmentHeader."No."));
                exit(false);
            end else
                if not ConfirmManagement.GetResponse(StrSubstNo(NoPackageScannedForWhseShipQst, this.WarehouseShipmentHeader."No."), false) then
                    exit(false);
        if this.QtyTotalToPack_G > 0 then
            if not ConfirmManagement.GetResponse(StrSubstNo(WhseShipNotFullyScannedQst, this.WarehouseShipmentHeader."No.", this.QtyTotalToPack_G), false) then
                exit(false);

        BEWarehouseSetup_LT.Get();
        if not BEWarehouseSetup_LT."Weight Shipment No Weight Che." then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
            if PackageHeader_LT.FindSet(false) then
                repeat
                    if PackageHeader_LT.Weight = 0 then
                        PackWithNoWeight_L += 1;
                until PackageHeader_LT.Next() = 0;
            if PackWithNoWeight_L > 0 then
                if ShowError_P then begin
                    this.SetError(StrSubstNo(PacketsWithoutWeightTxt, this.WarehouseShipmentHeader."No."));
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
        if (this.QtyEanPacked_G + this.QtyEanTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(QtyEanTxt, this.QtyEanPacked_G, this.QtyEanTotal_G));
    end;

    local procedure GetTextQtyRemOfTotal(): Text
    var
        QtyEanTxt: Label '%1 / %2', Comment = '%1 %2';
    begin
        if (this.QtyTotalPacked_G + this.QtyTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(QtyEanTxt, this.QtyTotalPacked_G, this.QtyTotal_G));
    end;

    /// <summary>
    /// SetParameter.
    /// </summary>
    /// <param name="OpenShipment_P">Code[20].</param>
    /// <param name="OpenPackage_P">Code[20].</param>
    procedure SetParameter(OpenShipment_P: Code[20]; OpenPackage_P: Code[20])
    begin
        // theses variables are used when the page opens to preload the shipment and the package
        this.OpenShipment_G := OpenShipment_P;
        this.OpenPackage_G := OpenPackage_P;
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
        GeneralScanMgt_LC.UpdatePackageTypeOnPackage(this.PackageHeader);

        if this.PackageHeader."Shipping Unit" <> '' then
            ShippingUnit_LT.Get(this.PackageHeader."Shipping Unit");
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
                    ValueAddedServicesAssigned_LT.SetRange("Source SystemId", this.WarehouseShipmentHeader.SystemId);
                    ValueAddedServicesAssigned_LT.FilterGroup(0);
                end;
            Type_P::Item:
                begin
                    WarehouseShipmentLine_LT.Reset();
                    WarehouseShipmentLine_LT.SetRange("No.", this.WarehouseShipmentHeader."No.");
                    WarehouseShipmentLine_LT.SetRange("Item No.", this.ItemReferenceGTIN."Item No.");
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
        this.Input_G := ExternalInput;
    end;

    local procedure ScanConfirmSound()
    begin
        if this.PlayScanConfirmSound then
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
        BETFNIdentificationNoMgt: Codeunit "BET FN Identification No Mgt";
        AlreadyInPackageErr: Label 'Ident No. %1 was already scanned to package %2.', Comment = '%1 = Ident No., %2 = Package No.';
        SrcLnNotFoundErr: Label 'No Source Line with sufficent outstanding qty.not found.';
        VarRec_L: Variant;
        FoundLine_L: Boolean;
    begin
        BETFNPackageLine.Reset();
        BETFNPackageLine.SetRange("Shipment No.", this.WarehouseShipmentHeader."No.");
        BETFNPackageLine.SetRange("Item No.", IdentificationCard."Item No.");
        BETFNPackageLine.SetRange("Variant Code", IdentificationCard."Variant Code");
        case IdentificationCard."Ident Numbers Type Enum" of
            IdentificationCard."Ident Numbers Type Enum"::"Single Ident":
                BETFNPackageLine.SetRange("Serial No.", IdentificationCard."No.");
            IdentificationCard."Ident Numbers Type Enum"::"Group Ident":
                BETFNPackageLine.SetRange("Lot No.", IdentificationCard."No.");
        end;
        if not BETFNPackageLine.IsEmpty() then
            Error(AlreadyInPackageErr, IdentificationCard."No.", BETFNPackageLine."Document No.");

        WarehouseShipmentLine2.Reset();
        WarehouseShipmentLine2.SetRange("No.", this.WarehouseShipmentHeader."No.");
        WarehouseShipmentLine2.SetRange("Item No.", IdentificationCard."Item No.");
        WarehouseShipmentLine2.SetRange("Variant Code", IdentificationCard."Variant Code");
        WarehouseShipmentLine2.SetFilter("Qty. Outstanding", '>%1', 0);
        if WarehouseShipmentLine2.FindSet(false) then
            repeat
                BETFNPackageLine.Reset();
                BETFNPackageLine.SetRange("Shipment No.", WarehouseShipmentLine2."No.");
                BETFNPackageLine.SetRange("Shipment Line No.", WarehouseShipmentLine2."Line No.");
                BETFNPackageLine.CalcSums(Quantity);
                if BETFNPackageLine.Quantity < WarehouseShipmentLine2."Qty. Outstanding" then begin
                    WarehouseShipmentLine := WarehouseShipmentLine2;
                    FoundLine_L := true;
                end;
            until FoundLine_L or (WarehouseShipmentLine2.Next() = 0);
        if FoundLine_L then begin
            case WarehouseShipmentLine."Source Document" of
                WarehouseShipmentLine."Source Document"::"Sales Order":
                    begin
                        SalesLine.Get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.");
                        VarRec_L := SalesLine;
                    end;
                WarehouseShipmentLine."Source Document"::"Outbound Transfer":
                    begin
                        TransferLine.Get(WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.");
                        VarRec_L := TransferLine;
                    end;
                WarehouseShipmentLine."Source Document"::"Purchase Return Order":
                    begin
                        SalesLine.Get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.");
                        VarRec_L := PurchaseLine;
                    end;
            end;
            BETFNIdentificationNoMgt.InsertReservationEntry(VarRec_L, IdentificationCard, Multiplier_P, false);
        end else
            Error(SrcLnNotFoundErr);
    end;

    procedure OpenPageFunction()
    var
        BETFNWhseShipControlScan: Codeunit "BET FN Whse-Ship Control Scan";
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
    begin
        // needed for automatic testing tosetup the page like it was startet for real
        BETFNWhseShipControlScan.InitializeVariables(this.BETFNBEWarehouseSetup, this.Multiplier_G);

        this.PlayScanConfirmSound := this.BETFNBEWarehouseSetup."Play Conf. Sound";
        this.PlayScanErrorSound := this.BETFNBEWarehouseSetup."Play Error Sound";
        this.MultiplierEditable_G := true;

        if this.OpenShipment_G <> '' then begin
            this.Input_G := this.OpenShipment_G;
            this.EvaluateInput();
        end;
        if this.OpenPackage_G <> '' then
            this.PackageLookUp(this.OpenPackage_G);
        this.OpenShipment_G := '';
        this.OpenPackage_G := '';

        this.ShowCustShipComments_G := false;
        this.MultiplierIsEditable_G := false;
        this.InputIsEditable_G := true;

        this.ShippingStationEnabled := BETFNShpgStatFunction.SetShippingStationVisibility();

        this.UpdateInstructionText();
    end;

    procedure SetShippingStationCode(ShippingStationCodeExt: Code[10])
    begin
        ShippingStationCode := ShippingStationCodeExt;
    end;

    local procedure UpdateInstructionText()
    begin
        Clear(Instruction_G);

        case true of
            ShippingStationEnabled and (ShippingStationCode = ''):
                begin
                    Instruction_G := NextScanShipStationTxt;
                    exit;
                end;
            WarehouseShipmentHeader."No." = '':
                begin
                    Instruction_G := NextScanWhseShptPackageTxt;
                    exit;
                end;
            (WarehouseShipmentHeader."No." <> '') and (PackageHeader."No." = '') and (ShippingUnit_GT.Code = ''):
                begin
                    Instruction_G := NextScanPackageTypeTxt;
                    exit;
                end;
            QtyTotalToPack_G > 0:
                begin
                    Instruction_G := NextScanItemTxt;
                    exit;
                end;
            ModeWeight_G:
                begin
                    Instruction_G := NextScanWeightTxt;
                    exit;
                end;
        end;
    end;

    [Obsolete('This method is obsolete. Please use ClosePageFunction() in Codeunit "BET FN Shpg Stat Function".', '26.2')]
    procedure ClosePageFunction()
    var
        ShippingStation: Record "BET FN Shipping Station";
    begin
        ShippingStation.Reset();
        ShippingStation.SetRange("User ID", UserId());
        if ShippingStation.FindFirst() then begin
            ShippingStation."User ID" := '';
            ShippingStation."Login Date" := 0D;
            ShippingStation.Modify();
        end;
    end;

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
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(true, false)]
    procedure OnScanCodeWeightBeforeExit()
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterScanCodeWeightBeforeExit()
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

    [Obsolete('#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)', '28.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintShippingAgentLabel(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhseShipAddr(var WhseShipHeader_PT: Record "Warehouse Shipment Header"; var ReturnValue: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPrintDocuments(BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPackageHeader(var Input_G: Text; var IsHandled: Boolean)
    begin
    end;
}

