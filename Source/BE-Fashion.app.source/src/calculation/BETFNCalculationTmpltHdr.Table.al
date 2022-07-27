/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138668 "BET FN Calculation Tmplt Hdr"
{
    Caption = 'Calculation Template Header';
    DrillDownPageID = "BET FN Calculation Templates";
    LookupPageID = "BET FN Calculation Templates";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(15; "Compare Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Type';
            OptionCaption = ' ,Vendor,Material,Colour,Country,Shipping Method';
            OptionMembers = " ",Vendor,Material,Colour,Country,"Shipping Method";

            trigger OnValidate()
            begin
                if "Compare Type" = "Compare Type"::" " then begin
                    "Compare Code 1" := '';
                    "Compare Code 2" := '';
                    "Compare Code 3" := '';
                    "Compare Code 4" := '';
                    "Compare Code 5" := '';
                end;
            end;
        }
        field(16; "Compare Code 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Code 1';
            TableRelation = if ("Compare Type" = CONST(Vendor)) Vendor
            else
            if ("Compare Type" = CONST(Country)) "Country/Region"
            else
            if ("Compare Type" = CONST(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = CONST(Material)) "BET FN Material"
            else
            if ("Compare Type" = CONST("Shipping Method")) "Shipment Method";

            trigger OnValidate()
            var
                Vend_LT: Record Vendor;
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Mat_LT: Record "BET FN Material";
                Colour_LT: Record "BET FN Colour";
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 1" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            begin
                                if "Compare Code 1" <> '' then begin
                                    Vend_LT.Get("Compare Code 1");
                                    "Description Calculation 1" := Vend_LT.Name;
                                end;
                            end;
                        "Compare Type"::Material:
                            begin
                                if "Compare Code 1" <> '' then begin
                                    Mat_LT.Get("Compare Code 1");
                                    "Description Calculation 1" := Mat_LT.Description;
                                end;
                            end;
                        "Compare Type"::Colour:
                            begin
                                if "Compare Code 1" <> '' then begin
                                    Colour_LT.Get("Compare Code 1");
                                    "Description Calculation 1" := Colour_LT.Description;
                                end;
                            end;
                        "Compare Type"::Country:
                            begin
                                if "Compare Code 1" <> '' then begin
                                    Country_LT.Get("Compare Code 1");
                                    "Description Calculation 1" := Country_LT.Name;
                                end;
                            end;
                        "Compare Type"::"Shipping Method":
                            begin
                                if "Compare Code 1" <> '' then begin
                                    ShipMeth_LT.Get("Compare Code 1");
                                    "Description Calculation 1" := ShipMeth_LT.Description;
                                end;
                            end;
                    end;
            end;
        }
        field(17; "Compare Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Code 2';
            TableRelation = if ("Compare Type" = CONST(Vendor)) Vendor
            else
            if ("Compare Type" = CONST(Country)) "Country/Region"
            else
            if ("Compare Type" = CONST(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = CONST(Material)) "BET FN Material"
            else
            if ("Compare Type" = CONST("Shipping Method")) "Shipment Method";

            trigger OnValidate()
            var
                Vend_LT: Record Vendor;
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Mat_LT: Record "BET FN Material";
                Colour_LT: Record "BET FN Colour";
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 2" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            begin
                                if "Compare Code 2" <> '' then begin
                                    Vend_LT.Get("Compare Code 2");
                                    "Description Calculation 2" := Vend_LT.Name;
                                end;
                            end;
                        "Compare Type"::Material:
                            begin
                                if "Compare Code 2" <> '' then begin
                                    Mat_LT.Get("Compare Code 2");
                                    "Description Calculation 2" := Mat_LT.Description;
                                end;
                            end;
                        "Compare Type"::Colour:
                            begin
                                if "Compare Code 2" <> '' then begin
                                    Colour_LT.Get("Compare Code 2");
                                    "Description Calculation 2" := Colour_LT.Description;
                                end;
                            end;
                        "Compare Type"::Country:
                            begin
                                if "Compare Code 2" <> '' then begin
                                    Country_LT.Get("Compare Code 2");
                                    "Description Calculation 2" := Country_LT.Name;
                                end;
                            end;
                        "Compare Type"::"Shipping Method":
                            begin
                                if "Compare Code 2" <> '' then begin
                                    ShipMeth_LT.Get("Compare Code 2");
                                    "Description Calculation 2" := ShipMeth_LT.Description;
                                end;
                            end;
                    end;
            end;
        }
        field(18; "Compare Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Code 3';
            TableRelation = if ("Compare Type" = CONST(Vendor)) Vendor
            else
            if ("Compare Type" = CONST(Country)) "Country/Region"
            else
            if ("Compare Type" = CONST(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = CONST(Material)) "BET FN Material"
            else
            if ("Compare Type" = CONST("Shipping Method")) "Shipment Method";

            trigger OnValidate()
            var
                Vend_LT: Record Vendor;
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Mat_LT: Record "BET FN Material";
                Colour_LT: Record "BET FN Colour";
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 3" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            begin
                                if "Compare Code 3" <> '' then begin
                                    Vend_LT.Get("Compare Code 3");
                                    "Description Calculation 3" := Vend_LT.Name;
                                end;
                            end;
                        "Compare Type"::Material:
                            begin
                                if "Compare Code 3" <> '' then begin
                                    Mat_LT.Get("Compare Code 3");
                                    "Description Calculation 3" := Mat_LT.Description;
                                end;
                            end;
                        "Compare Type"::Colour:
                            begin
                                if "Compare Code 3" <> '' then begin
                                    Colour_LT.Get("Compare Code 3");
                                    "Description Calculation 3" := Colour_LT.Description;
                                end;
                            end;
                        "Compare Type"::Country:
                            if "Compare Code 3" <> '' then begin
                                Country_LT.Get("Compare Code 3");
                                "Description Calculation 3" := Country_LT.Name;
                            end;
                        "Compare Type"::"Shipping Method":
                            begin
                                if "Compare Code 3" <> '' then begin
                                    ShipMeth_LT.Get("Compare Code 3");
                                    "Description Calculation 3" := ShipMeth_LT.Description;
                                end;
                            end;
                    end;
            end;
        }
        field(19; "Compare Code 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Code 4';
            TableRelation = if ("Compare Type" = CONST(Vendor)) Vendor
            else
            if ("Compare Type" = CONST(Country)) "Country/Region"
            else
            if ("Compare Type" = CONST(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = CONST(Material)) "BET FN Material"
            else
            if ("Compare Type" = CONST("Shipping Method")) "Shipment Method";

            trigger OnValidate()
            var
                Vend_LT: Record Vendor;
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Mat_LT: Record "BET FN Material";
                Colour_LT: Record "BET FN Colour";
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 4" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            begin
                                if "Compare Code 4" <> '' then begin
                                    Vend_LT.Get("Compare Code 4");
                                    "Description Calculation 4" := Vend_LT.Name;
                                end;
                            end;
                        "Compare Type"::Material:
                            begin
                                if "Compare Code 4" <> '' then begin
                                    Mat_LT.Get("Compare Code 4");
                                    "Description Calculation 4" := Mat_LT.Description;
                                end;
                            end;
                        "Compare Type"::Colour:
                            begin
                                if "Compare Code 4" <> '' then begin
                                    Colour_LT.Get("Compare Code 4");
                                    "Description Calculation 4" := Colour_LT.Description;
                                end;
                            end;
                        "Compare Type"::Country:
                            begin
                                if "Compare Code 4" <> '' then begin
                                    Country_LT.Get("Compare Code 4");
                                    "Description Calculation 4" := Country_LT.Name;
                                end;
                            end;
                        "Compare Type"::"Shipping Method":
                            begin
                                if "Compare Code 4" <> '' then begin
                                    ShipMeth_LT.Get("Compare Code 4");
                                    "Description Calculation 4" := ShipMeth_LT.Description;
                                end;
                            end;
                    end;
            end;
        }
        field(20; "Compare Code 5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compare Code 5';
            TableRelation = if ("Compare Type" = CONST(Vendor)) Vendor
            else
            if ("Compare Type" = CONST(Country)) "Country/Region"
            else
            if ("Compare Type" = CONST(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = CONST(Material)) "BET FN Material"
            else
            if ("Compare Type" = CONST("Shipping Method")) "Shipment Method";

            trigger OnValidate()
            var
                Vend_LT: Record Vendor;
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Mat_LT: Record "BET FN Material";
                Colour_LT: Record "BET FN Colour";
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 5" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            begin
                                if "Compare Code 5" <> '' then begin
                                    Vend_LT.Get("Compare Code 5");
                                    "Description Calculation 5" := Vend_LT.Name;
                                end;
                            end;
                        "Compare Type"::Material:
                            begin
                                if "Compare Code 5" <> '' then begin
                                    Mat_LT.Get("Compare Code 5");
                                    "Description Calculation 5" := Mat_LT.Description;
                                end;
                            end;
                        "Compare Type"::Colour:
                            begin
                                if "Compare Code 5" <> '' then begin
                                    Colour_LT.Get("Compare Code 5");
                                    "Description Calculation 5" := Colour_LT.Description;
                                end;
                            end;
                        "Compare Type"::Country:
                            begin
                                if "Compare Code 5" <> '' then begin
                                    Country_LT.Get("Compare Code 5");
                                    "Description Calculation 5" := Country_LT.Name;
                                end;
                            end;
                        "Compare Type"::"Shipping Method":
                            begin
                                if "Compare Code 5" <> '' then begin
                                    ShipMeth_LT.Get("Compare Code 5");
                                    "Description Calculation 5" := ShipMeth_LT.Description;
                                end;
                            end;
                    end;
            end;
        }
        field(100; "Description Calculation 1"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description Calculation 1';
        }
        field(101; "Description Calculation 2"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description Calculation 2';
        }
        field(102; "Description Calculation 3"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description Calculation 3';
        }
        field(103; "Description Calculation 4"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description Calculation 4';
        }
        field(104; "Description Calculation 5"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description Calculation 5';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CalcTemplateLine_LT: Record "BET FN Calculation Template Ln";
    begin
        CalcTemplateLine_LT.Reset();
        CalcTemplateLine_LT.SetRange(Code, Code);
        CalcTemplateLine_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

