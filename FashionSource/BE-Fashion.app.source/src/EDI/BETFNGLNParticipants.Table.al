/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407702 "BET FN GLN Participants"
{

    Caption = 'GLN Participants';
    DrillDownPageId = "BET FN GLN Participants";
    LookupPageId = "BET FN GLN Participants";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Customer" = r,
                      tabledata "Location" = r,
                      tabledata "Ship-to Address" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; GLN; Text[13])
        {
            Caption = 'GLN';
            NotBlank = true;
            TableRelation = "BET FN GLN".GLN;
            ToolTip = 'Specifies the GLN.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(5; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Vendor,Customer,Location,Ship-to Address,,Own ILN';
            OptionMembers = Vendor,Customer,Location,"Ship-to Address",,"Own ILN";
            ToolTip = 'Specifies the Source Type.';
            ObsoleteState = Removed;
            ObsoleteReason = '#37690 Pending - replaced by "Source Type Enum"';
            ObsoleteTag = '25.5';
        }
        field(50; SourceType; Enum "BET FN EDI Source Part. Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
            ValuesAllowed = Vendor, Customer, Location, "Ship-to Address", "Own ILN";
        }
        field(6; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = if ("SourceType" = const(Vendor)) Vendor
            else
            if ("SourceType" = const(Customer)) Customer
            else
            if ("SourceType" = const(Location)) Location
            else
            if ("SourceType" = const("Ship-to Address")) Customer;
            ToolTip = 'Specifies the Source No.';
            trigger OnValidate()
            var
                Customer_LT: Record Customer;
                Location_LT: Record Location;
                Vendor_LT: Record Vendor;
            begin
                if "SourceType" = "SourceType"::"Own ILN" then
                    TestField("Source No.", '');

                if "Source No." <> '' then
                    case "SourceType" of
                        "SourceType"::Vendor:
                            begin
                                Vendor_LT.Get("Source No.");
                                "Source Name" := Vendor_LT.Name;
                                "Source Name 2" := Vendor_LT."Name 2";
                            end;
                        "SourceType"::Customer:
                            begin
                                Customer_LT.Get("Source No.");
                                "Source Name" := Customer_LT.Name;
                                "Source Name 2" := Customer_LT."Name 2";
                            end;
                        "SourceType"::Location:
                            begin
#pragma warning disable PC0013
                                Location_LT.Get("Source No.");
#pragma warning restore PC0013
                                "Source Name" := Location_LT.Name;
                                "Source Name 2" := Location_LT."Name 2";

                            end;
                    end
                else begin
                    "Source Name" := '';
                    "Source Name 2" := '';
                end;
            end;
        }
        field(7; "Source No. 2"; Code[10])
        {
            Caption = 'Source No. 2';
            TableRelation = if ("SourceType" = const("Ship-to Address")) "Ship-to Address".Code where("Customer No." = field("Source No."));
            ToolTip = 'Specifies the Source No. 2.';
            trigger OnValidate()
            var
                ShipToAdress_LT: Record "Ship-to Address";
            begin
                if "Source No. 2" <> '' then begin
                    TestField("SourceType", "SourceType"::"Ship-to Address");

                    ShipToAdress_LT.Get("Source No.", "Source No. 2");
                    "Source Name" := ShipToAdress_LT.Name;
                    "Source Name 2" := ShipToAdress_LT."Name 2";
                end;
            end;
        }
        field(20; "Source Name"; Text[100])
        {
            Caption = 'Participant Name';
            Editable = false;
            ToolTip = 'Specifies the Source Name.';
        }
        field(21; "Source Name 2"; Text[50])
        {
            Caption = 'Participant Name 2';
            Editable = false;
            ToolTip = 'Specifies the Source Name 2.';
        }
        field(100; "Blocked For Export"; Boolean)
        {
            Caption = 'Blocked for Export';
            ToolTip = 'Specifies if the GLN is blocked for the document export.';
        }
        field(101; "Attached to Company"; Text[30])
        {
            Caption = 'Attached to Company';
            TableRelation = Company.Name;
            ToolTip = 'Specifies the Attached Company.';
        }
        field(102; "Parameter 1"; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Parameter 1.';
            ObsoleteState = Removed;
            ObsoleteReason = '#37238 - no usage outside the corresponding table and page';
            ObsoleteTag = '25.5';
        }
        field(103; "Parameter 2"; Code[10])
        {
            Caption = 'Brand Description';
            ToolTip = 'Specifies the Parameter 2.';
            ObsoleteState = Removed;
            ObsoleteReason = '#37238 - no usage outside the corresponding table and page';
            ObsoleteTag = '25.5';
        }
    }

    keys
    {
        key(Key1; GLN, "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
#pragma warning disable LC0048
        Error('Verboten.');
#pragma warning restore LC0048
    end;
}