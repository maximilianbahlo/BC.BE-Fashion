/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407511 "BET FN Scanpage Package Weight"
{
    ApplicationArea = All;
    UsageCategory = Tasks;
    Caption = 'Scanpage Package Weight';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;

    layout
    {
        area(content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Package Weighing';
                group(Control1117300001)
                {
                    ShowCaption = false;
                    field(Input; Input_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Input.';
                        Caption = 'Input';

                        trigger OnValidate()
                        var
                            WhsShipHeader_LT: Record "Warehouse Shipment Header";
                            Customer_LT: Record Customer;
                            PackageLine_LT: Record "BET FN Package Line";
                            LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
                            CustomerNo_L: Code[20];
                            CompanyName_L: Text[30];
                            DecimalBuffer_L: Decimal;
                            IsHandled: Boolean;
                        begin
                            case ExpectedInput_G of
                                ExpectedInput_G::Paket:
                                    if PackageHeader_GT.Get(Input_G) then begin
                                        WhsShipHeader_LT.Get(PackageHeader_GT."Shipment No.");
                                        WarehouseShipmentHeader_GT := WhsShipHeader_LT;
                                        LogisticMgt_LC.GetCustNoForWhsShip(WhsShipHeader_LT, CustNo_G, CustFromCompany_G);
                                        Clear(Customer_GT);
                                        Customer_GT.ChangeCompany(CustFromCompany_G);
                                        if Customer_GT.Get(CustNo_G) then;
                                        ExpectedInput_G := ExpectedInput_G::Gewicht;
                                        LastPackageNo_G := PackageHeader_GT."No.";
                                    end;
                                // else
                                //     if not IsServiceTier then
                                //         Beep(2000, 1000);
                                ExpectedInput_G::Gewicht:
                                    if Evaluate(DecimalBuffer_L, Input_G) then begin
                                        PackageHeader_GT.Validate(Weight, DecimalBuffer_L);
                                        PackageHeader_GT.Modify();

                                        PackageLine_LT.Reset();
                                        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
                                        if not PackageLine_LT.IsEmpty() then begin

                                            PackageHeader_GT.SetRecFilter();
                                            WhsShipHeader_LT.Get(PackageHeader_GT."Shipment No.");
                                            LogisticMgt_LC.GetCustNoForWhsShip(WhsShipHeader_LT, CustomerNo_L, CompanyName_L);
                                            Customer_LT.ChangeCompany(CompanyName_L);
                                            Customer_LT.Get(CustomerNo_L);

                                            IsHandled := false;
                                            OnValidateInputWeightBeforePrintPackageContentLine(PackageHeader_GT, IsHandled);
                                            if not IsHandled then
                                                Report.Run(Report::"BET FN Package Content List", false, false, PackageHeader_GT);
                                            PackageHeader_GT.Reset();
                                        end;

                                        ExpectedInput_G := ExpectedInput_G::Paket;
                                        Clear(PackageHeader_GT);
                                        Clear(Customer_GT);
                                        Clear(CustNo_G);
                                        Clear(CustFromCompany_G);
                                        Clear(WarehouseShipmentHeader_GT);
                                    end;
                            // else
                            //     if not IsServiceTier then
                            //         Beep(2000, 1000);
                            end;

                            Input_G := '';
                        end;
                    }
                    field("Expected Input"; ExpectedInput_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Expected Input.';
                        Caption = 'Expected Input';
                        Editable = false;
                    }
                }
            }
            group(InfoFrame)
            {
                Caption = 'Information';
                group(Control1117300002)
                {
                    ShowCaption = false;
                    field("Package No."; PackageHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Package No.';
                        Caption = 'Package No.';
                        Editable = false;
                    }
                    field("Shipment No."; PackageHeader_GT."Shipment No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment No.';
                        Caption = 'Shipment No.';
                        Editable = false;
                    }
                    field("Document No."; WarehouseShipmentHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No.';
                        Caption = 'Document No.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Cust. No."; CustNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Cust. No.';
                        Caption = 'Customer No.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Customer_GT.Name"; Customer_GT.Name)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer_GT.Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PackageHeader_GT.Weight.';
                        BlankZero = true;
                        Caption = 'Weight';
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Last Package No."; LastPackageNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Package No.';
                        Caption = 'Last Packageno. scanned';
                        Editable = false;
                    }
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Shipment")
            {
                Caption = 'Shipment';
                Image = Shipment;
            }
            action(PackageTracking_N)
            {
                ApplicationArea = All;
                Caption = 'Scan Tracking';
                ToolTip = 'Scan Tracking';
                Image = Track;

                trigger OnAction()
                begin
                    Clear(ScanpagePackageTracking_GP);
                    if LastPackageNo_G <> '' then begin
                        ScanpagePackageTracking_GP.SetPackageNo(LastPackageNo_G);
                        ScanpagePackageTracking_GP.ValidatePackageNo();
                    end;
                    ScanpagePackageTracking_GP.Run();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Package', Comment = 'Generated from the PromotedActionCategories property index 3.';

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
        ExpectedInput_G := ExpectedInput_G::Paket;
        Input_G := '';
    end;

    var
        PackageHeader_GT: Record "BET FN Package Header";
        Customer_GT: Record Customer;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        ScanpagePackageTracking_GP: Page "BET FN Scanpage Package Trkg";
        LastPackageNo_G: Code[20];
        Input_G: Text[30];
        ExpectedInput_G: Option Paket,Gewicht;
        CustNo_G: Code[20];
        CustFromCompany_G: Text[30];

    [IntegrationEvent(false, false)]
    local procedure OnValidateInputWeightBeforePrintPackageContentLine(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean);
    begin
    end;

}

