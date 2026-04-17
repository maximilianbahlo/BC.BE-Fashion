/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
table 5079396 "BET FN Replenishment Header"
{
    // Fashion NOS
    // 

    Caption = 'Replenishment Header';
    DrillDownPageId = "BET FN Replenishment List";
    LookupPageId = "BET FN Replenishment List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Replenishment Header" = r,
                      tabledata "BET FN Replenishment Line" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            NotBlank = true;
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                NoSeries: Codeunit "No. Series";
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_LT.Get();
                    NoSeries.TestManual(FashionSetup_LT.Replenishments);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Turnover Time Calc. Formula"; Code[10])
        {
            Caption = 'Turnover Time Calc. Formula';
            DateFormula = true;
            ToolTip = 'Specifies the Turnover Time Calculation Formula.';
            trigger OnValidate()
            var
                DateFormErr: Label 'First Sign has to be "-"';

            begin
                CheckIfLinesExists(Rec, true);

                if "Turnover Time Calc. Formula" <> '' then begin
                    if CopyStr("Turnover Time Calc. Formula", 1, 1) <> '-' then
                        Error(DateFormErr);
                    "Sales Datefilter Text" := Format(CalcDate("Turnover Time Calc. Formula", WorkDate())) + '..' + Format(WorkDate());
                end else
                    "Sales Datefilter Text" := '';
            end;
        }
        field(4; "Order Time Calc. Formula"; Code[10])
        {
            Caption = 'Order Time Calc. Formula';
            DateFormula = true;
            ToolTip = 'Specifies the Order Time Calculation Formula.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);

                if "Order Time Calc. Formula" <> '' then
                    "Purch. Order Datefilter Text" := '..' + Format(CalcDate("Order Time Calc. Formula", WorkDate()))
                else
                    "Purch. Order Datefilter Text" := '';
            end;
        }
        field(5; "Location Filter"; Code[250])
        {
            Caption = 'Location Filter';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Location Filter.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(6; "Delete after Processing"; Boolean)
        {
            Caption = 'Delete after Processing';
            ToolTip = 'Specifies if the replenishment lines will be deleted after the documents are created.';
        }
        field(7; "Order Date"; Date)
        {
            Caption = 'Purchase Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(8; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Purchaser Code.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(9; "Type of Replenishment"; Option)
        {
            Caption = 'Type of Replenishment';
            OptionCaption = 'From Location,Create Purchase Order';
            OptionMembers = "From Location","Create Purchase Order";
            ToolTip = 'Specifies the Type of Replenishment.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(10; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            ToolTip = 'Specifies the No. Series.';
        }
        field(11; "Create Date"; Date)
        {
            Caption = 'Create Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(12; "Create Time"; Time)
        {
            Caption = 'Create Time';
            ToolTip = 'Specifies the creation time.';
        }
        field(13; "Create from User ID"; Code[50])
        {
            Caption = 'Create from User ID';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the User ID that has created the document.';
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(14; "Expected Receipt Date Order"; Date)
        {
            Caption = 'Expected Receipt Date Order';
            ToolTip = 'Specifies the Expected Receipt Date Order.';
        }
        field(15; "Purch. Order to Location"; Code[10])
        {
            Caption = 'Purch. Order to Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Purch. Order to Location.';
        }
        field(16; "Create Type of Purchase Order"; Code[10])
        {
            Caption = 'Create Type of Purchase Order';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the order type of the purchase order.';
        }
        field(17; "Sales Datefilter Text"; Text[30])
        {
            Caption = 'Sales Datefilter Text';
            ToolTip = 'Specifies the Sales Datefilter Text.';
        }
        field(18; "Purch. Order Datefilter Text"; Text[30])
        {
            Caption = 'Purch. Order Datefilter Text';
            ToolTip = 'Specifies the Purch. Order Datefilter Text.';
        }
        field(19; "Documents Created"; Boolean)
        {
            Caption = 'Documents Created';
            ToolTip = 'Specifies the Documents Created.';
            trigger OnValidate()
            begin
                if "Documents Created" then begin
                    "Documents Created From User" := BETFNHelpersGeneral.ReturnUserId();
                    "Documents Created Date" := WorkDate();
                    "Documents Created Time" := Time();
                end else begin
                    "Documents Created From User" := '';
                    "Documents Created Date" := 0D;
                    "Documents Created Time" := 0T;
                end;
            end;
        }
        field(20; "Documents Created From User"; Code[50])
        {
            Caption = 'Documents Created From User';
            ToolTip = 'Specifies the Documents Created From User.';
        }
        field(21; "Documents Created Date"; Date)
        {
            Caption = 'Documents Created Date';
            ToolTip = 'Specifies the Documents Created Date.';
        }
        field(22; "Documents Created Time"; Time)
        {
            Caption = 'Documents Created Time';
            ToolTip = 'Specifies the Documents Created Time.';
        }
        field(23; "Location Group Filter"; Code[10])
        {
            Caption = 'Location Group Filter';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group Filter.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(24; "Item No. Filter"; Text[100])
        {
            Caption = 'Item No. Filter';
            TableRelation = "Item";
            ToolTip = 'Specifies the Item No. Filter.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(28; "Colour Filter"; Text[100])
        {
            Caption = 'Colour Filter';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Filter.';
            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
        }
        field(68; "Consider Availability"; Boolean)
        {
            Caption = 'Consider Availability';
            ToolTip = 'Consider Availability instead of Inventory for central warehouses. (for replenishment of central warehosues and replenishment from central warehouses)';

            trigger OnValidate()
            begin
                CheckIfLinesExists(Rec, true);
            end;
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
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
    begin
        ReplenishmentLine_LT.SetRange("Document No.", "No.");
        ReplenishmentLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if "No." = '' then begin
            if FashionSetup_LT."Replenishments" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Replenishments"));
            if NoSeries.AreRelated(FashionSetup_LT.Replenishments, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT.Replenishments;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
        "Create Date" := WorkDate();
        "Create Time" := Time();
        "Create from User ID" := BETFNHelpersGeneral.ReturnUserId();
    end;

    trigger OnModify()
    begin
        TestField("Documents Created", false);
    end;

    var
        ReplenishmentHeader_GT: Record "BET FN Replenishment Header";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure AssistEdit(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        ReplenishmentHeader_GT := Rec;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Replenishments" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Replenishments"));
        if NoSeries.LookupRelatedNoSeries(FashionSetup_LT.Replenishments, ReplenishmentHeader_PT."No. Series",
           ReplenishmentHeader_GT."No. Series")
        then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Replenishments" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Replenishments"));
            Rec := ReplenishmentHeader_GT;
            Rec."No." := NoSeries.GetNextNo(ReplenishmentHeader_GT."No. Series");
            exit(true);
        end;

    end;

    procedure CheckIfLinesExists(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; ThrowErrorIfLinesExists_P: Boolean): Boolean
    var
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
        LinesExistErr: Label 'Change not allowd, lines existing.';
    begin
        ReplenishmentLine_LT.Reset();
        ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
        if not ReplenishmentLine_LT.IsEmpty() and ThrowErrorIfLinesExists_P then
            Error(LinesExistErr);

        exit(not ReplenishmentLine_LT.IsEmpty());
    end;
}

