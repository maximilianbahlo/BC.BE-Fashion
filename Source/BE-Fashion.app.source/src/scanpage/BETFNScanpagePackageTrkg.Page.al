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
    SourceTableView = where(Number = const(1));
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Insert Trackingno.';
                group(Control5079211)
                {
                    ShowCaption = false;
                    field(Input; Input_G)
                    {
                        ToolTip = 'Specifies the Input.';
                        Caption = 'Input';

                        trigger OnValidate()
                        begin
                            if Input_G <> '' then
                                ValidateInput();
                        end;
                    }
                    field("Expected Input"; ExpectedInput_G)
                    {
                        ToolTip = 'Specifies the Expected Input.';
                        Caption = 'Expected Input';
                        OptionCaption = 'Package Number,Tracking-ID';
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
                        ToolTip = 'Specifies the Package No.';
                        Caption = 'Package No.';
                        Editable = false;
                    }
                    field("Shipment No."; PackageHeader_GT."Shipment No.")
                    {
                        ToolTip = 'Specifies the Shipment No.';
                        Caption = 'Shipment No.';
                        Editable = false;
                    }
                    field("Doc. No."; WarehouseShipmentHeader_GT."No.")
                    {
                        ToolTip = 'Specifies the Doc. No.';
                        Caption = 'Documentno.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Tracking ID"; PackageHeader_GT."Tracking ID")
                    {
                        ObsoleteTag = '23.3';
                        ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                        ObsoleteState = Pending;
                        ToolTip = 'Specifies the Tracking ID number.';
                        Caption = 'Tracking-ID No.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Tracking ID No."; PackageHeader_GT."Tracking ID No.")
                    {
                        ToolTip = 'Specifies the Tracking ID number.';
                        Caption = 'Tracking-ID No.';
                        Editable = false;
                    }
                    field("Cust. No."; CustNo_G)
                    {
                        ToolTip = 'Specifies the Cust. No.';
                        Caption = 'Customer No.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Customer_GT.Name"; Customer_GT.Name)
                    {
                        ToolTip = 'Specifies the Customer_GT.Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("PackageHeader_GT.Weight"; PackageHeader_GT.Weight)
                    {
                        ToolTip = 'Specifies the PackageHeader_GT.Weight.';
                        BlankZero = true;
                        Caption = 'Weight';
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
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
            ExpectedInput_G := ExpectedInput_G::"Package Number"
        else
            ExpectedInput_G := ExpectedInput_G::"Tracking-ID";

        Input_G := '';
    end;

    var
        PackageHeader_GT: Record "BET FN Package Header";
        Customer_GT: Record Customer;
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        CustNo_G: Code[20];
        ExpectedInput_G: Option "Package Number","Tracking-ID";
        CustFromCompany_G: Text[30];
        Input_G: Text[30];

    /// <summary>
    /// ValidateInput.
    /// </summary>
    procedure ValidateInput()
    var
        TestPackageHeader_LT: Record "BET FN Package Header";
        PackageLine_LT: Record "BET FN Package Line";
        Customer_LT: Record Customer;
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        LogisticMgt_LC: Codeunit "BET FN General Scan Mgt";
        CustomerNo_L: Code[20];
        ScanTrackingIDMsg: Label 'Please scan a Tracking-ID.';
        CompanyName_L: Text[30];
    begin
        case ExpectedInput_G of
            ExpectedInput_G::"Package Number":
                ValidatePackageNo();
            ExpectedInput_G::"Tracking-ID":
                begin
                    Clear(WarehouseShipmentHeader_GT);
                    if not TestPackageHeader_LT.Get(Input_G) then begin
                        PackageHeader_GT.Validate("Tracking ID No.", Input_G);
                        PackageHeader_GT."Tracking ID" := CopyStr(Input_G, 1, MaxStrLen(PackageHeader_GT."Tracking ID"));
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

                        ExpectedInput_G := ExpectedInput_G::"Package Number";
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

    /// <summary>
    /// ValidatePackageNo.
    /// </summary>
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

    /// <summary>
    /// SetPackageNo.
    /// </summary>
    /// <param name="PackageNo_P">Code[20].</param>
    procedure SetPackageNo(PackageNo_P: Code[20])
    begin
        Input_G := PackageNo_P;
    end;
}

