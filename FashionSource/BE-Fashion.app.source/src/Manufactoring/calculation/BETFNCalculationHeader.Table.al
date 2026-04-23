/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
table 5138666 "BET FN Calculation Header"
{
    // SKe 24.08.2021 - removed fields "Create from User", "Create Date". Replaced with system fields.

    Caption = 'Calculation Header';
    DrillDownPageId = "BET FN Calculation List";
    LookupPageId = "BET FN Calculation List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Calcu BOM" = rd,
                      tabledata "BET FN Calculation Header" = r,
                      tabledata "BET FN Calculation Line" = rmd,
                      tabledata "BET FN Colour" = r,
                      tabledata "BET FN Material" = r,
                      tabledata "BET FN PDM Setup" = r,
                      tabledata "Country/Region" = r,
                      tabledata "Shipment Method" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
            trigger OnValidate()
            begin
                PDM_Prod_Setup_GT.Get();
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(PDM_Prod_Setup_GT.Calculations);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item where("BET FN Ingredient" = const(false),
                                        "BET FN Item Type" = const(Production));
            ToolTip = 'Specifies the Item No.';
        }
        field(4; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(7; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(8; "Season Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Season".Description where(Code = field(Season)));
            Caption = 'Season Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Season Description.';
        }
        field(9; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Preparation,Active,Finished';
            OptionMembers = Preparation,Active,Finished;
            Editable = false;
            ToolTip = 'Specifies the Status.';
            trigger OnValidate()
            var
                CalcHeader_LT: Record "BET FN Calculation Header";
                CalculationActiveErr: Label 'Calculation %1 is active. Each modell can only have one active calculation.', Comment = '%1';
                IsHandled: Boolean;
            begin
                OnBeforeValidateStatusChange(Rec, xRec, IsHandled);
                if IsHandled then
                    exit;

                if (xRec.Status <> Status) then
                    if (Status = Status::Active) then begin
                        CalcHeader_LT.Reset();
                        CalcHeader_LT.SetRange("Item No.", "Item No.");
                        CalcHeader_LT.SetRange(Status, Status);
                        if not CalcHeader_LT.IsEmpty() then
                            Error(CalculationActiveErr, CalcHeader_LT."No.");
                    end;
            end;
        }
        field(11; "Final Caculation"; Boolean)
        {
            Caption = 'Final Calculation';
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
                if "Compare Type" <> "Compare Type"::Vendor then
                    "Base Amount Source" := "Base Amount Source"::"Calculation BOM"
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
        field(25; "Base Amount Source"; Option)
        {
            Caption = 'Base Amount Source';
            OptionCaption = 'Calculation BOM,Purchase Price';
            OptionMembers = "Calculation BOM","Purchase Price";
            ToolTip = 'Specifies the Base Amount Source.';
        }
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
        field(200; "Total BOM Amount (LCY) 1"; Decimal)
        {

            CalcFormula = sum("BET FN Calcu BOM"."Amount (LCY) 1" where("No." = field("No.")));
            Caption = 'Total BOM Amount (LCY) 1';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total BOM Amount (LCY) 1.';
        }
        field(201; "Total BOM Amount (LCY) 2"; Decimal)
        {

            CalcFormula = sum("BET FN Calcu BOM"."Amount (LCY) 2" where("No." = field("No.")));
            Caption = 'Total BOM Amount (LCY) 2';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total BOM Amount (LCY) 2.';
        }
        field(202; "Total BOM Amount (LCY) 3"; Decimal)
        {

            CalcFormula = sum("BET FN Calcu BOM"."Amount (LCY) 3" where("No." = field("No.")));
            Caption = 'Total BOM Amount (LCY) 3';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total BOM Amount (LCY) 3.';
        }
        field(203; "Total BOM Amount (LCY) 4"; Decimal)
        {

            CalcFormula = sum("BET FN Calcu BOM"."Amount (LCY) 4" where("No." = field("No.")));
            Caption = 'Total BOM Amount (LCY) 4';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total BOM Amount (LCY) 4.';
        }
        field(204; "Total BOM Amount (LCY) 5"; Decimal)
        {

            CalcFormula = sum("BET FN Calcu BOM"."Amount (LCY) 5" where("No." = field("No.")));
            Caption = 'Total BOM Amount (LCY) 5';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total BOM Amount (LCY) 5.';
        }
        field(500; "No. of Calc. per Item Season"; Integer)
        {

            CalcFormula = count("BET FN Calculation Header" where("Item No." = field("Item No."),
                                                            Season = field(Season)));
            Caption = 'No. of Calc. per Item Season';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Nr. of calc. item season.';
        }
        field(503; "Item Size Run"; Code[10])
        {

            CalcFormula = lookup("BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No.")));
            Caption = 'Item Size Run';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the size run of the item.';
        }
        field(504; "Calculation from Template"; Code[20])
        {
            Caption = 'Calculation Template';
            Editable = false;
            TableRelation = "BET FN Calculation Tmplt Hdr";
            ToolTip = 'Specifies the calculation template.';
        }
        field(505; "Vendor No."; Code[20])
        {

            CalcFormula = lookup(Item."Vendor No." where("No." = field("Item No.")));
            Caption = 'Vendor No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(506; "Calculation Templ. Descr."; Text[250])
        {
            Caption = 'Calculation Template Description';
            Editable = false;
            ToolTip = 'Specifies the description of the calculation template';
        }
        field(600; "Start Date for Sales Price"; Date)
        {
            Caption = 'Sales Price Starting Date';
            ToolTip = 'Specifies the Start Date for Sales Price.';
        }
        field(601; "Create Sales Price Calc 1"; Boolean)
        {
            Caption = 'Create Sales Price 1';
            ToolTip = 'Specifies if the sales price should be created.';
        }
        field(602; "Create Sales Price Calc 2"; Boolean)
        {
            Caption = 'Create Sales Price 2';
            ToolTip = 'Specifies if the sales price should be created.';
        }
        field(603; "Create Sales Price Calc 3"; Boolean)
        {
            Caption = 'Create Sales Price 3';
            ToolTip = 'Specifies if the sales price should be created.';
        }
        field(604; "Create Sales Price Calc 4"; Boolean)
        {
            Caption = 'Create Sales Price 4';
            ToolTip = 'Specifies if the sales price should be created.';
        }
        field(605; "Create Sales Price Calc 5"; Boolean)
        {
            Caption = 'Create Sales Price 5';
            ToolTip = 'Specifies if the sales price should be created.';
        }
        field(700; "Purchase Price"; Decimal)
        {

            BlankZero = true;
            CalcFormula = lookup("BET FN Calculation Line"."Calculation 1" where("No." = field("No."),
                                                                           "For Calc.List is Purch Price" = filter(true)));
            Caption = 'Purchase Price';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Purchase Price.';
        }
        field(701; "Sales Price"; Decimal)
        {

            BlankZero = true;
            CalcFormula = lookup("BET FN Calculation Line"."Calculation 1" where("No." = field("No."),
                                                                           "For Calc.List is Sales Price" = filter(true)));
            Caption = 'Sales Price';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sales Price.';
        }
        field(702; "Gross Sales Price"; Decimal)
        {

            BlankZero = true;
            CalcFormula = lookup("BET FN Calculation Line"."Calculation 1" where("No." = field("No."),
                                                                           "For Calc.List is GrSales Price" = filter(true)));
            Caption = 'Gross Sales Price';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Gross Sales Price.';
        }
        field(703; Margin; Decimal)
        {

            BlankZero = true;
            CalcFormula = lookup("BET FN Calculation Line"."Calculation 1" where("No." = field("No."),
                                                                           "For Calc.List is Margin" = filter(true)));
            Caption = 'Margin';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Margin.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Season)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CalcBOM_LT: Record "BET FN Calcu BOM";
        CalcLine_LT: Record "BET FN Calculation Line";
    begin
        TestField(Status, Status::Preparation);

        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", "No.");
        CalcLine_LT.DeleteAll(true);

        CalcBOM_LT.Reset();
        CalcBOM_LT.SetRange("No.", "No.");
        CalcBOM_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            PDM_Prod_Setup_GT.Get();
            PDM_Prod_Setup_GT.TestField(Calculations);
            if NoSeries.AreRelated(PDM_Prod_Setup_GT.Calculations, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := PDM_Prod_Setup_GT.Calculations;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    trigger OnModify()
    var
        CalcLine_LT: Record "BET FN Calculation Line";
    begin
        TestField(Season);
        TestField(Status, Status::Preparation);

        CalcLine_LT.Reset();
        CalcLine_LT.SetRange("No.", "No.");
        CalcLine_LT.ModifyAll("Calculation 1", 0);
        CalcLine_LT.ModifyAll("Calculation 2", 0);
        CalcLine_LT.ModifyAll("Calculation 3", 0);
        CalcLine_LT.ModifyAll("Calculation 4", 0);
        CalcLine_LT.ModifyAll("Calculation 5", 0);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        PDM_Prod_Setup_GT: Record "BET FN PDM Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(OldCalcHeader: Record "BET FN Calculation Header"): Boolean
    var
        CalcHeader_LT: Record "BET FN Calculation Header";
    begin
        PDM_Prod_Setup_GT.Get();
        CalcHeader_LT := Rec;
        PDM_Prod_Setup_GT.Get();
        PDM_Prod_Setup_GT.TestField(Calculations);
        if NoSeries.LookupRelatedNoSeries(PDM_Prod_Setup_GT.Calculations, OldCalcHeader."No. Series", CalcHeader_LT."No. Series")
        then begin
            Rec."No." := NoSeries.GetNextNo(CalcHeader_LT."No. Series");
            Rec := CalcHeader_LT;
            exit(true);
        end;

    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateStatusChange(var FNCalculationHeader: Record "BET FN Calculation Header"; xFNCalculationHeader: Record "BET FN Calculation Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetMaterial(var DescriptionCalculation: Text[100]; CompareCode: Code[20]; Material: Record "BET FN Material"; var IsHandled: Boolean)
    begin
    end;
}

