/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407517 "BET FN Scanpage Package Trkg"
{
    Caption = 'Scanpage Package Tracking';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "Integer";
    SourceTableView = WHERE(Number = CONST(1));

    layout
    {
        area(content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Insert Trackingno.';
                group(Control5079211)
                {
                    ShowCaption = false;
                    field(Input; Input_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Input.';
                        Caption = 'Input';

                        trigger OnValidate()
                        begin
                            if Input_G <> '' then
                                ValidateInput();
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
                group(Control5079207)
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
                    field("Doc. No."; WarehouseShipmentHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Doc. No.';
                        Caption = 'Documentno.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = TRUE;
                    }
                    field("Tracking ID"; PackageHeader_GT."Tracking ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Tracking ID.';
                        Caption = 'Tracking-ID';
                        Editable = false;
                    }
                    field("Cust. No."; CustNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Cust. No.';
                        Caption = 'Customer No.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = TRUE;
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
                        StyleExpr = TRUE;
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if Input_G = '' then
            ExpectedInput_G := ExpectedInput_G::Paketnummer
        else
            ExpectedInput_G := ExpectedInput_G::"Tracking-ID";

        Input_G := '';
    end;

    var
        PackageHeader_GT: Record "BET FN Package Header";
        Customer_GT: Record Customer;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        Input_G: Text[30];
        ExpectedInput_G: Option Paketnummer,"Tracking-ID";
        CustNo_G: Code[20];
        CustFromCompany_G: Text[30];

    [Scope('OnPrem')]
    procedure ValidateInput()
    var
        TestPackageHeader_LT: Record "BET FN Package Header";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        Customer_LT: Record Customer;
        PackageLine_LT: Record "BET FN Package Line";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        CustomerNo_L: Code[20];
        CompanyName_L: Text[30];
        ScanTrackingIDMsg: Label 'Please scan a Tracking-ID.';
    begin
        case ExpectedInput_G of
            ExpectedInput_G::Paketnummer:
                ValidatePackageNo();
            ExpectedInput_G::"Tracking-ID":
                begin
                    Clear(WarehouseShipmentHeader_GT);
                    if not TestPackageHeader_LT.Get(Input_G) then begin
                        PackageHeader_GT.Validate("Tracking ID", Input_G);
                        PackageHeader_GT.Modify();

                        PackageLine_LT.Reset();
                        PackageLine_LT.SetRange("Document No.", PackageHeader_GT."No.");
                        if not PackageLine_LT.IsEmpty() then begin
                            PackageHeader_GT.SetRecFilter();
                            WhsShipHeader_LT.Get(PackageHeader_GT."Shipment No.");
                            LogisticMgt_LC.GetCustNoForWhsShip(WhsShipHeader_LT, CustomerNo_L, CompanyName_L);
                            Customer_LT.ChangeCompany(CompanyName_L);
                            Customer_LT.Get(CustomerNo_L);
                            PackageHeader_GT.Reset();
                        end;

                        ExpectedInput_G := ExpectedInput_G::Paketnummer;
                        Clear(PackageHeader_GT);
                        Clear(Customer_GT);
                        Clear(CustNo_G);
                        Clear(CustFromCompany_G);

                    end else
                        Message(ScanTrackingIDMsg);
                end;
        end;

        Input_G := '';
    end;

    [Scope('OnPrem')]
    procedure ValidatePackageNo()
    var
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        PackageNotFoundMsg: Label 'Package %1 not found.', Comment = '%1';
    begin
        if PackageHeader_GT.Get(Input_G) then begin
            WhsShipHeader_LT.Get(PackageHeader_GT."Shipment No.");
            WarehouseShipmentHeader_GT := WhsShipHeader_LT;
            LogisticMgt_LC.GetCustNoForWhsShip(WhsShipHeader_LT, CustNo_G, CustFromCompany_G);
            Clear(Customer_GT);
            Customer_GT.ChangeCompany(CustFromCompany_G);
            if not Customer_GT.Get(CustNo_G) then
                Clear(Customer_GT);
            ExpectedInput_G := ExpectedInput_G::"Tracking-ID";
        end else
            Message(PackageNotFoundMsg, Input_G);
    end;

    [Scope('OnPrem')]
    procedure SetPackageNo(PackageNo_P: Code[20])
    begin
        Input_G := PackageNo_P;
    end;
}

