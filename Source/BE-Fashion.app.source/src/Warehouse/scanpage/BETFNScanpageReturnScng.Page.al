/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407510 "BET FN Scanpage Return Scng"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Scanpage Retoure Scanning';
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
                      tabledata "BET FN Shipping Unit" = r,
                      tabledata "BET FN Sizes Total" = r,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Transfer Line" = r,
                      tabledata "User Setup" = r,
                      tabledata "Warehouse Shipment Header" = r,
                      tabledata "Warehouse Shipment Line" = r;

    layout
    {
        area(Content)
        {
            group("Scan Value")
            {
                Caption = 'Scan Value';
                field(Input; Input_G)
                {
                    ToolTip = 'Specifies the Input.';
                    Caption = 'Input';

                    trigger OnValidate()
                    begin
                        EvaluateInput();
                    end;
                }
                field(Multiplier_N; Multiplier_G)
                {
                    ToolTip = 'Specifies the Multiplier_N.';
                    Caption = 'No.';
                    Visible = MultiplierEditable_G;

                    trigger OnValidate()
                    var
                        FactorHasToBe1Msg: Label 'Factor must be at least 1.';
                        NegativesNotAllowedMsg: Label 'Negatives not allowed.\To remove, you must use the return function.';
                    begin
                        if Multiplier_G = 0 then begin
                            Message(FactorHasToBe1Msg);
                            Multiplier_G := 1;
                        end else
                            if Multiplier_G < 0 then begin
                                Message(NegativesNotAllowedMsg);
                                Multiplier_G := 1;
                            end;
                    end;
                }
                field("Error Msg"; ErrorMsg_G)
                {
                    ToolTip = 'Specifies the Error Msg.';
                    Caption = 'Error Msg.';
                    Editable = false;
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field(Hint; Hint_G)
                {
                    ToolTip = 'Specifies the Hint.';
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
                        ToolTip = 'Specifies the Whse. Shipment No.';
                        Caption = 'Whs. Shipment No.';
                        Editable = false;
                    }
                    field("Shipping Agent Code"; WarehouseShipmentHeader_GT."Shipping Agent Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Code.';
                        Caption = 'Shipping Agent';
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
                        ToolTip = 'Specifies the Customer_GT.Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("Qty. Total To Pack"; QtyTotalToPack_G)
                    {
                        ToolTip = 'Specifies the Quantity Total To Pack.';
                        BlankZero = true;
                        Caption = 'Total Whs. Ship. to pick';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Style = Unfavorable;
                        StyleExpr = true;
                    }
                    field("Total Qty."; GetTextQtyRemOfTotal())
                    {
                        ToolTip = 'Specifies the Total Qty.';
                        Caption = 'Qty. packed / Total Qty.';
                        Editable = false;
                    }
                    field("Package Count"; PackageCount_G)
                    {
                        ToolTip = 'Specifies the number of packages.';
                        BlankZero = true;
                        Caption = 'Package Count';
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
                    field(Weight; PackageHeader_GT.Weight)
                    {
                        BlankZero = true;
                        Caption = 'Package Weight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("PackageHeader_GT.Quantity"; PackageHeader_GT.Quantity)
                    {
                        ToolTip = 'Specifies the number of items in the package.';
                        BlankZero = true;
                        Caption = 'Items in Package';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
                group("Item Informations")
                {
                    Caption = 'Item Informations';
                    field("Item No. 2"; Item_GT."No. 2")
                    {
                        ToolTip = 'Specifies the Item No. 2.';
                        Caption = 'Item No. 2';
                        Editable = false;
                    }
                    field("Item_GT.Description"; Item_GT.Description)
                    {
                        ToolTip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("Colour_GT.Code"; Colour_GT.Code)
                    {
                        Caption = 'Colour Code';
                        Editable = false;
                    }
                    field("Colour_GT.Description"; Colour_GT.Description)
                    {
                        Caption = 'Colour Description';
                        Editable = false;
                    }
                    field("Size_GT.Code"; Size_GT.Code)
                    {
                        Caption = 'Size Code';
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
    }

    actions
    {
        area(Processing)
        {
            group("&Shipment")
            {
                Caption = 'Shipment';
                Image = Shipment;
                action("Main Scanpage")
                {
                    Caption = 'Main Scanpage';
                    ToolTip = 'Main Scanpage';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        MainScanpage_LP: Page "BET FN Scanpage Control Scng";
                    begin
                        MainScanpage_LP.SetParameter(WarehouseShipmentHeader_GT."No.", PackageHeader_GT."No.");
                        MainScanpage_LP.Run();
                    end;
                }
                action("Choose Package manually")
                {
                    Caption = 'Choose Package manually';
                    ToolTip = 'Choose Package manually';
                    Image = CopyItem;

                    trigger OnAction()
                    begin
                        PackageLookUp('');
                    end;
                }
                action("De&lete package")
                {
                    Caption = 'Delete package';
                    ToolTip = 'Delete package';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        DeletePackage();
                    end;
                }
                action("Open Whse. Shipment for posting")
                {
                    Caption = 'Open Whse. Shipment for posting';
                    ToolTip = 'Open Whse. Shipment for posting';
                    Enabled = false;
                    Image = PostedShipment;

                    trigger OnAction()
                    begin
                        OpenShipmentForPosting();
                    end;
                }
                action("P&ost Shipment")
                {
                    Caption = 'Post Shipment';
                    ToolTip = 'Post Shipment';
                    Ellipsis = true;
                    Image = PostPrint;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    begin
                        DirectShipmentPosting();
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
                    Visible = false;

                    trigger OnAction()
                    var
                        ScanformPackStatistic_GF: Page "BET FN Scanpage Package Stats";
                    begin
                        Clear(ScanformPackStatistic_GF);
                        ScanformPackStatistic_GF.SetPackage(PackageHeader_GT."No.");
                        ScanformPackStatistic_GF.CalculateValues();
                        ScanformPackStatistic_GF.Run();  //MODAL;
                    end;
                }
                action("&Details")
                {
                    Caption = 'Details';
                    ToolTip = 'Details';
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
                    Visible = false;

                    trigger OnAction()
                    var
                        ScanformStatistic_GF: Page "BET FN Scnp Whse Shpt Stats";
                    begin
                        Clear(ScanformStatistic_GF);
                        ScanformStatistic_GF.SetWhsShipNo(WarehouseShipmentHeader_GT);
                        ScanformStatistic_GF.CalculateValues();
                        ScanformStatistic_GF.Run();  //MODAL;
                    end;
                }
                action("Shipemtn &Details")
                {
                    Caption = 'Shipment Details';
                    ToolTip = 'Shipment Details';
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Main Scanpage_Promoted"; "Main Scanpage")
                {
                }
                actionref("Choose Package manually_Promoted"; "Choose Package manually")
                {
                }
                actionref("De&lete package_Promoted"; "De&lete package")
                {
                }
                actionref("Open Whse. Shipment for posting_Promoted"; "Open Whse. Shipment for posting")
                {
                }
                actionref("P&ost Shipment_Promoted"; "P&ost Shipment")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';

                actionref(PStatistic_N_Promoted; PStatistic_N)
                {
                }
                actionref("&Details_Promoted"; "&Details")
                {
                }
                actionref(Statistic_N_Promoted; Statistic_N)
                {
                }
                actionref("Shipemtn &Details_Promoted"; "Shipemtn &Details")
                {
                }
            }
            group(Category_Category4)
            {
                Caption = 'Package', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
            group(Category_Category5)
            {
                Caption = 'Warehouse Shipment', Comment = 'Generated from the PromotedActionCategories property index 4.';
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BEWarehouseSetup_GT.Get();
        if BEWarehouseSetup_GT."Scan Code Weight" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_GT.FieldNo("Scan Code Weight"));

        if not UserSetup_GT.Get(UserId()) then
            Clear(UserSetup_GT);
        MultiplierEditable_G := false;
        Multiplier_G := 1;

        if OpenShipment_G <> '' then begin
            Input_G := OpenShipment_G;
            EvaluateInput();
        end;
        if OpenPackage_G <> '' then
            PackageLookUp(OpenPackage_G);
        OpenShipment_G := '';
        OpenPackage_G := '';
    end;

    var
        BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup";
        Colour_GT: Record "BET FN Colour";
        ItemReferenceGTIN: Record "Item Reference";
        PackageHeader_GT: Record "BET FN Package Header";
        ShippingUnit_GT: Record "BET FN Shipping Unit";
        Size_GT: Record "BET FN Sizes Total";
        Customer_GT: Record Customer;
        Item_GT: Record Item;
        IdentificationCard_GT: Record "BET FN Identification Card";
        ItemReference_GT: Record "Item Reference";
        UserSetup_GT: Record "User Setup";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        ModeWeight_G: Boolean;
        MultiplierEditable_G: Boolean;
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
        DeletePackageQst: Label 'Do you want to delete the package %1?', Comment = '%1';
        FieldNotEnteredTxt: Label 'Field %1 in %2 %3 is not entered.', Comment = '%1 %2 %3';
        NoPackagesAvailForShipmTxt: Label 'No packages available for Shipment %1', Comment = '%1';
        NoPackageSelectedErr: Label 'No package selected';
        PackageHasNoPackageTypeTxt: Label 'Package %1 has no package type', Comment = '%1';
        PackageTypeDoesNotExistTxt: Label 'Package type %1 does not exist', Comment = '%1';
        ScanFirstWhseShipmOrPackHeaderErr: Label 'Scan a Whse. Shipment or Package Header first.';
        WeightExpectedTxt: Label 'Weight expected';
        ErrorMsg_G: Text;
        Hint_G: Text;
        Input_G: Text;

    /// <summary>
    /// SetError.
    /// </summary>
    /// <param name="ErrorMsg_P">Text.</param>
    procedure SetError(ErrorMsg_P: Text)
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ErrorMsg_G := ErrorMsg_P;
        if ConfirmManagement.GetResponse(ErrorMsg_G, true) then;
    end;

    local procedure UpdateQuantities()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        QtyEanPacked_G := 0;
        QtyEanTotal_G := 0;
        QtyTotalPacked_G := 0;
        QtyTotalToPack_G := 0;
        QtyTotal_G := 0;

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

        if ItemReferenceGTIN."Reference No." <> '' then begin
            WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
            WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WarehouseShipmentLine_LT.SetRange("Item No.", ItemReferenceGTIN."Item No.");
            WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReferenceGTIN."Variant Code");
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

    /// <summary>
    /// GetCustomer.
    /// </summary>
    procedure GetCustomer()
    var
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        CustNo_L: Code[20];
        CustFromCompany_L: Text[30];
    begin
        LogisticMgt_LC.GetCustNoForWhsShip(WarehouseShipmentHeader_GT, CustNo_L, CustFromCompany_L);
        Clear(Customer_GT);
        Customer_GT.ChangeCompany(CustFromCompany_L);
        if not Customer_GT.Get(CustNo_L) then
            Clear(Customer_GT);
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
        // if Multiplier_G > 1 then begin
        //     /*Später vll.
        //     if not Item_GT."Whs. Shipm. Scanfactor allowed" then begin
        //       SetError(StrSubstNo(Text036,ItemNo_P));
        //       ClearValues(2);
        //       exit(false);
        //     end;
        //     */
        // end;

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

    local procedure ClearValues(Step_P: Integer)
    var
        InvalidValueTxt: Label 'Invalid Value.';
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
                    Clear(ItemReferenceGTIN);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyEanPacked_G := 0;
                    QtyTotalPacked_G := 0;
                    QtyTotalToPack_G := 0;
                    QtyTotal_G := 0;
                end;
            1: // Wareneingang
                begin
                    Clear(PackageHeader_GT);
                    Clear(ShippingUnit_GT);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    Clear(ItemReferenceGTIN);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                end;
            2: // Paketkopf
                begin
                    Clear(ItemReferenceGTIN);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyEanPacked_G := 0;
                    QtyEanTotal_G := 0;
                end;
            3: // EAN oder Gewicht-Barcode
                //Multiplier_G := 1;
                if ModeWeight_G then
                    Hint_G := WeightExpectedTxt;
            4: // Gewichtseingabe
                begin
                    Clear(ShippingUnit_GT);
                    Clear(PackageHeader_GT);
                    Clear(ItemReferenceGTIN);
                    Clear(Item_GT);
                    Clear(Colour_GT);
                    Clear(Size_GT);
                    //Multiplier_G := 1;
                    ModeWeight_G := false;
                    QtyEanPacked_G := 0;
                    QtyEanTotal_G := 0;
                end;
            5: // ungültiger Wert
                SetError(InvalidValueTxt);
        end;
        Input_G := '';
    end;

    local procedure CheckWhseShipQty(var WhseShipHeader_PT: Record "Warehouse Shipment Header"; CancelQty_P: Integer): Boolean
    var
        QtyForShipmExceededTxt: Label 'Qty. for Shipment %1 exceeded.', Comment = '%1';
    begin
        WhseShipHeader_PT.CalcFields("BET FN Quantity In Package");
        if (WhseShipHeader_PT."BET FN Quantity In Package" - CancelQty_P) < 0 then
            SetError(StrSubstNo(QtyForShipmExceededTxt, WhseShipHeader_PT."No."));
        exit((WhseShipHeader_PT."BET FN Quantity In Package" - CancelQty_P) >= 0);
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

    /// <summary>
    /// CheckWhseShipment.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckWhseShipment(): Boolean
    begin
        if WarehouseShipmentHeader_GT."No." = '' then begin
            SetError(ScanFirstWhseShipmOrPackHeaderErr);
            exit(false);
        end;
        if not CheckWhseShipQty(WarehouseShipmentHeader_GT, 0) then
            exit(false);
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
            SetError(NoPackageSelectedErr);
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

    local procedure CheckEanQty(ItemReference: Record "Item Reference"; ReduceQty_P: Integer): Boolean
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        EanNotInPackageTxt: Label 'EAN not in this package (EAN %1)', Comment = '%1';
        EanQtyNegativeForShipTxt: Label 'EAN-Qty for Shipment negative %1 (EAN %2)', Comment = '%1 %2';
        NoShipLineTxt: Label 'No Ship. Line for %1', Comment = '%1';
        PackageQtyNegativeTxt: Label 'Package Qty negative %1 (EAN %2)', Comment = '%1 %2';
    begin
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemReference."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
        if WarehouseShipmentLine_LT.FindSet() then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters()));
            exit(false);
        end;

        QtyEanPacked_G := QtyPackage_L;
        QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L -= ReduceQty_P;                                 // zunächst prüfen ob EAN insgesamt negagtiv wird
        if QtyPackage_L < 0 then begin
            SetError(StrSubstNo(EanQtyNegativeForShipTxt, QtyPackage_L, ItemReference."Reference No."));
            exit(QtyPackage_L >= 0);
        end;

        QtyPackage_L := 0;
        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        PackageLine_LT.SetRange("Item No.", ItemReference."Item No.");
        PackageLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
        if PackageLine_LT.FindSet() then
            repeat
                QtyPackage_L += PackageLine_LT.Quantity;
            until PackageLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(EanNotInPackageTxt, ItemReference."Reference No."));
            exit(false);
        end;

        QtyPackage_L -= ReduceQty_P;                                 // dann prüfen ob EAN im Paket negagtiv wird
        if QtyPackage_L < 0 then
            SetError(StrSubstNo(PackageQtyNegativeTxt, QtyPackage_L, ItemReference."Reference No."));

        exit(QtyPackage_L >= 0);
    end;

    local procedure CheckReferenceQty(ItemReference: Record "Item Reference"; ReduceQty_P: Integer): Boolean
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        EanNotInPackageTxt: Label 'Reference No. not in this package (Reference No. %1)', Comment = '%1';
        EanQtyNegativeForShipTxt: Label 'Reference No.-Qty for Shipment negative %1 (Reference No. %2)', Comment = '%1 %2';
        NoShipLineTxt: Label 'No Ship. Line for %1', Comment = '%1';
        PackageQtyNegativeTxt: Label 'Package Qty negative %1 (Reference No. %2)', Comment = '%1 %2';
    begin
        ItemReference.TestField("Item No.");
        ItemReference.TestField("Variant Code");

        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemReference."Item No.");
        WarehouseShipmentLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
        if WarehouseShipmentLine_LT.FindSet() then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");
                QtyPackage_L += WarehouseShipmentLine_LT."BET FN Quantity In Package";
                QtyWhSpt_L += WarehouseShipmentLine_LT."Qty. Outstanding";
            until WarehouseShipmentLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters()));
            exit(false);
        end;

        QtyEanPacked_G := QtyPackage_L;
        QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L -= ReduceQty_P;                                 // zunächst prüfen ob EAN insgesamt negagtiv wird
        if QtyPackage_L < 0 then begin
            SetError(StrSubstNo(EanQtyNegativeForShipTxt, QtyPackage_L, ItemReference."Reference No."));
            exit(QtyPackage_L >= 0);
        end;

        QtyPackage_L := 0;
        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        PackageLine_LT.SetRange("Item No.", ItemReference."Item No.");
        PackageLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
        if PackageLine_LT.FindSet() then
            repeat
                QtyPackage_L += PackageLine_LT.Quantity;
            until PackageLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(EanNotInPackageTxt, ItemReference."Reference No."));
            exit(false);
        end;

        QtyPackage_L -= ReduceQty_P;                                 // dann prüfen ob EAN im Paket negagtiv wird
        if QtyPackage_L < 0 then
            SetError(StrSubstNo(PackageQtyNegativeTxt, QtyPackage_L, ItemReference."Reference No."));

        exit(QtyPackage_L >= 0);
    end;

    local procedure CheckIdentQty(IdentificationCard: Record "BET FN Identification Card"; ReduceQty_P: Integer): Boolean
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        QtyPackage_L: Decimal;
        QtyWhSpt_L: Decimal;
        EanNotInPackageTxt: Label 'SKU not in this package (Identno. %1)', Comment = '%1';
        EanQtyNegativeForShipTxt: Label 'Ident-Qty. for Shipment negative %1 (Identno. %2)', Comment = '%1 %2';
        NoShipLineTxt: Label 'No Ship. Line for %1', Comment = '%1';
        PackageQtyNegativeTxt: Label 'Package Qty. negative %1 (Identno. %2)', Comment = '%1 %2';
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
            SetError(StrSubstNo(NoShipLineTxt, WarehouseShipmentLine_LT.GetFilters()));
            exit(false);
        end;

        QtyEanPacked_G := QtyPackage_L;
        QtyEanTotal_G := QtyWhSpt_L;

        QtyPackage_L -= ReduceQty_P;                                 // zunächst prüfen ob EAN insgesamt negagtiv wird
        if QtyPackage_L < 0 then begin
            SetError(StrSubstNo(EanQtyNegativeForShipTxt, QtyPackage_L, IdentificationCard."No."));
            exit(QtyPackage_L >= 0);
        end;

        QtyPackage_L := 0;
        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        PackageLine_LT.SetRange("Item No.", IdentificationCard."Item No.");
        PackageLine_LT.SetRange("Variant Code", IdentificationCard."Variant Code");
        if PackageLine_LT.FindSet() then
            repeat
                QtyPackage_L += PackageLine_LT.Quantity;
            until PackageLine_LT.Next() = 0
        else begin
            SetError(StrSubstNo(EanNotInPackageTxt, IdentificationCard."No."));
            exit(false);
        end;

        QtyPackage_L -= ReduceQty_P;                                 // dann prüfen ob EAN im Paket negagtiv wird
        if QtyPackage_L < 0 then
            SetError(StrSubstNo(PackageQtyNegativeTxt, QtyPackage_L, IdentificationCard."No."));

        exit(QtyPackage_L >= 0);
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
        ShippingUnit_LT: Record "BET FN Shipping Unit";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        case Step_P of
            0:  //Paket
                PackageHeader_LT.Get(Input_P);
            1: // Warenausgang
                begin
                    WarehouseShipmentHeader_LT.Get(Input_P);
                    if not CheckWhseShipAddr(WarehouseShipmentHeader_LT) then
                        exit(false);
                    if not CheckWhseShipQty(WarehouseShipmentHeader_LT, 0) then
                        exit(false);
                end;
            2: // Paketkopf
                begin
                    PackageHeader_LT.Get(Input_P);
                    if PackageHeader_LT."Shipping Unit" = '' then begin
                        SetError(StrSubstNo(PackageHasNoPackageTypeTxt, PackageHeader_LT."No."));
                        exit(false);
                    end;
                    if not ShippingUnit_LT.Get(PackageHeader_LT."Shipping Unit") then begin
                        SetError(StrSubstNo(PackageTypeDoesNotExistTxt, PackageHeader_LT."Shipping Unit"));
                        exit(false);
                    end;
                end;
            3: // EAN
                begin
                    if not CheckWhseShipment() then
                        exit(false);
                    if not CheckPackage() then
                        exit(false);
                end;
            4: // Gewicht
                begin
                    if not CheckWhseShipment() then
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
    /// ReducePackage.
    /// </summary>
    procedure ReducePackage()
    var
        PackageLine_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        PackageIsEmptyMsg: Label 'Now the package is empty.\Do you want to delete the package?';
    begin
        LogisticMgt_LC.ScannEANRetourePackage(PackageHeader_GT, CopyStr(ItemReferenceGTIN."Reference No.", 1, 20), Multiplier_G);

        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if PackageLine_LT.IsEmpty() then
            if ConfirmManagement.GetResponse(PackageIsEmptyMsg, false) then begin
                PackageHeader_GT.Delete(true);
                ClearValues(1);
            end;
    end;

    /// <summary>
    /// ReducePackageReference.
    /// </summary>
    procedure ReducePackageReference()
    var
        PackageLine_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        PackageIsEmptyMsg: Label 'Now the package is empty.\Do you want to delete the package?';
    begin
        LogisticMgt_LC.ScanReferenceRetourePackage(PackageHeader_GT, ItemReference_GT, Multiplier_G);

        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if PackageLine_LT.IsEmpty() then
            if ConfirmManagement.GetResponse(PackageIsEmptyMsg, false) then begin
                PackageHeader_GT.Delete(true);
                ClearValues(1);
            end;
    end;

    /// <summary>
    /// ReducePackageIdent.
    /// </summary>
    procedure ReducePackageIdent()
    var
        PackageLine_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        PackageIsEmptyMsg: Label 'Now the package is empty.\Do you want to delete the package?';
    begin
        LogisticMgt_LC.ScannIdentRetourePackage(PackageHeader_GT, IdentificationCard_GT, Multiplier_G);

        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if PackageLine_LT.IsEmpty() then
            if ConfirmManagement.GetResponse(PackageIsEmptyMsg, false) then begin
                PackageHeader_GT.Delete(true);
                ClearValues(1);
            end;
    end;

    local procedure CheckDeleteReservationEntry(IdentificationCard: Record "BET FN Identification Card")
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNPackageLine: Record "BET FN Package Line";
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        TransferLine: Record "Transfer Line";
        BETFNIdentificationNoMgt: Codeunit "BET FN Identification No Mgt";
        VarRec_L: Variant;
    begin
        BETFNPackageLine.Reset();
        BETFNPackageLine.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
        BETFNPackageLine.SetRange("Item No.", IdentificationCard."Item No.");
        BETFNPackageLine.SetRange("Variant Code", IdentificationCard."Variant Code");
        case IdentificationCard."Ident Numbers Type" of
            IdentificationCard."Ident Numbers Type"::"Single Ident":
                BETFNPackageLine.SetRange("Serial No.", IdentificationCard."No.");
            IdentificationCard."Ident Numbers Type"::"Group Ident":
                BETFNPackageLine.SetRange("Lot No.", IdentificationCard."No.");
        end;
        if not BETFNPackageLine.FindFirst() then
            exit;

        WarehouseShipmentLine.Get(BETFNPackageLine."Shipment No.", BETFNPackageLine."Shipment Line No.");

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
        BETFNIdentificationNoMgt.ReduceReservationEntry(VarRec_L, IdentificationCard);

    end;

    /// <summary>
    /// DeletePackage.
    /// </summary>
    procedure DeletePackage()
    var
        PackageLine_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if PackageHeader_GT."No." = '' then begin
            SetError(NoPackageSelectedErr);
            exit;
        end;

        if not ConfirmManagement.GetResponse(StrSubstNo(DeletePackageQst, PackageHeader_GT."No."), false) then
            exit;

        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
        if PackageLine_LT.FindSet() then
            repeat
                LogisticMgt_LC.ScannEANRetourePackage(PackageHeader_GT, CopyStr(PackageLine_LT."GTIN Code", 1, 20), PackageLine_LT.Quantity);
            until PackageLine_LT.Next() = 0;

        PackageHeader_GT.Delete(true);
        ClearValues(1);
    end;

    /// <summary>
    /// EvaluateInput.
    /// </summary>
    procedure EvaluateInput()
    var
        ItemReferenceGTIN2: Record "Item Reference";
        PackageHeader_LT: Record "BET FN Package Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        IdentificationCard: Record "BET FN Identification Card";
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        IsHandled: Boolean;
        Weight_L: Decimal;
        ItemQtyCanceledTxt: Label 'Qty. %1 of item %2 canceled', Comment = '%1 %2';
        NoValidWeightTxt: Label 'No valid weight: %1', Comment = '%1';
        PackageScannedTxt: Label 'Package %1 scanned', Comment = '%1';
        WeigthSavedToPackageTxt: Label 'Weight %1 saved to package %2', Comment = '%1 %2';
        WhseShipmScannedTxt: Label 'Whse. Ship. %1 scanned', Comment = '%1';
    begin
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
                end else
                    ClearValues(0);
                exit;
            end;

        if StrLen(Input_G) <= MaxStrLen(WarehouseShipmentHeader_LT."No.") then
            if WarehouseShipmentHeader_LT.Get(Input_G) then begin                // whse. shipment
                if CheckStep(1, Input_G) then begin
                    WarehouseShipmentHeader_GT := WarehouseShipmentHeader_LT;
                    GetCustomer();
                    UpdateQuantities();
                    ClearValues(1);
                    Hint_G := StrSubstNo(WhseShipmScannedTxt, WarehouseShipmentHeader_GT."No.");
                end else
                    ClearValues(0);
                exit;
            end;

        if StrLen(Input_G) <= MaxStrLen(PackageHeader_LT."No.") then
            if PackageHeader_LT.Get(Input_G) then begin                           // package header
                if CheckStep(2, Input_G) then begin
                    PackageHeader_GT := PackageHeader_LT;
                    ShippingUnit_GT.Get(PackageHeader_GT."Shipping Unit");
                    if PackageHeader_GT."Shipment No." <> WarehouseShipmentHeader_GT."No." then
                        if not CheckStep(1, PackageHeader_GT."Shipment No.") then begin
                            ClearValues(1);
                            exit;
                        end else begin
                            WarehouseShipmentHeader_GT.Get(PackageHeader_GT."Shipment No.");
                            GetCustomer();
                            UpdateQuantities();
                        end;
                    Hint_G := StrSubstNo(PackageScannedTxt, PackageHeader_GT."No.");
                    ClearValues(2);
                end else
                    ClearValues(1);
                exit;
            end;

        if StrLen(Input_G) <= MaxStrLen(BEWarehouseSetup_GT."Scan Code Weight") then
            if Input_G = BEWarehouseSetup_GT."Scan Code Weight" then begin       // mode weight
                if CheckStep(3, Input_G) then begin
                    ModeWeight_G := true;
                    Hint_G := WeightExpectedTxt;
                    ClearValues(3);
                    exit;
                end else
                    ClearValues(2);
                exit;
            end;

        if StrLen(Input_G) <= 20 then begin
            ItemReferenceGTIN2.Reset();
            ItemReferenceGTIN2.BETFNSetGTINReferenceTypeFilter();
            ItemReferenceGTIN2.SetRange("Reference No.", Input_G);

            if ItemReferenceGTIN2.FindFirst() then begin                                    // GTIN
                if CheckStep(3, Input_G) then begin
                    if not GetItem(ItemReferenceGTIN2."Item No.") then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not GetColour(ItemReferenceGTIN2."BET FN Colour") then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not GetSize(ItemReferenceGTIN2."BET FN Size") then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not CheckEanQty(ItemReferenceGTIN2, Multiplier_G) then begin
                        ClearValues(2);
                        exit;
                    end;
                    if not CheckWhseShipQty(WarehouseShipmentHeader_GT, Multiplier_G) then begin
                        ClearValues(2);
                        exit;
                    end;
                    ItemReferenceGTIN := ItemReferenceGTIN2;
                    ReducePackage();
                    Hint_G := StrSubstNo(ItemQtyCanceledTxt, Multiplier_G, Item_GT."No.");
                    UpdateQuantities();
                    ClearValues(3);
                end else
                    ClearValues(2);
                exit;
            end;
        end;

        if BEWarehouseSetup_GT."Main ScanPage enable Ident No." then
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
                        CheckDeleteReservationEntry(IdentificationCard);
                        ReducePackageIdent();
                        Hint_G := StrSubstNo(ItemQtyCanceledTxt, Multiplier_G, Item_GT."No.");
                        UpdateQuantities();
                        ClearValues(3);
                    end else
                        ClearValues(2);
                    exit;
                end;

        if BEWarehouseSetup_GT."Main ScanPage enable Ident No." then                  // Reference No.
            if StrLen(Input_G) <= MaxStrLen(ItemReference."Reference No.") then begin
                ItemReference.Reset();
                ItemReference.SetRange("Reference No.", Input_G);
                ItemReference.SetFilter("Variant Code", '<>%1', '');
                if ItemReference.FindSet() and (ItemReference.Next() = 0) then begin  // the reference should be unique       
                    if CheckStep(3, Input_G) then begin
                        if not GetItem(ItemReference."Item No.") then begin
                            ClearValues(2);
                            exit;
                        end;
                        ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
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
                        ReducePackageReference();
                        Hint_G := StrSubstNo(ItemQtyCanceledTxt, Multiplier_G, Item_GT."No.");
                        UpdateQuantities();
                        ClearValues(3);
                    end else
                        ClearValues(2);
                    exit;
                end;
            end;

        if ModeWeight_G then
            if Evaluate(Weight_L, Input_G) then begin                             // weigth
                if CheckStep(4, Input_G) then begin
                    if not CheckWeight(Weight_L) then begin
                        ClearValues(3);
                        exit;
                    end;
                    PackageHeader_GT.Validate(Weight, Weight_L);
                    PackageHeader_GT.Modify();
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
                    PackageHeader_GT.PrintShippingAgentLabel(PackageHeader_GT, true);

                    Hint_G := StrSubstNo(WeigthSavedToPackageTxt, Weight_L, PackageHeader_GT."No.");
                    ClearValues(4);
                end else
                    ClearValues(3);
                exit;
            end else begin
                SetError(StrSubstNo(NoValidWeightTxt, Input_G));
                ClearValues(3);
                exit;
            end;

        ClearValues(5);                                                        // ungültiger Wert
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
    begin
        ErrorMsg_G := '';
        Hint_G := '';
        Input_G := '';

        if WarehouseShipmentHeader_GT."No." = '' then begin
            SetError(ScanFirstWhseShipmOrPackHeaderErr);
            exit;
        end;

        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.FilterGroup(10);
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
        PackageHeader_LT.FilterGroup(0);
        if OpenThisPackage_P <> '' then
            PackageHeader_LT.SetRange("No.", OpenThisPackage_P);
        if PackageHeader_LT.IsEmpty() then begin
            SetError(StrSubstNo(NoPackagesAvailForShipmTxt, WarehouseShipmentHeader_GT."No."));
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
        if PackageHeader_GT."Shipment No." <> WarehouseShipmentHeader_GT."No." then
            if not CheckStep(1, PackageHeader_GT."Shipment No.") then begin
                ClearValues(1);
                exit;
            end else begin
                WarehouseShipmentHeader_GT.Get(PackageHeader_GT."Shipment No.");
                GetCustomer();
            end;
        UpdateQuantities();
        Hint_G := StrSubstNo(ChosenPackageManuallyTxt, PackageHeader_GT."No.");
        ClearValues(2);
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
            SetError(ScanFirstWhseShipmOrPackHeaderErr);
    end;

    /// <summary>
    /// DirectShipmentPosting.
    /// </summary>
    procedure DirectShipmentPosting()
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WhseShptLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "BET FN Warehouse Post Shpt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        PackWithNoWeight_L: Integer;
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
    begin
        if WarehouseShipmentHeader_GT."No." <> '' then begin
            PackageHeader_LT.SetCurrentKey("Shipment No.");
            PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
            if not PackageHeader_LT.FindSet() then begin
                SetError(StrSubstNo(NoPackagesAvailForShipmTxt, WarehouseShipmentHeader_GT."No."));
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

            // Clear(WhsShipmentAdInform_LP);
            // WhsShipmentAdInform_LP.SetWhsShipment(WarehouseShipmentHeader_GT);
            // WhsShipmentAdInform_LP.RunModal();

            WhseShptLine_LT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
            WhseShptLine_LT.FindSet();

            if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then begin
                // FN Warehouse Shipment Posting
                Clear(WhsePostShipmentFN_LC);
                WhsePostShipmentFN_LC.BETFNSetCreateInvoice(true);
                //WhsePostShipmentFN_LC.SetPostingSettings(true); doppelte VK Rechnungsbuchung
                WhsePostShipmentFN_LC.SetPrint(false);
                WhsePostShipmentFN_LC.Run(WhseShptLine_LT);
                WhsePostShipmentFN_LC.GetResultMessage();
            end else begin
                /*
                Clear(WhsePostShipment);
                BETFNWhsePostShptFlags.SetCreateInvoice(true);
                WhsePostShipment.SetPostingSettings(true);
                BETFNWhsePostShptFlags.SetPrintDocuments(false);
                WhsePostShipment.SetSuppressCommit(true);
                WhsePostShipment.Run(WhseShptLine_LT);
                BETFNWhsePostShptFlags.ClearBufferAndFlags();
                WhsePostShipment.GetResultMessage();
                */
                Clear(BETFNWhsePostShptFuncs);
                BETFNWhsePostShptFuncs.PostWarehouseShipmentWithCronusCodeunit(WhseShptLine_LT, true, true, false, true);
            end;

            ClearValues(0);
        end else
            SetError(ScanFirstWhseShipmOrPackHeaderErr);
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
        NoPackageScannedForWhseShipTxt: Label 'There was still no package scanned for Whse. Shipment %1.\Do you want to continue?', Comment = '%1';
        PacketsWithoutWeightTxt: Label 'There are %1 packets without weight.', Comment = '%1';
        WhseShipNotFullyScannedTxt: Label 'The Whse. Shipment %1 has not been fully scanned.\\Remaining Qty.: %2\\Do you want to under deliver?', Comment = '%1 %2';
    begin
        UpdateQuantities();
        if PackageCount_G = 0 then
            if ShowError_P then begin
                SetError(StrSubstNo(NoPackagesAvailForShipmTxt, WarehouseShipmentHeader_GT."No."));
                exit(false);
            end else
                if not ConfirmManagement.GetResponse(StrSubstNo(NoPackageScannedForWhseShipTxt, WarehouseShipmentHeader_GT."No."), false) then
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
            if not ConfirmManagement.GetResponse(StrSubstNo(WhseShipNotFullyScannedTxt, WarehouseShipmentHeader_GT."No.", QtyTotalToPack_G), false) then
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
                if ConfirmManagement.GetResponse(StrSubstNo(DeletePackageQst, PackWithNoWeight_L), true) then
                    exit(false);

        exit(true);

    end;

    local procedure GetTextEanQtyRemOfTotal(): Text
    var
        QtyEANTxt: Label '%1 / %2', Comment = '%1 %2';
    begin
        if (QtyEanPacked_G + QtyEanTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(QtyEANTxt, QtyEanPacked_G, QtyEanTotal_G));
    end;

    local procedure GetTextQtyRemOfTotal(): Text
    var
        QtyEANTxt: Label '%1 / %2', Comment = '%1 %2';
    begin
        if (QtyTotalPacked_G + QtyTotal_G) = 0 then
            exit('')
        else
            exit(StrSubstNo(QtyEANTxt, QtyTotalPacked_G, QtyTotal_G));
    end;

    /// <summary>
    /// SetParameter.
    /// </summary>
    /// <param name="OpenShipment_P">Code[20].</param>
    /// <param name="OpenPackage_P">Code[20].</param>
    procedure SetParameter(OpenShipment_P: Code[20]; OpenPackage_P: Code[20])
    begin
        OpenShipment_G := OpenShipment_P;
        OpenPackage_G := OpenPackage_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentListDocument(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnEvaluateInputPrintPackageContentListLabelAndDocument(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean);
    begin
    end;
}

