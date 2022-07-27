/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407702 "BET FN GLN Participants"
{
    // BEDAV BL 27.05.2016 : keine EDI Adresse mehr in Source Type

    Caption = 'GLN Participants';
    DrillDownPageID = "BET FN GLN Participants";
    LookupPageID = "BET FN GLN Participants";
    DataClassification = CustomerContent;

    fields
    {
        field(1; GLN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN';
            NotBlank = true;
            TableRelation = "BET FN GLN".GLN;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'BEDAV BL 27.05.2016 keine EDI Adresse mehr';
            OptionCaption = 'Vendor,Customer,Location,Ship-to Address,,Own ILN';
            OptionMembers = Vendor,Customer,Location,"Ship-to Address",,"Own ILN";
        }
        field(6; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            TableRelation = if ("Source Type" = CONST(Vendor)) Vendor
            else
            if ("Source Type" = CONST(Customer)) Customer
            else
            if ("Source Type" = CONST(Location)) Location
            else
            if ("Source Type" = CONST("Ship-to Address")) Customer;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                Customer_LT: Record Customer;
                Location_LT: Record Location;
            begin
                if "Source Type" = "Source Type"::"Own ILN" then
                    TestField("Source No.", '');

                if "Source No." <> '' then begin
                    case "Source Type" of
                        "Source Type"::Vendor:
                            begin
                                Vendor_LT.Get("Source No.");
                                "Source Name" := Vendor_LT.Name;
                                "Source Name 2" := Vendor_LT."Name 2";
                            end;
                        "Source Type"::Customer:
                            begin
                                Customer_LT.Get("Source No.");
                                "Source Name" := Customer_LT.Name;
                                "Source Name 2" := Customer_LT."Name 2";
                            end;
                        "Source Type"::Location:
                            begin
                                Location_LT.Get("Source No.");
                                "Source Name" := Location_LT.Name;
                                "Source Name 2" := Location_LT."Name 2";

                            end;
                    end;
                end else begin
                    "Source Name" := '';
                    "Source Name 2" := '';
                end;
            end;
        }
        field(7; "Source No. 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 2';
            TableRelation = if ("Source Type" = CONST("Ship-to Address")) "Ship-to Address".Code WHERE("Customer No." = FIELD("Source No."));

            trigger OnValidate()
            var
                ShipToAdress_LT: Record "Ship-to Address";
            begin
                if "Source No. 2" <> '' then begin
                    TestField("Source Type", "Source Type"::"Ship-to Address");

                    ShipToAdress_LT.Get("Source No.", "Source No. 2");
                    "Source Name" := ShipToAdress_LT.Name;
                    "Source Name 2" := ShipToAdress_LT."Name 2";
                end;
            end;
        }
        field(20; "Source Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Participant Name';
            Editable = false;
        }
        field(21; "Source Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Participant Name 2';
            Editable = false;
        }
        field(100; "Blocked For Export"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked for Export';
        }
        field(101; "Attached to Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Company';
            TableRelation = Company.Name;
        }
        field(102; "Parameter 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(103; "Parameter 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Description';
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
        Error('Verboten.');
    end;
}