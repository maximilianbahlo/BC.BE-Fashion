/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
table 5079493 "BET FN Freight Doc Hdr Arch"
{
    // BLOCK Start Field 1000 for Archive

    Caption = 'Freight Document Header Archive';
    DrillDownPageId = "BET FN Freight Document Archs";
    LookupPageId = "BET FN Freight Document Archs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; Description; Text[50])
        {

            Caption = 'Description';
        }
        field(5; "Shipping Agent Code"; Code[10])
        {

            AccessByPermission = tabledata "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(6; "Shipping Agent Service Code"; Code[10])
        {

            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
        }
        field(7; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Total Weight"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Freight Doc Ln Arch".Weight where("Document No." = field("No.")));
            Caption = 'Total Weight';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Freight Doc Ln Arch".Quantity where("Document No." = field("No.")));
            Caption = 'Total Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Shipment Date Filter"; Text[30])
        {

            Caption = 'Shipment Date Filter';
        }
        field(14; "Customer No."; Code[20])
        {

            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(15; "No. Series"; Code[20])
        {

            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(20; "License plate truck"; Text[20])
        {

            Caption = 'License plate truck';
        }
        field(21; "Seal Number"; Text[30])
        {

            Caption = 'Seal Number';
        }
        field(30; "Logistic Document are to post"; Boolean)
        {

            Caption = 'Logistic Document are to post';
        }
        field(100; "Ship-to Name"; Text[100])
        {

            Caption = 'Ship-to Name';
        }
        field(101; "Ship-to Name 2"; Text[50])
        {

            Caption = 'Ship-to Name 2';
        }
        field(102; "Ship-to Name 3"; Text[50])
        {

            Caption = 'Ship-to Name 3';
        }
        field(103; "Ship-to Address"; Text[100])
        {

            Caption = 'Ship-to Address';
        }
        field(104; "Ship-to Address 2"; Text[50])
        {

            Caption = 'Ship-to Address 2';
        }
        field(105; "Ship-to City"; Text[30])
        {

            Caption = 'Ship-to City';
        }
        field(106; "Ship-to Contact"; Text[100])
        {

            Caption = 'Ship-to Contact';
        }
        field(107; "Ship-to Post Code"; Code[20])
        {

            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(108; "Ship-to County"; Text[30])
        {

            Caption = 'Ship-to County';
        }
        field(109; "Ship-to Country/Region Code"; Code[10])
        {

            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(120; Status; Option)
        {

            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(500; "Created Date"; Date)
        {

            Caption = 'Created Date';
            Editable = false;
        }
        field(501; "Created Time"; Time)
        {

            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(502; "Created by user"; Text[50])
        {

            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(600; "Printed Date"; Date)
        {

            Caption = 'Printed Date';
            Editable = false;
        }
        field(601; "Printed Time"; Time)
        {

            Caption = 'Printed Time';
            Editable = false;
        }
        field(602; "Printed by user"; Text[50])
        {

            Caption = 'Printed by user';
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
        }
        field(701; "Sender Name 2"; Text[50])
        {

            Caption = 'Name 2';
        }
        field(702; "Sender Address"; Text[50])
        {

            Caption = 'Address';
        }
        field(703; "Sender Address 2"; Text[50])
        {

            Caption = 'Address 2';
        }
        field(704; "Sender City"; Text[30])
        {

            Caption = 'City';
            TableRelation = if ("Sender Country/Region Code" = const('')) "Post Code".City
            else
            if ("Sender Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Sender Country/Region Code"));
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
            ExtendedDatatype = PhoneNo;
        }
        field(706; "Sender Phone No. 2"; Text[30])
        {

            Caption = 'Phone No. 2';
            ExtendedDatatype = PhoneNo;
        }
        field(707; "Sender Telex No."; Text[30])
        {

            Caption = 'Telex No.';
        }
        field(708; "Sender Fax No."; Text[30])
        {

            Caption = 'Fax No.';
        }
        field(709; "Sender Post Code"; Code[20])
        {

            Caption = 'Post Code';
            TableRelation = if ("Sender Country/Region Code" = const('')) "Post Code".Code
            else
            if ("Sender Country/Region Code" = filter(<> '')) "Post Code".Code where("Country/Region Code" = field("Sender Country/Region Code"));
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
        }
        field(711; "Sender Country/Region Code"; Code[10])
        {

            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(800; "Document No. Series"; Code[20])
        {

            Caption = 'Document No. Series';
            TableRelation = "No. Series";
        }
        field(801; "Document No."; Code[20])
        {

            Caption = 'Document No.';
        }
        field(1000; "Registering Date"; Date)
        {

            Caption = 'Registering Date';
        }
        field(1001; "Registering Time"; Time)
        {

            Caption = 'Registering Time';
        }
        field(1002; "Registering by User"; Code[50])
        {

            Caption = 'Registering by User';
        }
        field(1003; "All Lines are posted"; Boolean)
        {

            CalcFormula = - exist("BET FN Freight Doc Ln Arch" where("Document No." = field("No."),
                                                                    "Logistic Document posted" = const(false)));
            Caption = 'All Lines are posted';
            Description = 'FF, beterna CLI 19.05.21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1004; "Error in Lines"; Boolean)
        {

            CalcFormula = exist("BET FN Freight Doc Ln Arch" where("Document No." = field("No."),
                                                                       "Error by Posting" = const(true)));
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

    procedure AssistEdit(OldFreightDocumentHeaderArchive_PT: Record "BET FN Freight Doc Hdr Arch"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        FreightDocumentHeaderArchive_LT: Record "BET FN Freight Doc Hdr Arch";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FreightDocumentHeaderArchive_LT := Rec;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Freight List Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Freight List Nos."));
        if NoSeriesManagement_LC.SelectSeries(FashionSetup_LT."Freight List Nos.", OldFreightDocumentHeaderArchive_PT."No. Series",
           FreightDocumentHeaderArchive_LT."No. Series")
        then begin
            NoSeriesManagement_LC.SetSeries(FreightDocumentHeaderArchive_LT."No.");
            Rec := FreightDocumentHeaderArchive_LT;
            exit(true);
        end;

    end;
}

