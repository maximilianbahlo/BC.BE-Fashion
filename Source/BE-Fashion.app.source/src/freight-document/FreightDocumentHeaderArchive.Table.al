/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
table 5079493 "Freight DocumentHeader Archive"
{
    // BLOCK Start Field 1000 for Archive

    Caption = 'Freight Document Header Archive';
    DrillDownPageID = "Freight Document Archives";
    LookupPageID = "Freight Document Archives";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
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
        }
        field(6; "Shipping Agent Service Code"; Code[10])
        {

            Caption = 'Shipping Agent Service Code';
            DataClassification = CustomerContent;
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(7; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup ("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Total Weight"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Freight Document Line Archive".Weight WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Weight';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum ("Freight Document Line Archive".Quantity WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Shipment Date Filter"; Text[30])
        {

            Caption = 'Shipment Date Filter';
            DataClassification = CustomerContent;
        }
        field(14; "Customer No."; Code[20])
        {

            Caption = 'Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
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
        field(105; "Ship-to City"; Text[30])
        {

            Caption = 'Ship-to City';
            DataClassification = CustomerContent;
        }
        field(106; "Ship-to Contact"; Text[100])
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
        field(700; "Sender Name"; Text[50])
        {

            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(701; "Sender Name 2"; Text[50])
        {

            Caption = 'Name 2';
            DataClassification = CustomerContent;
        }
        field(702; "Sender Address"; Text[50])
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
        field(800; "Document No. Series"; Code[20])
        {

            Caption = 'Document No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(801; "Document No."; Code[20])
        {

            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }
        field(1000; "Registering Date"; Date)
        {

            Caption = 'Registering Date';
            DataClassification = CustomerContent;
        }
        field(1001; "Registering Time"; Time)
        {

            Caption = 'Registering Time';
            DataClassification = CustomerContent;
        }
        field(1002; "Registering by User"; Code[50])
        {

            Caption = 'Registering by User';
            DataClassification = CustomerContent;
        }
        field(1003; "All Lines are posted"; Boolean)
        {

            CalcFormula = Min ("Freight Document Line Archive"."Logistic Document posted" WHERE("Document No." = FIELD("No."),
                                                                                                "Logistic Document posted" = CONST(false)));
            Caption = 'All Lines are posted';
            Description = 'FF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1004; "Error in Lines"; Boolean)
        {

            CalcFormula = Exist ("Freight Document Line Archive" WHERE("Document No." = FIELD("No."),
                                                                       "Error by Posting" = CONST(true)));
            Caption = 'Error in Lines';
            Description = 'FF';
            Editable = false;
            FieldClass = FlowField;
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

    [Scope('OnPrem')]
    procedure AssistEdit(OldFreightDocumentHeaderArchive_PT: Record "Freight DocumentHeader Archive"): Boolean
    var
        FreightDocumentHeaderArchive_LT: Record "Freight DocumentHeader Archive";
        FashionSetup_LT: Record "Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        FreightDocumentHeaderArchive_LT := Rec;
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Freight List Nos.");
        if NoSeriesManagement_LC.SelectSeries(FashionSetup_LT."Freight List Nos.", OldFreightDocumentHeaderArchive_PT."No. Series",
           FreightDocumentHeaderArchive_LT."No. Series")
        then begin
            NoSeriesManagement_LC.SetSeries(FreightDocumentHeaderArchive_LT."No.");
            Rec := FreightDocumentHeaderArchive_LT;
            exit(true);
        end;

    end;
}

