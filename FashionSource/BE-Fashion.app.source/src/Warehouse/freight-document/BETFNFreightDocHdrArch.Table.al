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
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Freight Doc Hdr Arch" = r,
                      tabledata "Post Code" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; Description; Text[50])
        {

            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5; "Shipping Agent Code"; Code[10])
        {

            AccessByPermission = tabledata "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
        }
        field(6; "Shipping Agent Service Code"; Code[10])
        {

            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
        }
        field(7; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Shipping Agent Name.';
        }
        field(10; "Total Weight"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Freight Doc Ln Arch".Weight where("Document No." = field("No.")));
            Caption = 'Total Weight';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Weight.';
        }
        field(11; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Freight Doc Ln Arch".Quantity where("Document No." = field("No.")));
            Caption = 'Total Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(12; "Shipment Date Filter"; Text[30])
        {

            Caption = 'Shipment Date Filter';
            ToolTip = 'Specifies the Shipment Date Filter.';
        }
        field(14; "Customer No."; Code[20])
        {

            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No.';
        }
        field(15; "No. Series"; Code[20])
        {

            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(20; "License plate truck"; Text[20])
        {

            Caption = 'License plate truck';
            ToolTip = 'Specifies the License plate truck.';
        }
        field(21; "Seal Number"; Text[30])
        {

            Caption = 'Seal Number';
            ToolTip = 'Specifies the Seal Number.';
        }
        field(30; "Logistic Document are to post"; Boolean)
        {

            Caption = 'Logistic Document are to post';
            ToolTip = 'Specifies if the logistic document should be posted.';
        }
        field(100; "Ship-to Name"; Text[100])
        {

            Caption = 'Ship-to Name';
            ToolTip = 'Specifies the Ship-to Name.';
        }
        field(101; "Ship-to Name 2"; Text[50])
        {

            Caption = 'Ship-to Name 2';
            ToolTip = 'Specifies the Ship-to Name 2.';
        }
        field(102; "Ship-to Name 3"; Text[50])
        {

            Caption = 'Ship-to Name 3';
            ToolTip = 'Specifies the Ship-to Name 3.';
        }
        field(103; "Ship-to Address"; Text[100])
        {

            Caption = 'Ship-to Address';
            ToolTip = 'Specifies the Ship-to Address.';
        }
        field(104; "Ship-to Address 2"; Text[50])
        {

            Caption = 'Ship-to Address 2';
            ToolTip = 'Specifies the Ship-to Address 2.';
        }
#pragma warning disable AS0086
        field(105; "Ship-to City"; Text[100])
        {

            Caption = 'Ship-to City';
            ToolTip = 'Specifies the Ship-to City.';
        }
#pragma warning restore AS0086
        field(106; "Ship-to Contact"; Text[100])
        {

            Caption = 'Ship-to Contact';
            ToolTip = 'Specifies the Ship-to Contact.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Field will be removed in future release. Use "Ship-to Contact Name" instead.';
            ObsoleteTag = '26.4';
        }
        field(107; "Ship-to Post Code"; Code[20])
        {

            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Ship-to Post Code.';
        }
        field(108; "Ship-to County"; Text[30])
        {

            Caption = 'Ship-to County';
            ToolTip = 'Specifies the Ship-to County.';
        }
        field(109; "Ship-to Country/Region Code"; Code[10])
        {

            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Ship-to Country/Region Code.';
        }
        field(110; "Ship-to Contact Name"; Text[100])
        {

            Caption = 'Ship-to Contact';
            ToolTip = 'Specifies the Ship-to Contact.';
        }
        field(120; Status; Option)
        {

            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
        field(500; "Created Date"; Date)
        {

            Caption = 'Created Date';
            Editable = false;
            ToolTip = 'Specifies the creation date.';
        }
        field(501; "Created Time"; Time)
        {

            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(502; "Created by user"; Text[50])
        {

            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
        }
        field(600; "Printed Date"; Date)
        {

            Caption = 'Printed Date';
            Editable = false;
            ToolTip = 'Specifies the printing date.';
        }
        field(601; "Printed Time"; Time)
        {

            Caption = 'Printed Time';
            Editable = false;
            ToolTip = 'Specifies the printing time.';
        }
        field(602; "Printed by user"; Text[50])
        {

            Caption = 'Printed by user';
            Editable = false;
            ToolTip = 'Specifies the printing user.';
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
#pragma warning disable AS0086
        field(700; "Sender Name"; Text[100])
        {

            Caption = 'Name';
            ToolTip = 'Specifies the Sender Name.';
        }
#pragma warning restore AS0086
        field(701; "Sender Name 2"; Text[50])
        {

            Caption = 'Name 2';
            ToolTip = 'Specifies the Sender Name 2.';
        }
#pragma warning disable AS0086
        field(702; "Sender Address"; Text[100])
        {

            Caption = 'Address';
            ToolTip = 'Specifies the Sender Address.';
        }
#pragma warning restore AS0086
        field(703; "Sender Address 2"; Text[50])
        {

            Caption = 'Address 2';
            ToolTip = 'Specifies the Sender Address 2.';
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
            ToolTip = 'Specifies the Sender City.';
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
            ToolTip = 'Specifies the Sender Phone No.';
        }
        field(706; "Sender Phone No. 2"; Text[30])
        {

            Caption = 'Phone No. 2';
            ExtendedDatatype = PhoneNo;
            ToolTip = 'Specifies the Sender Phone No. 2.';
        }
        field(707; "Sender Telex No."; Text[30])
        {

            Caption = 'Telex No.';
            ToolTip = 'Specifies the Sender Telex No.';
        }
        field(708; "Sender Fax No."; Text[30])
        {

            Caption = 'Fax No.';
            ToolTip = 'Specifies the Sender Fax No.';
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
            ToolTip = 'Specifies the Sender Post Code.';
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
            ToolTip = 'Specifies the Sender County.';
        }
        field(711; "Sender Country/Region Code"; Code[10])
        {

            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Sender Country/Region Code.';
        }
        field(800; "Document No. Series"; Code[20])
        {

            Caption = 'Document No. Series';
            TableRelation = "No. Series";
        }
        field(801; "Document No."; Code[20])
        {

            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(1000; "Registering Date"; Date)
        {

            Caption = 'Registering Date';
            ToolTip = 'Specifies the Registering Date.';
        }
        field(1001; "Registering Time"; Time)
        {

            Caption = 'Registering Time';
            ToolTip = 'Specifies the Registering Time.';
        }
        field(1002; "Registering by User"; Code[50])
        {

            Caption = 'Registering by User';
            ToolTip = 'Specifies the user that has registered the document.';
        }
        field(1003; "All Lines are posted"; Boolean)
        {

            CalcFormula = - exist("BET FN Freight Doc Ln Arch" where("Document No." = field("No."),
                                                                    "Logistic Document posted" = const(false)));
            Caption = 'All Lines are posted';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies that all lines are posted.';
        }
        field(1004; "Error in Lines"; Boolean)
        {

            CalcFormula = exist("BET FN Freight Doc Ln Arch" where("Document No." = field("No."),
                                                                       "Error by Posting" = const(true)));
            Caption = 'Error in Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies that an error exists in the lines.';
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FreightDocumentHeaderArchive_LT := Rec;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Freight List Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Freight List Nos."));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT."Freight List Nos.", OldFreightDocumentHeaderArchive_PT."No. Series",
           FreightDocumentHeaderArchive_LT."No. Series")
        then begin
            Rec := FreightDocumentHeaderArchive_LT;
            Rec."No." := NoSeries.GetNextNo(FreightDocumentHeaderArchive_LT."No. Series");
            exit(true);
        end;

    end;
}

