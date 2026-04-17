/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138668 "BET FN Calculation Tmplt Hdr"
{
    Caption = 'Calculation Template Header';
    DrillDownPageId = "BET FN Calculation Templates";
    LookupPageId = "BET FN Calculation Templates";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Calculation Template Ln" = rd,
                      tabledata "BET FN Colour" = r,
                      tabledata "BET FN Material" = r,
                      tabledata "Country/Region" = r,
                      tabledata "Shipment Method" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(15; "Compare Type"; Option)
        {
            Caption = 'Compare Type';
            OptionCaption = ' ,Vendor,Material,Colour,Country,Shipping Method';
            OptionMembers = " ",Vendor,Material,Colour,Country,"Shipping Method";
            ToolTip = 'Specifies the Compare Type.';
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
#pragma warning disable AS0086
        field(16; "Compare Code 1"; Code[35])
        {
            Caption = 'Compare Code 1';
            TableRelation = if ("Compare Type" = const(Vendor)) Vendor
            else
            if ("Compare Type" = const(Country)) "Country/Region"
            else
            if ("Compare Type" = const(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = const(Material)) "BET FN Material"
            else
            if ("Compare Type" = const("Shipping Method")) "Shipment Method";
            ToolTip = 'Specifies the Compare Code 1.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                Mat_LT: Record "BET FN Material";
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Vend_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 1" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            if "Compare Code 1" <> '' then begin
                                Vend_LT.Get(CopyStr("Compare Code 1", 1, MaxStrLen(Vend_LT."No.")));
                                "Description Calculation 1" := Vend_LT.Name;
                            end;
                        "Compare Type"::Material:
                            begin
                                OnBeforeGetMaterial("Description Calculation 1", CopyStr("Compare Code 1", 1, MaxStrLen(Mat_LT.Code)), Mat_LT, IsHandled);
                                if not IsHandled then
                                    if "Compare Code 1" <> '' then begin
                                        Mat_LT.Get(CopyStr("Compare Code 1", 1, MaxStrLen(Mat_LT.Code)));
                                        "Description Calculation 1" := Mat_LT.Description;
                                    end;
                            end;
                        "Compare Type"::Colour:
                            if "Compare Code 1" <> '' then begin
                                Colour_LT.Get("Compare Code 1");
                                "Description Calculation 1" := Colour_LT.Description;
                            end;
                        "Compare Type"::Country:
                            if "Compare Code 1" <> '' then begin
                                Country_LT.Get(CopyStr("Compare Code 1", 1, MaxStrLen(Country_LT.Code)));
                                "Description Calculation 1" := Country_LT.Name;
                            end;
                        "Compare Type"::"Shipping Method":
                            if "Compare Code 1" <> '' then begin
                                ShipMeth_LT.Get(CopyStr("Compare Code 1", 1, MaxStrLen(ShipMeth_LT.Code)));
                                "Description Calculation 1" := ShipMeth_LT.Description;
                            end;
                    end;
            end;
        }
        field(17; "Compare Code 2"; Code[35])
        {
            Caption = 'Compare Code 2';
            TableRelation = if ("Compare Type" = const(Vendor)) Vendor
            else
            if ("Compare Type" = const(Country)) "Country/Region"
            else
            if ("Compare Type" = const(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = const(Material)) "BET FN Material"
            else
            if ("Compare Type" = const("Shipping Method")) "Shipment Method";
            ToolTip = 'Specifies the Compare Code 2.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                Mat_LT: Record "BET FN Material";
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Vend_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 2" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            if "Compare Code 2" <> '' then begin
                                Vend_LT.Get(CopyStr("Compare Code 2", 1, MaxStrLen(Vend_LT."No.")));
                                "Description Calculation 2" := Vend_LT.Name;
                            end;
                        "Compare Type"::Material:
                            begin
                                OnBeforeGetMaterial("Description Calculation 2", CopyStr("Compare Code 2", 1, MaxStrLen(Mat_LT.Code)), Mat_LT, IsHandled);
                                if not IsHandled then
                                    if "Compare Code 2" <> '' then begin
                                        Mat_LT.Get(CopyStr("Compare Code 2", 1, MaxStrLen(Mat_LT.Code)));
                                        "Description Calculation 2" := Mat_LT.Description;
                                    end;
                            end;
                        "Compare Type"::Colour:
                            if "Compare Code 2" <> '' then begin
                                Colour_LT.Get("Compare Code 2");
                                "Description Calculation 2" := Colour_LT.Description;
                            end;
                        "Compare Type"::Country:
                            if "Compare Code 2" <> '' then begin
                                Country_LT.Get(CopyStr("Compare Code 2", 1, MaxStrLen(Country_LT.Code)));
                                "Description Calculation 2" := Country_LT.Name;
                            end;
                        "Compare Type"::"Shipping Method":
                            if "Compare Code 2" <> '' then begin
                                ShipMeth_LT.Get(CopyStr("Compare Code 2", 1, MaxStrLen(ShipMeth_LT.Code)));
                                "Description Calculation 2" := ShipMeth_LT.Description;
                            end;
                    end;
            end;
        }
        field(18; "Compare Code 3"; Code[35])
        {
            Caption = 'Compare Code 3';
            TableRelation = if ("Compare Type" = const(Vendor)) Vendor
            else
            if ("Compare Type" = const(Country)) "Country/Region"
            else
            if ("Compare Type" = const(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = const(Material)) "BET FN Material"
            else
            if ("Compare Type" = const("Shipping Method")) "Shipment Method";
            ToolTip = 'Specifies the Compare Code 3.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                Mat_LT: Record "BET FN Material";
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Vend_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 3" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            if "Compare Code 3" <> '' then begin
                                Vend_LT.Get(CopyStr("Compare Code 3", 1, MaxStrLen(Vend_LT."No.")));
                                "Description Calculation 3" := Vend_LT.Name;
                            end;
                        "Compare Type"::Material:
                            begin
                                OnBeforeGetMaterial("Description Calculation 3", CopyStr("Compare Code 3", 1, MaxStrLen(Mat_LT.Code)), Mat_LT, IsHandled);
                                if not IsHandled then
                                    if "Compare Code 3" <> '' then begin
                                        Mat_LT.Get(CopyStr("Compare Code 3", 1, MaxStrLen(Mat_LT.Code)));
                                        "Description Calculation 3" := Mat_LT.Description;
                                    end;
                            end;
                        "Compare Type"::Colour:
                            if "Compare Code 3" <> '' then begin
                                Colour_LT.Get("Compare Code 3");
                                "Description Calculation 3" := Colour_LT.Description;
                            end;
                        "Compare Type"::Country:
                            if "Compare Code 3" <> '' then begin
                                Country_LT.Get(CopyStr("Compare Code 3", 1, MaxStrLen(Country_LT.Code)));
                                "Description Calculation 3" := Country_LT.Name;
                            end;
                        "Compare Type"::"Shipping Method":
                            if "Compare Code 3" <> '' then begin
                                ShipMeth_LT.Get(CopyStr("Compare Code 3", 1, MaxStrLen(ShipMeth_LT.Code)));
                                "Description Calculation 3" := ShipMeth_LT.Description;
                            end;
                    end;
            end;
        }
        field(19; "Compare Code 4"; Code[35])
        {
            Caption = 'Compare Code 4';
            TableRelation = if ("Compare Type" = const(Vendor)) Vendor
            else
            if ("Compare Type" = const(Country)) "Country/Region"
            else
            if ("Compare Type" = const(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = const(Material)) "BET FN Material"
            else
            if ("Compare Type" = const("Shipping Method")) "Shipment Method";
            ToolTip = 'Specifies the Compare Code 4.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                Mat_LT: Record "BET FN Material";
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Vend_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 4" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            if "Compare Code 4" <> '' then begin
                                Vend_LT.Get(CopyStr("Compare Code 4", 1, MaxStrLen(Vend_LT."No.")));
                                "Description Calculation 4" := Vend_LT.Name;
                            end;
                        "Compare Type"::Material:
                            begin
                                OnBeforeGetMaterial("Description Calculation 4", CopyStr("Compare Code 4", 1, MaxStrLen(Mat_LT.Code)), Mat_LT, IsHandled);
                                if not IsHandled then
                                    if "Compare Code 4" <> '' then begin
                                        Mat_LT.Get(CopyStr("Compare Code 4", 1, MaxStrLen(Mat_LT.Code)));
                                        "Description Calculation 4" := Mat_LT.Description;
                                    end;
                            end;
                        "Compare Type"::Colour:
                            if "Compare Code 4" <> '' then begin
                                Colour_LT.Get("Compare Code 4");
                                "Description Calculation 4" := Colour_LT.Description;
                            end;
                        "Compare Type"::Country:
                            if "Compare Code 4" <> '' then begin
                                Country_LT.Get(CopyStr("Compare Code 4", 1, MaxStrLen(Country_LT.Code)));
                                "Description Calculation 4" := Country_LT.Name;
                            end;
                        "Compare Type"::"Shipping Method":
                            if "Compare Code 4" <> '' then begin
                                ShipMeth_LT.Get(CopyStr("Compare Code 4", 1, MaxStrLen(ShipMeth_LT.Code)));
                                "Description Calculation 4" := ShipMeth_LT.Description;
                            end;
                    end;
            end;
        }
        field(20; "Compare Code 5"; Code[35])
        {
            Caption = 'Compare Code 5';
            TableRelation = if ("Compare Type" = const(Vendor)) Vendor
            else
            if ("Compare Type" = const(Country)) "Country/Region"
            else
            if ("Compare Type" = const(Colour)) "BET FN Colour"
            else
            if ("Compare Type" = const(Material)) "BET FN Material"
            else
            if ("Compare Type" = const("Shipping Method")) "Shipment Method";
            ToolTip = 'Specifies the Compare Code 5.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                Mat_LT: Record "BET FN Material";
                Country_LT: Record "Country/Region";
                ShipMeth_LT: Record "Shipment Method";
                Vend_LT: Record Vendor;
                IsHandled: Boolean;
            begin
                // ,Vendor,Material,Colour,Country,Shipping Method

                if "Compare Code 5" <> '' then
                    case "Compare Type" of
                        "Compare Type"::Vendor:
                            if "Compare Code 5" <> '' then begin
                                Vend_LT.Get(CopyStr("Compare Code 5", 1, MaxStrLen(Vend_LT."No.")));
                                "Description Calculation 5" := Vend_LT.Name;
                            end;
                        "Compare Type"::Material:
                            begin
                                OnBeforeGetMaterial("Description Calculation 5", CopyStr("Compare Code 5", 1, MaxStrLen(Mat_LT.Code)), Mat_LT, IsHandled);
                                if not IsHandled then
                                    if "Compare Code 5" <> '' then begin
                                        Mat_LT.Get(CopyStr("Compare Code 5", 1, MaxStrLen(Mat_LT.Code)));
                                        "Description Calculation 5" := Mat_LT.Description;
                                    end;
                            end;
                        "Compare Type"::Colour:
                            if "Compare Code 5" <> '' then begin
                                Colour_LT.Get("Compare Code 5");
                                "Description Calculation 5" := Colour_LT.Description;
                            end;
                        "Compare Type"::Country:
                            if "Compare Code 5" <> '' then begin
                                Country_LT.Get(CopyStr("Compare Code 5", 1, MaxStrLen(Country_LT.Code)));
                                "Description Calculation 5" := Country_LT.Name;
                            end;
                        "Compare Type"::"Shipping Method":
                            if "Compare Code 5" <> '' then begin
                                ShipMeth_LT.Get(CopyStr("Compare Code 5", 1, MaxStrLen(ShipMeth_LT.Code)));
                                "Description Calculation 5" := ShipMeth_LT.Description;
                            end;
                    end;
            end;
        }
#pragma warning restore AS0086
        field(100; "Description Calculation 1"; Text[100])
        {
            Caption = 'Description Calculation 1';
            ToolTip = 'Specifies the Description Calculation 1.';
        }
        field(101; "Description Calculation 2"; Text[100])
        {
            Caption = 'Description Calculation 2';
            ToolTip = 'Specifies the Description Calculation 2.';
        }
        field(102; "Description Calculation 3"; Text[100])
        {
            Caption = 'Description Calculation 3';
            ToolTip = 'Specifies the Description Calculation 3.';
        }
        field(103; "Description Calculation 4"; Text[100])
        {
            Caption = 'Description Calculation 4';
            ToolTip = 'Specifies the Description Calculation 4.';
        }
        field(104; "Description Calculation 5"; Text[100])
        {
            Caption = 'Description Calculation 5';
            ToolTip = 'Specifies the Description Calculation 5.';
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetMaterial(var DescriptionCalculation: Text[100]; CompareCode: Code[20]; Material: Record "BET FN Material"; var IsHandled: Boolean)
    begin
    end;
}

