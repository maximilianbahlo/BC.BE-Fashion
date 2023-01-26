/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407512 "BET FN Scnp Whse Shpt Stats"
{
    // FN Action erst nach Eingabe eines Paketes auf Enable True stellen, sonst ist beim Start der Page der Cursor auf der Action und nicht im Scanfeld

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Scanpage WS Statistic';
    PageType = Worksheet;

    layout
    {
        area(content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Statistic';
                group(Control5079208)
                {
                    ShowCaption = false;
                    field(InputWS_N; WhsShipNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Input WS-No.';
                        Caption = 'Input WS-No.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Clear(WarehouseShipmentHeader_GT);
                            if Page.RunModal(0, WarehouseShipmentHeader_GT) = Action::LookupOK then begin
                                WhsShipNo_G := WarehouseShipmentHeader_GT."No.";
                                CalculateValues();
                            end;
                        end;

                        trigger OnValidate()
                        var
                            WhseShipmOrFixBoxNotExistErr: Label 'Whs. Shipment or fix box with no. %1 does not exist.', Comment = '%1';
                        begin
                            if not ActionEnabled_G then
                                ActionEnabled_G := true;

                            if not WarehouseShipmentHeader_GT.Get(WhsShipNo_G) then begin
                                WarehouseShipmentHeader_GT.Reset();
                                WarehouseShipmentHeader_GT.SetRange("No.", WhsShipNo_G);
                                if not WarehouseShipmentHeader_GT.Find('-') and (WarehouseShipmentHeader_GT.Next() = 0) then
                                    Error(WhseShipmOrFixBoxNotExistErr, WhsShipNo_G);
                            end;

                            CalculateValues();
                        end;
                    }
                    field(CustNo_N; Customer_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer No.';
                        Caption = 'Customer No.';
                        Editable = false;
                    }
                    field(CustName_N; Customer_GT.Name)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field(NumberPackge_N; NumberOfPackage_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Number of Packages.';
                        BlankZero = true;
                        Caption = 'Number of Packages';
                        Editable = false;
                    }
                    field(PackageWeight_N; TotalWeight_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total of Package weight.';
                        BlankZero = true;
                        Caption = 'Total of Packageweight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(TotalQuantity_N; TotalWSQuantity_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity.';
                        BlankZero = true;
                        Caption = 'Total Quantity';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(TotalPQuantity_N; TotalPQuantity_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity in Package.';
                        BlankZero = true;
                        Caption = 'Quantity in Packages';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(OPEN_N; TotalWSQuantity_G - TotalPQuantity_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity to pack.';
                        BlankZero = true;
                        Caption = 'to pack';
                        DecimalPlaces = 0 : 2;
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
        area(processing)
        {
            action("&Details")
            {
                ApplicationArea = All;
                Caption = '&Details';
                Tooltip = '&Details';
                Image = Statistics;

                trigger OnAction()
                var
                    ScanformStatisticDetails_LF: Page "BET FN Scnp Whse Shpt StatsDtl";
                begin
                    ScanformStatisticDetails_LF.SetWhseShipmentHeader(WarehouseShipmentHeader_GT);
                    ScanformStatisticDetails_LF.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("&Details_Promoted"; "&Details")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Warehouse Shipment', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        ActionEnabled_G := false;
    end;

    var
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_GT: Record "Warehouse Shipment Line";
        Customer_GT: Record Customer;
        PackageHeader_GT: Record "BET FN Package Header";
        PackageLine_GT: Record "BET FN Package Line";
        LogisticMgt_GC: Codeunit "BET FN General Scan Mgt";
        CustNo_G: Code[20];
        CustFromCompany_G: Text[30];
        NumberOfLines_G: Integer;
        NumberOfPackage_G: Integer;
        TotalWeight_G: Decimal;
        TotalWSQuantity_G: Decimal;
        TotalPQuantity_G: Decimal;
        [InDataSet]
        ActionEnabled_G: Boolean;
        WhsShipNo_G: Code[20];

    procedure SetWhsShipNo(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentHeader_GT := WarehouseShipmentHeader_PT;
    end;

    procedure CalculateValues()
    begin
        LogisticMgt_GC.GetCustNoForWhsShip(WarehouseShipmentHeader_GT, CustNo_G, CustFromCompany_G);
        Clear(Customer_GT);
        Customer_GT.ChangeCompany(CustFromCompany_G);
        if Customer_GT.Get(CustNo_G) then;

        WarehouseShipmentLine_GT.Reset();
        WarehouseShipmentLine_GT.SetRange("No.", WarehouseShipmentHeader_GT."No.");
        NumberOfLines_G := WarehouseShipmentLine_GT.Count();

        PackageHeader_GT.Reset();
        PackageHeader_GT.SetCurrentKey("Shipment No.");
        PackageHeader_GT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
        WarehouseShipmentHeader_GT.CalcFields("BET FN Total Quantity");
        TotalWSQuantity_G := WarehouseShipmentHeader_GT."BET FN Total Quantity";

        NumberOfPackage_G := 0;
        TotalWeight_G := 0;
        TotalPQuantity_G := 0;

        if PackageHeader_GT.FindSet() then
            repeat
                NumberOfPackage_G := NumberOfPackage_G + 1;
                TotalWeight_G := TotalWeight_G + PackageHeader_GT.Weight;
                PackageLine_GT.Reset();
                PackageLine_GT.SetRange("Document No.", PackageHeader_GT."No.");
                PackageLine_GT.CalcSums(Quantity);
                TotalPQuantity_G := TotalPQuantity_G + PackageLine_GT.Quantity;
            until PackageHeader_GT.Next() = 0;
    end;
}

