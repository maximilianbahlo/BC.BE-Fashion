/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
table 5079332 "BET FN Freight Document Header"
{
    // BLOCK Start Field 1000 for Archive

    Caption = 'Freight Document Header';
    DrillDownPageID = "BET FN Freight Documents";
    LookupPageID = "BET FN Freight Documents";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeriesManagement_LC: Codeunit NoSeriesManagement;
            begin
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeriesManagement_LC.TestManual(FashionSetup_LT."Freight List Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {

            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(5; "Shipping Agent Code"; Code[10])
        {

            AccessByPermission = TableData "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            DataClassification = CustomerContent;
            TableRelation = "Shipping Agent";

            trigger OnValidate()
            begin
                ExitsLinesNoChangesPossible();
                if xRec."Shipping Agent Code" = "Shipping Agent Code" then
                    exit;

                "Shipping Agent Service Code" := '';
            end;
        }
        field(6; "Shipping Agent Service Code"; Code[10])
        {

            Caption = 'Shipping Agent Service Code';
            DataClassification = CustomerContent;
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));

            trigger OnValidate()
            begin
                ExitsLinesNoChangesPossible();
            end;
        }
        field(7; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Total Weight"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Freight Document Line".Weight WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Weight';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Freight Document Line".Quantity WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Shipment Date Filter"; Text[30])
        {

            Caption = 'Shipment Date Filter';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Date_LT: Record Date;
            begin
                ExitsLinesNoChangesPossible();
                if "Shipment Date Filter" <> '' then begin
                    Date_LT.Reset();
                    Date_LT.SetRange("Period Type", Date_LT."Period Type"::Date);
                    Date_LT.SetFilter("Period Start", "Shipment Date Filter");
                    "Shipment Date Filter" := Date_LT.GetFilter("Period Start");
                end;
            end;
        }
        field(14; "Customer No."; Code[20])
        {

            Caption = 'Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;

            trigger OnValidate()
            var
                Customer_LT: Record Customer;
            begin
                ExitsLinesNoChangesPossible();
                if "Customer No." <> '' then begin
                    Customer_LT.Get("Customer No.");
                    "Shipping Agent Code" := Customer_LT."Shipping Agent Code";
                    "Shipping Agent Service Code" := Customer_LT."Shipping Agent Service Code";
                end else begin
                    "Shipping Agent Code" := '';
                    "Shipping Agent Service Code" := '';
                end;
            end;
        }
        field(15; "No. Series"; Code[20])
        {

            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(20; "License plate truck"; Text[20])
        {

            Caption = 'License plate truck';
            DataClassification = CustomerContent;
        }
        field(21; "Seal Number"; Text[30])
        {

            Caption = 'Seal Number';
            DataClassification = CustomerContent;
        }
        field(30; "Logistic Document are to post"; Boolean)
        {

            Caption = 'Logistic Document are to post';
            DataClassification = CustomerContent;
        }
        field(100; "Ship-to Name"; Text[100])
        {

            Caption = 'Ship-to Name';
            DataClassification = CustomerContent;
        }
        field(101; "Ship-to Name 2"; Text[50])
        {

            Caption = 'Ship-to Name 2';
            DataClassification = CustomerContent;
        }
        field(102; "Ship-to Name 3"; Text[50])
        {

            Caption = 'Ship-to Name 3';
            DataClassification = CustomerContent;
        }
        field(103; "Ship-to Address"; Text[100])
        {

            Caption = 'Ship-to Address';
            DataClassification = CustomerContent;
        }
        field(104; "Ship-to Address 2"; Text[50])
        {

            Caption = 'Ship-to Address 2';
            DataClassification = CustomerContent;
        }
        field(105; "Ship-to City"; Text[100])
        {

            Caption = 'Ship-to City';
            DataClassification = CustomerContent;
        }
        field(106; "Ship-to Contact"; Text[50])
        {

            Caption = 'Ship-to Contact';
            DataClassification = CustomerContent;
        }
        field(107; "Ship-to Post Code"; Code[20])
        {

            Caption = 'Ship-to Post Code';
            DataClassification = CustomerContent;
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(108; "Ship-to County"; Text[30])
        {

            Caption = 'Ship-to County';
            DataClassification = CustomerContent;
        }
        field(109; "Ship-to Country/Region Code"; Code[10])
        {

            Caption = 'Ship-to Country/Region Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region";
        }
        field(120; Status; Option)
        {

            Caption = 'Status';
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(500; "Created Date"; Date)
        {

            Caption = 'Created Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(501; "Created Time"; Time)
        {

            Caption = 'Created Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(502; "Created by user"; Text[50])
        {

            Caption = 'Created by user';
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            begin
                if "Created by user" <> '' then begin
                    "Created Date" := WorkDate();
                    "Created Time" := Time();
                end else begin
                    "Created Date" := 0D;
                    "Created Time" := 0T;
                end;
            end;
        }
        field(600; "Printed Date"; Date)
        {

            Caption = 'Printed Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(601; "Printed Time"; Time)
        {

            Caption = 'Printed Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(602; "Printed by user"; Text[50])
        {

            Caption = 'Printed by user';
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            begin
                if "Printed by user" <> '' then begin
                    "Printed Date" := WorkDate();
                    "Printed Time" := Time();
                end else begin
                    "Printed Date" := 0D;
                    "Printed Time" := 0T;
                end;
            end;
        }
        field(700; "Sender Name"; Text[100])
        {

            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(701; "Sender Name 2"; Text[50])
        {

            Caption = 'Name 2';
            DataClassification = CustomerContent;
        }
        field(702; "Sender Address"; Text[100])
        {

            Caption = 'Address';
            DataClassification = CustomerContent;
        }
        field(703; "Sender Address 2"; Text[50])
        {

            Caption = 'Address 2';
            DataClassification = CustomerContent;
        }
        field(704; "Sender City"; Text[30])
        {

            Caption = 'City';
            DataClassification = CustomerContent;
            TableRelation = IF ("Sender Country/Region Code" = CONST('')) "Post Code".City
            ELSE
            IF ("Sender Country/Region Code" = FILTER(<> '')) "Post Code".City WHERE("Country/Region Code" = FIELD("Sender Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PostCode_LT: Record "Post Code";
            begin
                PostCode_LT.ValidateCity("Sender City", "Sender Post Code", "Sender County", "Sender Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
            end;
        }
        field(705; "Sender Phone No."; Text[30])
        {

            Caption = 'Phone No.';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }
        field(706; "Sender Phone No. 2"; Text[30])
        {

            Caption = 'Phone No. 2';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }
        field(707; "Sender Telex No."; Text[30])
        {

            Caption = 'Telex No.';
            DataClassification = CustomerContent;
        }
        field(708; "Sender Fax No."; Text[30])
        {

            Caption = 'Fax No.';
            DataClassification = CustomerContent;
        }
        field(709; "Sender Post Code"; Code[20])
        {

            Caption = 'Post Code';
            DataClassification = CustomerContent;
            TableRelation = IF ("Sender Country/Region Code" = CONST('')) "Post Code".Code
            ELSE
            IF ("Sender Country/Region Code" = FILTER(<> '')) "Post Code".Code WHERE("Country/Region Code" = FIELD("Sender Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PostCode_LT: Record "Post Code";
            begin
                PostCode_LT.ValidatePostCode("Sender City", "Sender Post Code", "Sender County", "Sender Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
            end;
        }
        field(710; "Sender County"; Text[30])
        {

            Caption = 'County';
            DataClassification = CustomerContent;
        }
        field(711; "Sender Country/Region Code"; Code[10])
        {

            Caption = 'Country/Region Code';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region";
        }
        field(800; "Posted No. Series"; Code[20])
        {

            Caption = 'Posted No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(801; "Posted No."; Code[20])
        {

            Caption = 'Posted No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        FreightDocumentLine_LT: Record "BET FN Freight Document Line";
    begin
        TestField(Status, Status::Open);

        TestField("Printed by user", '');
        FreightDocumentLine_LT.Reset();
        FreightDocumentLine_LT.SetRange("Document No.", "No.");
        if not FreightDocumentLine_LT.IsEmpty() then
            FreightDocumentLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        TestField(Status, Status::Open);
        FashionSetup_LT.Get();
        if "No." = '' then begin
            FashionSetup_LT.TestField("Freight List Nos.");
            NoSeriesManagement_LC.InitSeries(FashionSetup_LT."Freight List Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        if "Shipment Date Filter" = '' then
            "Shipment Date Filter" := Format(WorkDate());

        GetCompanyInformationForSenderInformation(Rec);

        Validate("Created by user", UserId());
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    trigger OnRename()
    var
        Rename_Err: Label 'Rename not allowed';
    begin
        Error(Rename_Err);
    end;

    [Scope('OnPrem')]
    procedure AssistEdit(OldFreightDocHeader_PT: Record "BET FN Freight Document Header"): Boolean
    var
        FreightDocumentHeader_LT: Record "BET FN Freight Document Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        FreightDocumentHeader_LT := Rec;
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Freight List Nos.");
        if NoSeriesManagement_LC.SelectSeries(FashionSetup_LT."Freight List Nos.", OldFreightDocHeader_PT."No. Series",
           FreightDocumentHeader_LT."No. Series")
        then begin
            NoSeriesManagement_LC.SetSeries(FreightDocumentHeader_LT."No.");
            Rec := FreightDocumentHeader_LT;
            exit(true);
        end;

    end;

    [Scope('OnPrem')]
    procedure GetCompanyInformationForSenderInformation(var FreightDocumentHeader_PT: Record "BET FN Freight Document Header")
    var
        CompanyInformation_LT: Record "Company Information";
    begin
        if not CompanyInformation_LT.Get() then
            exit;
        FreightDocumentHeader_PT."Sender Name" := CompanyInformation_LT.Name;
        FreightDocumentHeader_PT."Sender Name 2" := CompanyInformation_LT."Name 2";
        FreightDocumentHeader_PT."Sender Address" := CompanyInformation_LT.Address;
        FreightDocumentHeader_PT."Sender Address 2" := CompanyInformation_LT."Address 2";
        FreightDocumentHeader_PT."Sender City" := CompanyInformation_LT.City;
        FreightDocumentHeader_PT."Sender Phone No." := CompanyInformation_LT."Phone No.";
        FreightDocumentHeader_PT."Sender Phone No. 2" := CompanyInformation_LT."Phone No. 2";
        FreightDocumentHeader_PT."Sender Telex No." := CompanyInformation_LT."Telex No.";
        FreightDocumentHeader_PT."Sender Fax No." := CompanyInformation_LT."Fax No.";
        FreightDocumentHeader_PT."Sender Post Code" := CompanyInformation_LT."Post Code";
        FreightDocumentHeader_PT."Sender County" := CompanyInformation_LT.County;
        FreightDocumentHeader_PT."Sender Country/Region Code" := CompanyInformation_LT."Country/Region Code";
    end;

    local procedure ExitsLinesNoChangesPossible()
    var
        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
        ChangeNotPossibleErr: Label 'There are exists lines\Changes are not possible.';
    begin
        if FreightDocumentMgt_LC.ExistsFreightDocumentLines(Rec) then
            Error(ChangeNotPossibleErr);
    end;
}

