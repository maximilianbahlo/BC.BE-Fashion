/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407694 "BET FN MDE Package Statistic"
{
    // FN Action erst nach Eingabe eines Paketes auf Enable True stellen, sonst ist beim Start der Page der Cursor auf der Action und nicht im Scanfeld

    Caption = 'MDE Package Statistic';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "Integer";
    SourceTableView = where(Number = const(1));
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(InfoFrame)
            {
                Caption = 'Information';
                field(PackageNo; PackageHeader_GT."No.")
                {
                    Caption = 'Package No.';
                    Editable = false;
                    ToolTip = 'Specifies the Packagenumber.';
                }
#pragma warning disable AW0009
                field(PictureForContainer; PackageHeader_GT."Picking Container Picture")
                {
#pragma warning restore AW0009
                    Caption = 'Picture';
                    Editable = false;
                    ToolTip = 'Specifies the picture for container. Only for Multi Orders or One Item Orders.';
                }
                field(CustNo_N; Customer_GT."No.")
                {
                    Caption = 'Customer No.';
                    Editable = false;
                    ToolTip = 'Specifies the current Customer Number.';
                }
                field(CustName_N; Customer_GT.Name)
                {
                    Caption = 'Customer Name';
                    Editable = false;
                    ToolTip = 'Specifies the current Customer Name.';
                }
                field(PackageWeight_N; PWeight_G)
                {
                    BlankZero = true;
                    Caption = 'Packageweight';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    ToolTip = 'Specifies the current Package weight.';
                }
                field(TotalQuantity_N; PQuantity_G)
                {
                    BlankZero = true;
                    Caption = 'Total Quantity';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                    ToolTip = 'Specifies the total quantity in Package.';
                }
                field(NumberPackge_N; NumberOfPackage_G)
                {
                    BlankZero = true;
                    Caption = 'Total Number of Packages WS';
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 0:2;
                    Editable = false;
                    ToolTip = 'Specifies the total quantity no. of Package in Whs. Shipment.';
                }
                field(TrackingID; PackageHeader_GT."Tracking ID")
                {
                    ObsoleteTag = '23.3';
                    ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                    ObsoleteState = Pending;
                    Caption = 'Tracking ID No.';
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the current Tracking ID number from Shipping Agent.';
                }
                field(TrackingIDNo; PackageHeader_GT."Tracking ID No.")
                {
                    Caption = 'Tracking ID No.';
                    Editable = false;
                    ToolTip = 'Specifies the current Tracking ID number from Shipping Agent.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Details")
            {
                Caption = 'Details';
                Image = Statistics;
                ToolTip = 'Specifies the Package Line for one Package.';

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

    var
        PackageHeader2_GT: Record "BET FN Package Header";
        PackageHeader_GT: Record "BET FN Package Header";
        PackageLine_GT: Record "BET FN Package Line";
        Customer_GT: Record Customer;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        LogisticMgt_GC: Codeunit "BET FN General Scan Mgt";
        CustNo_G: Code[20];
        PQuantity_G: Decimal;
        PWeight_G: Decimal;
        TotalPQuantity_G: Decimal;
        TotalWeight_G: Decimal;
        NumberOfPackage_G: Integer;
        CustFromCompany_G: Text[30];


    /// <summary>
    /// SetPackage.
    /// </summary>
    /// <param name="PackageNo_P">Code[20].</param>
    procedure SetPackage(PackageNo_P: Code[20])
    begin
        PackageHeader_GT.Get(PackageNo_P);
        PackageHeader_GT.CalcFields("Picking Container Picture");
    end;


    /// <summary>
    /// CalculateValues.
    /// </summary>
    procedure CalculateValues()
    begin
        PackageLine_GT.Reset();
        PackageLine_GT.SetRange("Document No.", PackageHeader_GT."No.");
        PackageLine_GT.CalcSums(Quantity);
        PQuantity_G := PackageLine_GT.Quantity;
        PWeight_G := PackageHeader_GT.Weight;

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

