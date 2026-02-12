/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
table 5079332 "BET FN Freight Document Header"
{
    Caption = 'Freight Document Header';
    DrillDownPageId = "BET FN Freight Documents";
    LookupPageId = "BET FN Freight Documents";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Freight Document Header" = r,
                      tabledata "BET FN Freight Document Line" = rd,
                      tabledata "Company Information" = r,
                      tabledata "Customer" = r,
                      tabledata "Date" = r,
                      tabledata "Post Code" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                FashionSetup_LT.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(FashionSetup_LT."Freight List Nos.");
                    "No. Series" := '';
                end;
            end;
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
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
            trigger OnValidate()
            begin
                ExitsLinesNoChangesPossible();
            end;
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
            CalcFormula = sum("BET FN Freight Document Line".Weight where("Document No." = field("No.")));
            Caption = 'Total Weight';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Weight.';
        }
        field(11; "Total Quantity"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Freight Document Line".Quantity where("Document No." = field("No.")));
            Caption = 'Total Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(12; "Shipment Date Filter"; Text[30])
        {

            Caption = 'Shipment Date Filter';
            ToolTip = 'Specifies the Shipment Date Filter.';
            trigger OnValidate()
            var
                Date_LT: Record Date;
            begin
                ExitsLinesNoChangesPossible();
                if "Shipment Date Filter" <> '' then begin
                    Date_LT.Reset();
                    Date_LT.SetRange("Period Type", Date_LT."Period Type"::Date);
                    Date_LT.SetFilter("Period Start", "Shipment Date Filter");
                    "Shipment Date Filter" := CopyStr(Date_LT.GetFilter("Period Start"), 1, 30);
                end;
            end;
        }
        field(14; "Customer No."; Code[20])
        {

            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No.';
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
            ToolTip = 'Specifies the Logistic Document are to post.';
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
        field(105; "Ship-to City"; Text[100])
        {

            Caption = 'Ship-to City';
            ToolTip = 'Specifies the Ship-to City.';
        }
        field(106; "Ship-to Contact"; Text[50])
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
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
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
        field(700; "Sender Name"; Text[100])
        {

            Caption = 'Name';
            ToolTip = 'Specifies the Sender Name.';
        }
        field(701; "Sender Name 2"; Text[50])
        {

            Caption = 'Name 2';
            ToolTip = 'Specifies the Sender Name 2.';
        }
        field(702; "Sender Address"; Text[100])
        {

            Caption = 'Address';
            ToolTip = 'Specifies the Sender Address.';
        }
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
        field(800; "Posted No. Series"; Code[20])
        {

            Caption = 'Posted No. Series';
            TableRelation = "No. Series";
        }
        field(801; "Posted No."; Code[20])
        {

            Caption = 'Posted No.';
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        TestField(Status, Status::Open);
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Freight List Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Freight List Nos."));
            if NoSeries.AreRelated(FashionSetup_LT."Freight List Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT."Freight List Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        if "Shipment Date Filter" = '' then
            "Shipment Date Filter" := Format(WorkDate());

        GetCompanyInformationForSenderInformation(Rec);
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

    procedure AssistEdit(OldFreightDocHeader_PT: Record "BET FN Freight Document Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        FreightDocumentHeader_LT: Record "BET FN Freight Document Header";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FreightDocumentHeader_LT := Rec;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Freight List Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Freight List Nos."));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT."Freight List Nos.", OldFreightDocHeader_PT."No. Series",
           FreightDocumentHeader_LT."No. Series")
        then begin
            Rec := FreightDocumentHeader_LT;
            Rec."No." := NoSeries.GetNextNo(FreightDocumentHeader_LT."No. Series");
            exit(true);
        end;

    end;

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

