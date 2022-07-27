/// <summary>
/// [wholesale-availability]
/// Modules: 
/// </summary>
table 5079306 "BET FN Whole Sale Availability"
{
    // BEDAV   LT  20.04.15 Field "Item Description" von 30 auf 50 Zeichen
    // BEDAV   USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna ROP 12.06.18 - #1141, Field 230..234 --> 330..334, Field 220..239

    Caption = 'Whole Sale Availability';
    DataCaptionFields = "Item No.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(4; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Size,Order,Inventory,Available,To ship,Remaining,Price,PurchOrder,To pick,Picked,Not To Pack,Free';
            OptionMembers = Size,"Order",Inventory,Available,"To ship",Remaining,Price,PurchOrder,"To pick",Picked,"Not To Pack",Free;
        }
        field(5; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(6; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(7; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
        }
        field(8; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(9; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(10; Text; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(12; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(13; "Item No. 2 FlowField"; Code[20])
        {

            CalcFormula = Lookup(Item."No. 2" WHERE("No." = FIELD("Item No.")));
            Caption = 'Item No. 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(29; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            TableRelation = Item;
        }
        field(30; Negative; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Negative';
        }
        field(31; "Date horizontal"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Date horizontal';
        }
        field(32; "Aggregation Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Aggregation Level';
        }
        field(53; "Assigned Sales Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            Editable = false;
        }
        field(90; Total; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total';
            Editable = false;
        }
        field(91; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(92; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            Editable = false;
        }
        field(93; "Realized Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price';
        }
        field(94; "Attached to:"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to:';
        }
        field(95; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            TableRelation = User."User Name";
        }
        field(100; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Available List,Sale Order,Master Record';
            OptionMembers = "Available List","Sale Order","Master Record";
        }
        field(101; "Source Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document Type';
        }
        field(102; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(200; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(201; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(202; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(203; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(204; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(205; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(206; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(207; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(208; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(209; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(210; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(211; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(212; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(213; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(214; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(215; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(216; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(217; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(218; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(219; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';

            trigger OnValidate()
            begin
                "Total Quantity" := CalculateSummary(Rec);
            end;
        }
        field(220; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';
        }
        field(221; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';
        }
        field(222; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';
        }
        field(223; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';
        }
        field(224; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';
        }
        field(225; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';
        }
        field(226; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';
        }
        field(227; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';
        }
        field(228; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';
        }
        field(229; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';
        }
        field(230; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';
        }
        field(231; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';
        }
        field(232; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';
        }
        field(233; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';
        }
        field(234; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';
        }
        field(235; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';
        }
        field(236; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';
        }
        field(237; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';
        }
        field(238; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';
        }
        field(239; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';
        }
        field(330; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Da Data';
        }
        field(331; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'A Data';
        }
        field(332; "No Values"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Values';
        }
        field(333; "Destination Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            InitValue = Customer;
            OptionCaption = ',Customer,Vendor,Location';
            OptionMembers = " ",Customer,Vendor,Location;
        }
        field(334; "Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            TableRelation = if ("Destination Type" = CONST(Customer)) Customer."No."
            else
            if ("Destination Type" = CONST(Vendor)) Vendor."No."
            else
            if ("Destination Type" = CONST(Location)) Location.Code;
        }
        field(1001; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
        }
        field(1002; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
        }
        field(1003; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
        }
        field(1004; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(1005; "Customer No. Filter"; Code[20])
        {

            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
        }
        field(1006; "Item No. 2 Filter"; Code[20])
        {

            Caption = ' Item No. 2 Filter';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "User ID", "Source Type", "Item No.", "Size Run", Colour, "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;


    procedure CalculateSummary(var Matrix_PT: Record "BET FN Whole Sale Availability"): Decimal
    var
        Summary_L: Decimal;
        s_L: Decimal;
        AbsSummary_L: Decimal;
    begin
        if Matrix_PT."Line Type" in [Matrix_PT."Line Type"::Size, Matrix_PT."Line Type"::Price] then
            exit
        else begin
            Summary_L := 0;
            AbsSummary_L := 0;
            if Evaluate(s_L, Matrix_PT."Field 1") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 2") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 3") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 4") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 5") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 6") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 7") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 8") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 9") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 10") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 11") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 12") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 13") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 14") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 15") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 16") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 17") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 18") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 19") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if Evaluate(s_L, Matrix_PT."Field 20") then begin
                Summary_L := Summary_L + s_L;
                AbsSummary_L := AbsSummary_L + Abs(s_L);
            end;
            if AbsSummary_L = 0 then
                Matrix_PT."No Values" := true
            else
                Matrix_PT."No Values" := false;
        end;
        exit(Summary_L);
    end;
}

