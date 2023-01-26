/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407514 "BET FN Scanpage Package Stats"
{
    // FN Action erst nach Eingabe eines Paketes auf Enable True stellen, sonst ist beim Start der Page der Cursor auf der Action und nicht im Scanfeld

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Scanpage Pack. Statistic';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "Integer";
    SourceTableView = WHERE(Number = CONST(1));

    layout
    {
        area(content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Statistic';
                field(InputPack_N; PackageHeader_GT."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Input Package No.';
                    Caption = 'Input Packagenno.';
                    TableRelation = "BET FN Package Header";

                    trigger OnValidate()
                    begin
                        if not ActionEnabled_G then
                            ActionEnabled_G := true;

                        PackageHeader_GT.Find();
                        CalculateValues();
                    end;
                }
            }
            group(InfoFrame)
            {
                Caption = 'Information';
                group(Control1117300001)
                {
                    ShowCaption = false;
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
                    field(PackageWeight_N; PWeight_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Package weight.';
                        BlankZero = true;
                        Caption = 'Packageweight';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(TotalQuantity_N; PQuantity_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity.';
                        BlankZero = true;
                        Caption = 'Total Quantity';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(NumberPackge_N; NumberOfPackage_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Number of Packages.';
                        BlankZero = true;
                        Caption = 'Total Number of Packages WS';
                        //The DecimalPlaces property is only supported on fields of type Decimal.
                        //DecimalPlaces = 0:2;
                        Editable = false;
                    }
                    field("Tracking ID"; PackageHeader_GT."Tracking ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Tracking ID.';
                        Caption = 'Tracking ID';
                        Editable = false;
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
                    ScanformPackStatisticDet_LF: Page "BET FN Scanpage Pkg Stats Dtl";
                begin
                    ScanformPackStatisticDet_LF.SetPackageHeader(PackageHeader_GT);
                    ScanformPackStatisticDet_LF.CreateLines(PackageHeader_GT);
                    ScanformPackStatisticDet_LF.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Details_Promoted"; "&Details")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        ActionEnabled_G := false;
    end;

    var
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        Customer_GT: Record Customer;
        PackageHeader_GT: Record "BET FN Package Header";
        PackageHeader2_GT: Record "BET FN Package Header";
        PackageLine_GT: Record "BET FN Package Line";
        LogisticMgt_GC: Codeunit "BET FN General Scan Mgt";
        CustNo_G: Code[20];
        CustFromCompany_G: Text[30];
        NumberOfLines_G: Integer;
        NumberOfPackage_G: Integer;
        TotalWeight_G: Decimal;
        TotalPQuantity_G: Decimal;
        PQuantity_G: Decimal;
        PWeight_G: Decimal;
        [InDataSet]
        ActionEnabled_G: Boolean;

    procedure SetPackage(PackageNo_P: Code[20])
    begin
        PackageHeader_GT.Get(PackageNo_P);
    end;

    procedure CalculateValues()
    begin
        PackageLine_GT.Reset();
        PackageLine_GT.SetRange("Document No.", PackageHeader_GT."No.");
        PackageLine_GT.CalcSums(Quantity);
        PQuantity_G := PackageLine_GT.Quantity;
        PWeight_G := PackageHeader_GT.Weight;
        NumberOfLines_G := PackageLine_GT.Count();

        WarehouseShipmentHeader_GT.Get(PackageHeader_GT."Shipment No.");
        LogisticMgt_GC.GetCustNoForWhsShip(WarehouseShipmentHeader_GT, CustNo_G, CustFromCompany_G);
        Clear(Customer_GT);
        Customer_GT.ChangeCompany(CustFromCompany_G);
        if Customer_GT.Get(CustNo_G) then;

        NumberOfPackage_G := 0;
        TotalWeight_G := 0;
        TotalPQuantity_G := 0;

        PackageHeader2_GT.SetRange("Shipment No.", WarehouseShipmentHeader_GT."No.");
        if PackageHeader2_GT.FindSet() then
            repeat
                NumberOfPackage_G := NumberOfPackage_G + 1;
                TotalWeight_G := TotalWeight_G + PackageHeader2_GT.Weight;
                PackageLine_GT.Reset();
                PackageLine_GT.SetRange("Document No.", PackageHeader2_GT."No.");
                PackageLine_GT.CalcSums(Quantity);
                TotalPQuantity_G := TotalPQuantity_G + PackageLine_GT.Quantity;
            until PackageHeader2_GT.Next() = 0;
    end;
}

