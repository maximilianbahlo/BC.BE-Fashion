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
                    field(Input; this.Input_G)
                    {
                        ToolTip = 'Specifies the Input.';
                        Caption = 'Input';

                        trigger OnValidate()
                        begin
                            if this.Input_G <> '' then
                                this.ValidateInput();
                        end;
                    }
                    field("Expected Input"; this.ExpectedInput_G)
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
                    field("Package No."; this.PackageHeader_GT."No.")
                    {
                        ToolTip = 'Specifies the Package No.';
                        Caption = 'Package No.';
                        Editable = false;
                    }
                    field("Shipment No."; this.PackageHeader_GT."Shipment No.")
                    {
                        ToolTip = 'Specifies the Shipment No.';
                        Caption = 'Shipment No.';
                        Editable = false;
                    }
                    field("Doc. No."; this.WarehouseShipmentHeader_GT."No.")
                    {
                        ToolTip = 'Specifies the Doc. No.';
                        Caption = 'Documentno.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Tracking ID"; this.PackageHeader_GT."Tracking ID")
                    {
                        ObsoleteTag = '23.3';
                        ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                        ObsoleteState = Pending;
                        ToolTip = 'Specifies the Tracking ID number.';
                        Caption = 'Tracking-ID No.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Tracking ID No."; this.PackageHeader_GT."Tracking ID No.")
                    {
                        ToolTip = 'Specifies the Tracking ID number.';
                        Caption = 'Tracking-ID No.';
                        Editable = false;
                    }
                    field("Cust. No."; this.CustNo_G)
                    {
                        ToolTip = 'Specifies the Cust. No.';
                        Caption = 'Customer No.';
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                    }
                    field("Customer_GT.Name"; this.Customer_GT.Name)
                    {
                        ToolTip = 'Specifies the Customer_GT.Name.';
                        Caption = 'Customer Name';
                        Editable = false;
                    }
                    field("PackageHeader_GT.Weight"; this.PackageHeader_GT.Weight)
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
        if this.Input_G = '' then
            this.ExpectedInput_G := this.ExpectedInput_G::"Package Number"
        else
            this.ExpectedInput_G := this.ExpectedInput_G::"Tracking-ID";

        this.Input_G := '';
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
        case this.ExpectedInput_G of
            this.ExpectedInput_G::"Package Number":
                this.ValidatePackageNo();
            this.ExpectedInput_G::"Tracking-ID":
                begin
                    Clear(this.WarehouseShipmentHeader_GT);
                    if not TestPackageHeader_LT.Get(this.Input_G) then begin
                        this.PackageHeader_GT.Validate("Tracking ID No.", this.Input_G);
#pragma warning disable AA0248
#pragma warning disable AL0432
                        PackageHeader_GT."Tracking ID" := CopyStr(Input_G, 1, MaxStrLen(PackageHeader_GT."Tracking ID"));
#pragma warning restore AL0432
#pragma warning restore AA0248
                        this.PackageHeader_GT.Modify();

                        PackageLine_LT.Reset();
                        PackageLine_LT.SetRange("Document No.", this.PackageHeader_GT."No.");
                        if not PackageLine_LT.IsEmpty() then begin
                            this.PackageHeader_GT.SetRecFilter();
                            WhsShipHeader_LT.Get(this.PackageHeader_GT."Shipment No.");
                            LogisticMgt_LC.GetCustNoForWhsShip(WhsShipHeader_LT, CustomerNo_L, CompanyName_L);
                            Customer_LT.ChangeCompany(CompanyName_L);
                            Customer_LT.Get(CustomerNo_L);
                            this.PackageHeader_GT.Reset();
                        end;

                        this.ExpectedInput_G := this.ExpectedInput_G::"Package Number";
                        Clear(this.PackageHeader_GT);
                        Clear(this.Customer_GT);
                        Clear(this.CustNo_G);
                        Clear(this.CustFromCompany_G);

                    end else
                        Message(ScanTrackingIDMsg);
                end;
        end;

        this.Input_G := '';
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
        if this.PackageHeader_GT.Get(this.Input_G) then begin
            WhsShipHeader_LT.Get(this.PackageHeader_GT."Shipment No.");
            this.WarehouseShipmentHeader_GT := WhsShipHeader_LT;
            LogisticMgt_LC.GetCustNoForWhsShip(WhsShipHeader_LT, this.CustNo_G, this.CustFromCompany_G);
            Clear(this.Customer_GT);
            this.Customer_GT.ChangeCompany(this.CustFromCompany_G);
            if not this.Customer_GT.Get(this.CustNo_G) then
                Clear(this.Customer_GT);
            this.ExpectedInput_G := this.ExpectedInput_G::"Tracking-ID";
        end else
            Message(PackageNotFoundMsg, this.Input_G);
    end;

    /// <summary>
    /// SetPackageNo.
    /// </summary>
    /// <param name="PackageNo_P">Code[20].</param>
    procedure SetPackageNo(PackageNo_P: Code[20])
    begin
        this.Input_G := PackageNo_P;
    end;
}

