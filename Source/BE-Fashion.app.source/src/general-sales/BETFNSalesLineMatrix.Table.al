/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
table 5079331 "BET FN Sales Line Matrix"
{
    // BEDAV   USC 15.10.15     Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna ROP 12.06.2018 - #1141 Anp. Fkt. AddUp, GetSizes, CreateColourLinesFromLot, DisbandMatrixlineSale,PickPrice,PickQuantity,CheckLotIncludesVariant
    //                          Field 421..440

    Caption = 'Sales Line Matrix';
    DataCaptionFields = "Document Type", "Document No.";
    DrillDownPageID = "BET FN Sales Line Matrix";
    LookupPageID = "BET FN Sales Line Matrix";

    fields
    {
        field(1; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            Editable = false;
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
        }
        field(4; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Qty.,Size,Size Run,Unit Cost,Gross S. Price,Label Price,Print Size,Total,Amount,Separator';
            OptionMembers = "Qty.",Size,"Size Run","Unit Cost","Gross S. Price","Label Price","Print Size",Total,Amount,Separator;
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = IF ("Line Type" = CONST("Qty.")) "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(7; Number; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Number';
            Editable = false;
        }
        field(9; Transmitted; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transmitted';
            Editable = false;
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
            Editable = false;
        }
        field(11; "Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Unit Cost';
            Editable = false;

            trigger OnValidate()
            begin
                AddUp(Rec);
            end;
        }
        field(12; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount (LCY)';
            Editable = false;
        }
        field(13; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
            Editable = false;
        }
        field(15; Calculation; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation';
            Editable = false;
        }
        field(18; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            Editable = false;
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(19; "Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            InitValue = 1;
            MinValue = 1;
        }
        field(25; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            Editable = false;
            TableRelation = "Item Category";
        }
        field(27; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(40; Total; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total';
            Editable = false;
        }
        field(42; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
        }
        field(53; "Assigned Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            Editable = false;
        }
        field(92; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Total";
        }
        field(100; "Document Class"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Class';
            Editable = false;
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(101; "Size Line Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Line Line No.';
            Editable = false;
        }
        field(103; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
            Editable = false;
        }
        field(106; "Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Discount %';
            Editable = false;
        }
        field(108; Prefacing; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prefacing';
            Editable = false;
        }
        field(109; "Unit Price New"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price New';
        }
        field(401; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 401);
            end;
        }
        field(402; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 402);
            end;
        }
        field(403; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 403);
            end;
        }
        field(404; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 404);
            end;
        }
        field(405; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 405);
            end;
        }
        field(406; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 406);
            end;
        }
        field(407; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 407);
            end;
        }
        field(408; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 408);
            end;
        }
        field(409; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 409);
            end;
        }
        field(410; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 410);
            end;
        }
        field(411; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 411);
            end;
        }
        field(412; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 412);
            end;
        }
        field(413; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 413);
            end;
        }
        field(414; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 414);
            end;
        }
        field(415; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 415);
            end;
        }
        field(416; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 416);
            end;
        }
        field(417; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 417);
            end;
        }
        field(418; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 418);
            end;
        }
        field(419; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 419);
            end;
        }
        field(420; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 420);
            end;
        }
        field(421; "Field 21"; Code[10])
        {

            Caption = 'Size 21';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 21"));
            end;
        }
        field(422; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 22"));
            end;
        }
        field(423; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 23"));
            end;
        }
        field(424; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 24"));
            end;
        }
        field(425; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 25"));
            end;
        }
        field(426; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 26"));
            end;
        }
        field(427; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 27"));
            end;
        }
        field(428; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 28"));
            end;
        }
        field(429; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 29"));
            end;
        }
        field(430; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 30"));
            end;
        }
        field(431; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 31"));
            end;
        }
        field(432; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 32"));
            end;
        }
        field(433; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 33"));
            end;
        }
        field(434; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 34"));
            end;
        }
        field(435; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 35"));
            end;
        }
        field(436; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 36"));
            end;
        }
        field(437; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 37"));
            end;
        }
        field(438; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 38"));
            end;
        }
        field(439; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 39"));
            end;
        }
        field(440; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 40"));
            end;
        }
    }

    keys
    {
        key(Key1; "Document Class", "Document Type", "Document No.", "Item Category Code", "Item No.", "Assigned Order Line No.", "Entry No.")
        {
            Clustered = true;
            SumIndexFields = Number, Total, Amount;
        }
        key(Key2; "Document Class", "Document Type", "Document No.", "Item No.", "Line Type", Colour)
        {
            SumIndexFields = Number, Total, Amount;
        }
        key(Key3; "Entry No.")
        {
        }
        key(Key4; "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        AddColourLine(xRec."Size Line Line No.", xRec);
    end;

    var
        TempOldSalesLine_GT: Record "Sales Line" temporary;
        MatrixLineRef_GTR: RecordRef;
        MatrixLineRefSize_GTR: RecordRef;
        MatrixLineFieldRef_G: FieldRef;
        MatrixLineFieldRefSize_G: FieldRef;
        Prefacing_G: Boolean;
        CurrentColour_G: Code[35];

    [Scope('OnPrem')]
    procedure AddColourLine(SizeLineNo_P: Integer; xLine_PT: Record "BET FN Sales Line Matrix")
    var
        MatrixLineSize_LT: Record "BET FN Sales Line Matrix";
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        LineNo_L: Integer;
    begin
        MatrixLineSize_LT.SetRange("Document Class", "Document Class");
        MatrixLineSize_LT.SetRange("Document Type", "Document Type");
        MatrixLineSize_LT.SetRange("Document No.", "Document No.");
        MatrixLineSize_LT.SetRange("Line Type", MatrixLineSize_LT."Line Type"::Size);
        MatrixLineSize_LT.SetRange("Entry No.", SizeLineNo_P);
        MatrixLineSize_LT.Find('-');

        if xLine_PT."Line Type" <> xLine_PT."Line Type"::"Qty." then begin
            MatrixLine_LT.Reset();
            MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Sale);
            MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
            MatrixLine_LT.SetRange("Document No.", MatrixLineSize_LT."Document No.");
            MatrixLine_LT.SetRange("Item No.", MatrixLineSize_LT."Item No.");
            MatrixLine_LT.SetRange("Size Run", MatrixLineSize_LT."Size Run");
            MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
            if MatrixLine_LT.Find('+') then
                LineNo_L := MatrixLine_LT."Entry No." + 100
            else
                LineNo_L := MatrixLineSize_LT."Entry No." + 100;
        end else
            LineNo_L := "Entry No.";

        "Document Class" := "Document Class"::Sale;
        "Document Type" := "Document Type"::Order;
        "Document No." := MatrixLineSize_LT."Document No.";
        "Entry No." := LineNo_L;
        "Item Category Code" := MatrixLineSize_LT."Item Category Code";
        "Item No." := MatrixLineSize_LT."Item No.";
        "Assigned Order Line No." := MatrixLineSize_LT."Assigned Order Line No.";
        "Line Type" := MatrixLine_LT."Line Type"::"Qty.";
        "Size Run" := MatrixLineSize_LT."Size Run";
        "Size Line Line No." := MatrixLineSize_LT."Size Line Line No.";
        "Vendor Item No." := MatrixLineSize_LT."Vendor Item No.";
    end;

    [Scope('OnPrem')]
    procedure UpdateLotQuantity(MatrixLine_PT: Record "BET FN Sales Line Matrix")
    var
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
    begin
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Item Category Code", MatrixLine_PT."Item Category Code");
        MatrixLine_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
        MatrixLine_LT.SetRange("Lot Code", MatrixLine_PT."Lot Code");
        MatrixLine_LT.SetRange("Assigned Order Line No.", MatrixLine_PT."Assigned Order Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        MatrixLine_LT.SetFilter(MatrixLine_LT."Entry No.", '<>%1', MatrixLine_PT."Entry No.");
        if MatrixLine_LT.Find('-') then
            repeat
                MatrixLine_LT."Lot Quantity" := MatrixLine_PT."Lot Quantity";
                MatrixLine_LT.Modify();
            until MatrixLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure AddUp(MatrixLine_PT: Record "BET FN Sales Line Matrix")
    var
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SumMatrixLine_LT: Record "BET FN Sales Line Matrix";
        VKMatrixLine_LT: Record "BET FN Sales Line Matrix";
        VKMatrixLineRef_LTR: RecordRef;
        VKMatrixLineFieldRef_L: FieldRef;
        SumMatrixLineRef_LTR: RecordRef;
        SumMatrixLineFieldRef_L: FieldRef;
        FieldNo_L: Integer;
        Quantity_L: Decimal;
        Total_L: Decimal;
        Amount_L: Decimal;
        FieldSum_L: Decimal;
        xSizeLine_L: Integer;
        LineTotal_L: Decimal;
        LineAmount_L: Decimal;
        UnitPrice_L: Decimal;
    begin
        // Column Sum
        SumMatrixLine_LT.Reset();
        SumMatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        SumMatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        SumMatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        SumMatrixLine_LT.SetRange("Line Type", SumMatrixLine_LT."Line Type"::Total);
        if SumMatrixLine_LT.Find('-') then
            repeat
                SumMatrixLineRef_LTR.GetTable(SumMatrixLine_LT);
                //FN ROP 12.06.18...
                for FieldNo_L := SumMatrixLine_LT.FieldNo("Field 1") to SumMatrixLine_LT.FieldNo("Field 40") do begin
                    //statt:FOR FieldNo_L := 401 TO 420 do begin
                    // ...FN ROP 12.06.18
                    SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(FieldNo_L);
                    SumMatrixLineFieldRef_L.Value('');
                end;
                SumMatrixLineRef_LTR.Modify();
            until SumMatrixLine_LT.Next() = 0;

        // Price Line
        VKMatrixLine_LT.Reset();
        VKMatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        VKMatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        VKMatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        VKMatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross S. Price");

        // Calc Sums
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        if MatrixLine_LT.Find('-') then
            repeat
                SumMatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                SumMatrixLine_LT.Find('-');
                SumMatrixLineRef_LTR.GetTable(SumMatrixLine_LT);

                VKMatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                VKMatrixLine_LT.Find('-');
                VKMatrixLineRef_LTR.GetTable(VKMatrixLine_LT);

                MatrixLineRef_GTR.GetTable(MatrixLine_LT);
                if xSizeLine_L <> MatrixLine_LT."Size Line Line No." then begin
                    Clear(Total_L);
                    Clear(Amount_L);
                end;
                Clear(LineTotal_L);
                Clear(LineAmount_L);

                xSizeLine_L := MatrixLine_LT."Size Line Line No.";
                //FN ROP 12.06.18...
                for FieldNo_L := SumMatrixLine_LT.FieldNo("Field 1") to SumMatrixLine_LT.FieldNo("Field 40") do begin
                    //statt:FOR FieldNo_L := 401 TO 420 do begin
                    // ...FN ROP 12.06.18
                    SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(FieldNo_L);
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    if not Evaluate(Quantity_L, Format(MatrixLineFieldRef_G.Value())) then
                        Quantity_L := 0;

                    if not Evaluate(FieldSum_L, Format(SumMatrixLineFieldRef_L.Value())) then
                        FieldSum_L := 0;

                    if (FieldSum_L + Quantity_L) <> 0 then
                        SumMatrixLineFieldRef_L.Value(Format(FieldSum_L + Quantity_L))
                    else
                        SumMatrixLineFieldRef_L.Value('');

                    VKMatrixLineFieldRef_L := VKMatrixLineRef_LTR.Field(FieldNo_L);
                    if not Evaluate(UnitPrice_L, Format(VKMatrixLineFieldRef_L.Value())) then
                        UnitPrice_L := 0;

                    Total_L := Total_L + Quantity_L * MatrixLine_LT."Lot Quantity";
                    Amount_L := Amount_L + (Quantity_L * UnitPrice_L * MatrixLine_LT."Lot Quantity");
                    LineTotal_L := LineTotal_L + Quantity_L * MatrixLine_LT."Lot Quantity";
                    LineAmount_L := LineAmount_L + (Quantity_L * UnitPrice_L * MatrixLine_LT."Lot Quantity");
                end;

                SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(SumMatrixLine_LT.FieldNo(Total));
                SumMatrixLineFieldRef_L.Value(Total_L);
                SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(SumMatrixLine_LT.FieldNo(Amount));
                SumMatrixLineFieldRef_L.Value(Amount_L);
                SumMatrixLineRef_LTR.Modify();

                MatrixLine_LT.Total := LineTotal_L;
                MatrixLine_LT.Amount := LineAmount_L;
                MatrixLine_LT.Modify();
            until MatrixLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateLines(SalesLine_PT: Record "Sales Line"; Prefacing_P: Boolean)
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        SizeLineNo_L: Integer;
        NoSizeRunFoundErr: Label 'No Size Run for Item %1 found.', Comment = '%1';
    begin
        SalesLine_PT.TestField(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.TestField("No.");
        Clear(SizeLineNo_L);

        Prefacing_G := Prefacing_P;
        CurrentColour_G := SalesLine_PT."BET FN Colour";

        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Sale);
        MatrixLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        MatrixLine_LT.DeleteAll();

        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if not Prefacing_P then
            SalesLine_LT.SetFilter("No.", '<>%1', '')
        else
            SalesLine_LT.SetFilter("No.", SalesLine_PT."No.");
        SalesLine_LT.SetRange("BET FN Lot Code", SalesLine_PT."BET FN Lot Code");
        if SalesLine_LT.Find('-') then
            repeat
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                SizeRunsAssigned_LT.SetRange("Item No.", SalesLine_LT."No.");

                if SalesLine_LT."BET FN Size Run" <> '' then
                    SizeRunsAssigned_LT.SetRange("Size Run", SalesLine_LT."BET FN Size Run");

                if SizeRunsAssigned_LT.Find('-') then
                    repeat
                        // Size Line
                        MatrixLine_LT.Reset();
                        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Sale);
                        MatrixLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                        MatrixLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                        MatrixLine_LT.SetRange("Item No.", SalesLine_LT."No.");
                        MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::Size);
                        if SalesLine_LT."BET FN Lot Code" <> '' then
                            MatrixLine_LT.SetRange("Lot Code", SalesLine_LT."BET FN Lot Code");
                        if not MatrixLine_LT.Find('-') then begin
                            SizeLineNo_L := SizeLineNo_L + 10000;
                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                            MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";
                            MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L;
                            MatrixLine_LT."Item Category Code" := SalesLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := SalesLine_LT."No.";
                            MatrixLine_LT."Assigned Order Line No." := SalesLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Size;
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT."Lot Code" := SalesLine_LT."BET FN Lot Code";
                            MatrixLine_LT.Prefacing := Prefacing_P;
                            MatrixLine_LT.Insert();
                            GetSizes(MatrixLine_LT, SizeRunsAssigned_LT);
                            if SalesLine_LT."BET FN Lot Code" = '' then
                                CreateColourLines(SalesLine_LT, SizeRunsAssigned_LT, SizeLineNo_L)
                            else
                                CreateColourLinesFromLot(SalesLine_LT, SizeRunsAssigned_LT, SizeLineNo_L);

                            // PriceLine
                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                            MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";
                            MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9995;
                            MatrixLine_LT."Item Category Code" := SalesLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := SalesLine_LT."No.";
                            MatrixLine_LT."Assigned Order Line No." := SalesLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Unit Cost";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                            MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";
                            MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9996;
                            MatrixLine_LT."Item Category Code" := SalesLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := SalesLine_LT."No.";
                            MatrixLine_LT."Assigned Order Line No." := SalesLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Gross S. Price";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                            MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";

                            MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9998;
                            MatrixLine_LT."Item Category Code" := SalesLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := SalesLine_LT."No.";
                            MatrixLine_LT."Assigned Order Line No." := SalesLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Total;
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            PickPrice(MatrixLine_LT, SalesLine_PT);
                            MatrixLine_LT.AddUp(MatrixLine_LT);

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                            MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";
                            MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9999;
                            MatrixLine_LT."Assigned Order Line No." := SalesLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Separator;
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();
                        end;
                    until SizeRunsAssigned_LT.Next() = 0
                else
                    Error(NoSizeRunFoundErr, SalesLine_LT."No.");
            until SalesLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetSizes(var MatrixLine_PT: Record "BET FN Sales Line Matrix"; SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        FieldNo_L: Integer;
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
        if SizesAssigned_LT.Find('-') then begin
            //FN ROP 12.06.18...
            FieldNo_L := MatrixLine_PT.FieldNo("Field 1");
            //statt:FieldNo_L := 401;
            // ...FN ROP 12.06.18

            MatrixLineRef_GTR.GetTable(MatrixLine_PT);
            repeat
                MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                MatrixLineFieldRef_G.Value(SizesAssigned_LT.Size);
                FieldNo_L := FieldNo_L + 1;
            until SizesAssigned_LT.Next() = 0;
        end;
        MatrixLineRef_GTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreateColourLinesFromLot(var SalesLine_PT: Record "Sales Line"; var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; LineNo_P: Integer)
    var
        LotLines_LT: Record "BET FN Lot Line";
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeLineNo_L: Integer;
    begin
        SizeLineNo_L := LineNo_P;

        // Mengen/Farben Line
        LotLines_LT.Reset();
        LotLines_LT.SetRange("Item No.", SalesLine_PT."No.");
        LotLines_LT.SetRange("Lot Code", SalesLine_PT."BET FN Lot Code");
        LotLines_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
        LotLines_LT.SetRange("Line Type", LotLines_LT."Line Type"::Colour);
        if LotLines_LT.Find('-') then
            repeat
                ColoursAssigned_LT.Get(LotLines_LT."Item No.", LotLines_LT.Colour);

                MatrixLine_LT.Reset();
                MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Sale);
                MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
                MatrixLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                MatrixLine_LT.SetRange("Item No.", SalesLine_PT."No.");
                MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
                MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
                MatrixLine_LT.SetRange(Colour, LotLines_LT.Colour);
                if not MatrixLine_LT.Find('-') then begin
                    LineNo_P := LineNo_P + 100;
                    MatrixLine_LT.Init();
                    MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                    MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";
                    MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                    MatrixLine_LT."Entry No." := LineNo_P;
                    MatrixLine_LT."Item Category Code" := SalesLine_PT."Item Category Code";
                    MatrixLine_LT."Item No." := SalesLine_PT."No.";
                    MatrixLine_LT."Lot Code" := SalesLine_PT."BET FN Lot Code";
                    MatrixLine_LT."Lot Quantity" := SalesLine_PT."BET FN Lot Quantity";
                    MatrixLine_LT."Assigned Order Line No." := SalesLine_PT."Line No.";
                    MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Qty.";
                    MatrixLine_LT.Colour := ColoursAssigned_LT."Colour Code";
                    MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                    MatrixLine_LT."Size Line Line No." := SizeLineNo_L;

                    MatrixLine_LT."Field 1" := LotLines_LT."Field 1";
                    MatrixLine_LT."Field 2" := LotLines_LT."Field 2";
                    MatrixLine_LT."Field 3" := LotLines_LT."Field 3";
                    MatrixLine_LT."Field 4" := LotLines_LT."Field 4";
                    MatrixLine_LT."Field 5" := LotLines_LT."Field 5";
                    MatrixLine_LT."Field 6" := LotLines_LT."Field 6";
                    MatrixLine_LT."Field 7" := LotLines_LT."Field 7";
                    MatrixLine_LT."Field 8" := LotLines_LT."Field 8";
                    MatrixLine_LT."Field 9" := LotLines_LT."Field 9";
                    MatrixLine_LT."Field 10" := LotLines_LT."Field 10";
                    MatrixLine_LT."Field 11" := LotLines_LT."Field 11";//FN ROP 12.06.18...LotLines_LT."Field 14";
                    MatrixLine_LT."Field 12" := LotLines_LT."Field 12";//FN ROP 12.06.18...LotLines_LT."Field 15";
                    MatrixLine_LT."Field 13" := LotLines_LT."Field 13";//FN ROP 12.06.18...LotLines_LT."Field 16";
                    MatrixLine_LT."Field 14" := LotLines_LT."Field 14";//FN ROP 12.06.18...LotLines_LT."Field 17";
                    MatrixLine_LT."Field 15" := LotLines_LT."Field 15";//FN ROP 12.06.18...LotLines_LT."Field 18";
                    MatrixLine_LT."Field 16" := LotLines_LT."Field 16";//FN ROP 12.06.18...LotLines_LT."Field 19";
                    MatrixLine_LT."Field 17" := LotLines_LT."Field 17";//FN ROP 12.06.18...LotLines_LT."Field 20";
                    MatrixLine_LT."Field 18" := LotLines_LT."Field 18";
                    MatrixLine_LT."Field 19" := LotLines_LT."Field 19";
                    MatrixLine_LT."Field 20" := LotLines_LT."Field 20";

                    //FN ROP 12.06.18...
                    MatrixLine_LT."Field 21" := LotLines_LT."Field 21";
                    MatrixLine_LT."Field 22" := LotLines_LT."Field 22";
                    MatrixLine_LT."Field 23" := LotLines_LT."Field 23";
                    MatrixLine_LT."Field 24" := LotLines_LT."Field 24";
                    MatrixLine_LT."Field 25" := LotLines_LT."Field 25";
                    MatrixLine_LT."Field 26" := LotLines_LT."Field 26";
                    MatrixLine_LT."Field 27" := LotLines_LT."Field 27";
                    MatrixLine_LT."Field 28" := LotLines_LT."Field 28";
                    MatrixLine_LT."Field 29" := LotLines_LT."Field 29";
                    MatrixLine_LT."Field 30" := LotLines_LT."Field 30";
                    MatrixLine_LT."Field 31" := LotLines_LT."Field 31";
                    MatrixLine_LT."Field 32" := LotLines_LT."Field 32";
                    MatrixLine_LT."Field 33" := LotLines_LT."Field 33";
                    MatrixLine_LT."Field 34" := LotLines_LT."Field 34";
                    MatrixLine_LT."Field 35" := LotLines_LT."Field 35";
                    MatrixLine_LT."Field 36" := LotLines_LT."Field 36";
                    MatrixLine_LT."Field 37" := LotLines_LT."Field 37";
                    MatrixLine_LT."Field 38" := LotLines_LT."Field 38";
                    MatrixLine_LT."Field 39" := LotLines_LT."Field 39";
                    MatrixLine_LT."Field 40" := LotLines_LT."Field 40";
                    // ...FN ROP 12.06.18

                    MatrixLine_LT.Insert();
                    PickQuantity(MatrixLine_LT, SalesLine_PT);
                end;
            until LotLines_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateColourLines(var SalesLine_PT: Record "Sales Line"; var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; LineNo_P: Integer)
    var
        SalesLineColour_LT: Record "Sales Line";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        ShowLine_L: Boolean;
        SizeLineNo_L: Integer;
    begin
        SizeLineNo_L := LineNo_P;

        // Mengen/Farben Line
        ColoursAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");

        if CurrentColour_G <> '' then
            ColoursAssigned_LT.SetRange("Colour Code", CurrentColour_G);

        if ColoursAssigned_LT.Find('-') then
            repeat
                // kontrolliere, ob Farbe in Einkaufszeile vorkommt, sonst keine Anzeige
                ShowLine_L := true;
                if not Prefacing_G then begin
                    SalesLineColour_LT.Reset();
                    SalesLineColour_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                    SalesLineColour_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                    SalesLineColour_LT.SetRange(Type, SalesLine_PT.Type::Item);
                    SalesLineColour_LT.SetRange("No.", SalesLine_PT."No.");
                    SalesLineColour_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                    if SalesLineColour_LT.IsEmpty() then
                        ShowLine_L := false;
                end;
                if ShowLine_L then begin
                    MatrixLine_LT.Reset();
                    MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                    MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
                    MatrixLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                    MatrixLine_LT.SetRange("Item No.", SalesLine_PT."No.");
                    MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
                    MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
                    MatrixLine_LT.SetRange(Colour, ColoursAssigned_LT."Colour Code");
                    if not MatrixLine_LT.Find('-') then begin
                        LineNo_P := LineNo_P + 100;
                        MatrixLine_LT.Init();
                        MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Sale;
                        MatrixLine_LT."Document Type" := SalesLine_PT."Document Type";
                        MatrixLine_LT."Document No." := SalesLine_PT."Document No.";
                        MatrixLine_LT."Entry No." := LineNo_P;
                        MatrixLine_LT."Lot Code" := SalesLine_PT."BET FN Lot Code";
                        MatrixLine_LT."Lot Quantity" := 1;

                        MatrixLine_LT."Item Category Code" := SalesLine_PT."Item Category Code";
                        MatrixLine_LT."Item No." := SalesLine_PT."No.";
                        MatrixLine_LT."Assigned Order Line No." := SalesLine_PT."Line No.";
                        MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Qty.";
                        MatrixLine_LT.Colour := ColoursAssigned_LT."Colour Code";
                        MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                        MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                        MatrixLine_LT.Insert();
                        PickQuantity(MatrixLine_LT, SalesLine_PT);
                    end;
                end;
            until ColoursAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure DisbandMatrixlineSale(MatrixLine_PT: Record "BET FN Sales Line Matrix")
    var
        MatrixLineSize_LT: Record "BET FN Sales Line Matrix";
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLine_LT: Record "Sales Line";
        OrderLine_LT: Record "Sales Line";
        MatrixLineRefEKPrice_LTR: RecordRef;
        MatrixLineRefVKPrice_LTR: RecordRef;
        MatrixLineFieldEKRefPrice_L: FieldRef;
        MatrixLineFieldVKRefPrice_L: FieldRef;
        Tmp1_L: FieldRef;
        FieldNo_L: Integer;
        Quantity_L: Decimal;
        DirectCost_L: Decimal;
        VKPrice_L: Decimal;
        VKPreisNew_L: Decimal;
    begin
        MatrixLine_PT.TestField("Document Class", MatrixLine_PT."Document Class"::Sale);
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        if MatrixLine_LT.Find('-') then begin
            repeat
                // Die ursprünglichen Auftragszeilen müssen zwischengespeichert werden
                if OrderLine_LT.Get(MatrixLine_LT."Document Type", MatrixLine_LT."Document No.", MatrixLine_LT."Assigned Order Line No.")
                then
                    if not TempOldSalesLine_GT.Get(
                    MatrixLine_LT."Document Type", MatrixLine_LT."Document No.", MatrixLine_LT."Assigned Order Line No.") then begin
                        TempOldSalesLine_GT.Init();
                        TempOldSalesLine_GT := OrderLine_LT;
                        TempOldSalesLine_GT.Insert();
                    end;
            until MatrixLine_LT.Next() = 0;
            MatrixLine_LT.Find('-');
            repeat
                MatrixLineSize_LT.SetRange("Document Class", MatrixLine_LT."Document Class");
                MatrixLineSize_LT.SetRange("Document Type", MatrixLine_LT."Document Type");
                MatrixLineSize_LT.SetRange("Document No.", MatrixLine_LT."Document No.");
                MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_LT."Size Line Line No.");
                MatrixLineSize_LT.Find('-');
                MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

                // Unit Cost Line
                MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
                MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
                MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
                MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");
                MatrixLine_PT.Find('-');
                MatrixLineRefEKPrice_LTR.GetTable(MatrixLine_PT);

                // Unit Price Line
                MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
                MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
                MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
                MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross S. Price");
                MatrixLine_PT.Find('-');
                MatrixLineRefVKPrice_LTR.GetTable(MatrixLine_PT);

                MatrixLineRef_GTR.GetTable(MatrixLine_LT);

                //FN ROP 12.06.18...
                for FieldNo_L := MatrixLine_LT.FieldNo("Field 1") to MatrixLine_LT.FieldNo("Field 40") do begin
                    //statt:FOR FieldNo_L := 401 TO 420 do begin
                    // ...FN ROP 12.06.18
                    MatrixLineFieldRefSize_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    Clear(Quantity_L);
                    if ((Format(MatrixLineFieldRefSize_G.Value()) <> '') and
                       (Evaluate(Quantity_L, Format(MatrixLineFieldRefSize_G.Value()))) and
                       (Quantity_L > 0)) or not MatrixLineSize_LT.Prefacing
                    then begin  // modify Orderline
                        MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
                        MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                        MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);

                        Tmp1_L := MatrixLineRefVKPrice_LTR.Field(109);
                        VKPreisNew_L := Tmp1_L.Value();

                        if not Evaluate(DirectCost_L, Format(MatrixLineFieldEKRefPrice_L.Value())) then
                            Clear(DirectCost_L);
                        if not Evaluate(VKPrice_L, Format(MatrixLineFieldVKRefPrice_L.Value())) then
                            Clear(VKPrice_L);

                        WriteSalesLine(MatrixLine_LT, MatrixLineSize_LT, Quantity_L, Format(MatrixLineFieldRefSize_G.Value()),
                          DirectCost_L, VKPrice_L);
                    end;
                end;
                // delete Assigned OrderLine
                if SalesLine_LT.Get(MatrixLineSize_LT."Document Type", MatrixLineSize_LT."Document No.",
                                    MatrixLineSize_LT."Assigned Order Line No.") and
                  ((SalesLine_LT."BET FN Colour" = '') or (SalesLine_LT."BET FN Size Run" = '') or (SalesLine_LT."BET FN Size" = ''))
                then
                    SalesLine_LT.Delete();
            until MatrixLine_LT.Next() = 0;
        end;

        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure FormatCell(MatrixLine_PT: Record "BET FN Sales Line Matrix"; FieldNo_P: Integer): Text[30]
    var
        MatrixLineRef_LTR: RecordRef;
        MatrixLineFieldRef_L: FieldRef;
        Number_L: Decimal;
    begin
        MatrixLineRef_LTR.GetTable(MatrixLine_PT);
        MatrixLineFieldRef_L := MatrixLineRef_LTR.Field(FieldNo_P);

        if not Evaluate(Number_L, Format(MatrixLineFieldRef_L.Value())) then
            exit(Format(MatrixLineFieldRef_L.Value()))
        else
            if MatrixLine_PT."Line Type" <> MatrixLine_PT."Line Type"::"Qty." then
                exit(Format(Number_L, 10, '<precision,2:2><Sign><Integer><Decimals>'))
            else
                exit(Format(Number_L));
    end;

    [Scope('OnPrem')]
    procedure PickPrice(var MatrixLine_PT: Record "BET FN Sales Line Matrix"; SalesLine_PT: Record "Sales Line")
    var
        MatrixLineSize_LT: Record "BET FN Sales Line Matrix";
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLine_LT: Record "Sales Line";
        TempSalesLine2_LT: Record "Sales Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        MatrixLineRefEKPrice_LTR: RecordRef;
        MatrixLineRefVKPrice_LTR: RecordRef;
        MatrixLineFieldEKRefPrice_L: FieldRef;
        MatrixLineFieldVKRefPrice_L: FieldRef;
        Tmp1_L: FieldRef;
        FieldNo_L: Integer;
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", MatrixLine_PT."Item No.");
        SalesLine_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");

        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

        // EK-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");
        MatrixLine_LT.Find('-');
        MatrixLineRefEKPrice_LTR.GetTable(MatrixLine_LT);

        // VK-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross S. Price");
        MatrixLine_LT.Find('-');
        MatrixLineRefVKPrice_LTR.GetTable(MatrixLine_LT);

        MatrixLineRef_GTR.GetTable(MatrixLine_PT);
        //FN ROP 12.06.18...
        for FieldNo_L := MatrixLine_LT.FieldNo("Field 1") to MatrixLine_LT.FieldNo("Field 40") do begin
            //statt:FOR FieldNo_L := 401 TO 420 do begin
            // ...FN ROP 12.06.18
            MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
            if Format(MatrixLineFieldRefSize_G.Value()) <> '' then begin
                SalesLine_LT.SetRange("BET FN Size", Format(MatrixLineFieldRefSize_G.Value()));
                if SalesLine_LT.Find('-') then begin
                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L.Value(Format(SalesLine_LT."Unit Cost (LCY)", 10, '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L.Value(Format(SalesLine_LT."Unit Price", 10, '<precision,2:2><Sign><Integer><Decimals>'));
                    Tmp1_L := MatrixLineRefVKPrice_LTR.Field(109);
                end else begin // Pick new Price
                               // Kontrolle, ob Variante existiert...
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Format(MatrixLineFieldRefSize_G.Value()));
                    if not ItemVariant_LT.IsEmpty() then begin
                        TempSalesLine2_LT.Reset();
                        TempSalesLine2_LT.Init();
                        TempSalesLine2_LT.SuspendStatusCheck(true);
                        TempSalesLine2_LT := SalesLine_PT;
                        TempSalesLine2_LT."Purchase Order No." := '';
                        TempSalesLine2_LT."Purch. Order Line No." := 0;
                        TempSalesLine2_LT."Line No." := 0;

                        // Set all quantities 0
                        TempSalesLine2_LT.Quantity := 0;
                        TempSalesLine2_LT."Outstanding Quantity" := 0;
                        TempSalesLine2_LT."Qty. to Invoice" := 0;
                        TempSalesLine2_LT."Quantity Invoiced" := 0;
                        TempSalesLine2_LT."Quantity (Base)" := 0;
                        TempSalesLine2_LT."Outstanding Qty. (Base)" := 0;
                        TempSalesLine2_LT."Qty. to Invoice (Base)" := 0;
                        TempSalesLine2_LT."Qty. Invoiced (Base)" := 0;
                        TempSalesLine2_LT."Reserved Quantity" := 0;
                        TempSalesLine2_LT."Reserved Qty. (Base)" := 0;
                        TempSalesLine2_LT."Whse. Outstanding Qty. (Base)" := 0;
                        TempSalesLine2_LT."Qty. to Assign" := 0;
                        TempSalesLine2_LT."Qty. Assigned" := 0;

                        TempSalesLine2_LT."Variant Code" := '';
                        //TempSalesLine2_LT.Type := TempSalesLine2_LT.Type::Item;
                        TempSalesLine2_LT.Validate("No.", MatrixLine_PT."Item No.");
                        TempSalesLine2_LT.Validate("BET FN Size Run", MatrixLine_PT."Size Run");
                        TempSalesLine2_LT.Validate("BET FN Size", Format(MatrixLineFieldRefSize_G.Value()));
                        MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                        MatrixLineFieldEKRefPrice_L.Value(Format(TempSalesLine2_LT."Unit Cost (LCY)", 10,
                                                          '<precision,2:2><Sign><Integer><Decimals>'));

                        MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                        MatrixLineFieldVKRefPrice_L.Value(Format(TempSalesLine2_LT."Unit Price", 10,
                                                          '<precision,2:2><Sign><Integer><Decimals>'));

                    end;
                end;
            end;
        end;

        MatrixLineRefEKPrice_LTR.Modify();
        MatrixLineRefVKPrice_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure PickQuantity(var MatrixLine_PT: Record "BET FN Sales Line Matrix"; SalesLine_PT: Record "Sales Line")
    var
        MatrixLineSize_LT: Record "BET FN Sales Line Matrix";
        SalesLine_LT: Record "Sales Line";
        FieldNo_L: Integer;
        TempLotQty_L: Decimal;
        TempTotalQty_L: Decimal;
        SizeCode_L: Code[10];
        CheckLotConsistency_L: Boolean;
        QuantityErr: Label 'Quantity <> Lot Quantity (Base) * Lot Quantity.';
        LineNotFoundErr: Label 'Line not found with Lot Code %1 Colour %2 Size%3.', Comment = '%1, %2, %3';
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", MatrixLine_PT."Item No.");
        SalesLine_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        SalesLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        SalesLine_LT.SetRange("BET FN Lot Code", MatrixLine_PT."Lot Code");
        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

        MatrixLineRef_GTR.GetTable(MatrixLine_PT);
        //FN ROP 12.06.18...
        for FieldNo_L := MatrixLine_PT.FieldNo(MatrixLine_PT."Field 1") to MatrixLine_PT.FieldNo(MatrixLine_PT."Field 40") do begin
            //statt:FOR FieldNo_L := MatrixLine_PT.FieldNo(MatrixLine_PT."Field 1") TO MatrixLine_PT.FieldNo(MatrixLine_PT."Field 20") do begin
            // ...FN ROP 12.06.18
            SizeCode_L := '';
            MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
            SizeCode_L := Format(MatrixLineFieldRefSize_G.Value());
            if SizeCode_L <> '' then begin
                SalesLine_LT.SetRange("BET FN Size", SizeCode_L);
                CheckLotConsistency_L := CheckLotIncludesVariant(MatrixLine_PT, SizeCode_L);
                if CheckLotConsistency_L then                                                  // wenn ein Lot definiert ist,
                    if not SalesLine_LT.Find('-') then                                           // müssen alle Größen in den Verkaufs-
                        Error(LineNotFoundErr, MatrixLine_PT."Lot Code", MatrixLine_PT.Colour, SizeCode_L); // zeilen existieren
                TempLotQty_L := SalesLine_LT."BET FN Lot Quantity";
                if TempLotQty_L = 0 then
                    TempLotQty_L := 1;
                if MatrixLineSize_LT.Prefacing then begin
                    SalesLine_LT.CalcSums(Quantity);
                    TempTotalQty_L := SalesLine_LT.Quantity;
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    if SalesLine_LT.Quantity <> 0 then
                        MatrixLineFieldRef_G.Value(Format(Round(SalesLine_LT.Quantity / TempLotQty_L, 0.00001)));
                end else begin
                    SalesLine_LT.CalcSums("Outstanding Quantity");
                    TempTotalQty_L := SalesLine_LT."Outstanding Quantity";
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    if SalesLine_LT."Outstanding Quantity" <> 0 then
                        MatrixLineFieldRef_G.Value(Format(Round(SalesLine_LT."Outstanding Quantity" / TempLotQty_L, 0.00001)));
                end;
                if CheckLotConsistency_L then
                    if TempTotalQty_L / TempLotQty_L <> SalesLine_LT."BET FN Lot Quantity Base" then
                        Error(QuantityErr);
            end;
        end;
        MatrixLineRef_GTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure TestCell(MatrixLine_PT: Record "BET FN Sales Line Matrix"; FieldNo_P: Integer)
    var
        Variant_LT: Record "Item Variant";
        MatrixLineSize_LT: Record "BET FN Sales Line Matrix";
        MatrixLineRef_LTR: RecordRef;
        MatrixLineFieldRef_L: FieldRef;
        Number_L: Decimal;
        CannotFindItemVariantErr: Label 'Can not find Item Variant %1 Size %2 %3 Colour %4.', Comment = '%1, %2, %3, %4';
        SizeMustNotBeEmptyErr: Label 'Size must not be empty.';
        InputMustBeNumericErr: Label 'The Input must be numeric.';
    begin
        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);
        MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_P);

        if Format(MatrixLineFieldRefSize_G.Value()) = '' then
            Error(SizeMustNotBeEmptyErr);

        MatrixLineRef_LTR.GetTable(MatrixLine_PT);
        MatrixLineFieldRef_L := MatrixLineRef_LTR.Field(FieldNo_P);

        if not Evaluate(Number_L, Format(MatrixLineFieldRef_L.Value())) and
          (Format(MatrixLineFieldRef_L.Value()) <> '')
        then
            Error(InputMustBeNumericErr);

        if MatrixLine_PT."Line Type" = MatrixLine_PT."Line Type"::"Qty." then begin
            Variant_LT.Reset();
            Variant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
            Variant_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
            Variant_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
            Variant_LT.SetRange("BET FN Size", Format(MatrixLineFieldRefSize_G.Value()));
            Variant_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
            if Variant_LT.IsEmpty() then
                Error(CannotFindItemVariantErr, MatrixLine_PT."Item No.", MatrixLine_PT."Size Run", Format(MatrixLineFieldRefSize_G.Value()), MatrixLine_PT.Colour);
        end;
    end;

    [Scope('OnPrem')]
    procedure WriteSalesLine(MatrixLine_PT: Record "BET FN Sales Line Matrix"; SizeLine_PT: Record "BET FN Sales Line Matrix"; Quant_P: Decimal; Size_P: Code[10]; DirectCost_P: Decimal; VKPrice_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
        NewSalesLine_LT: Record "Sales Line";
        EntryNo_L: Integer;
        QuantBase_L: Decimal;
    begin
        MatrixLine_PT.Find();

        TempOldSalesLine_GT.Get(MatrixLine_PT."Document Type", MatrixLine_PT."Document No.", MatrixLine_PT."Assigned Order Line No.");

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        if SalesLine_LT.Find('+') then
            EntryNo_L := SalesLine_LT."Line No."
        else
            Clear(EntryNo_L);

        QuantBase_L := Quant_P;
        Quant_P := Quant_P * MatrixLine_PT."Lot Quantity";

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        SalesLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", SizeLine_PT."Item No.");
        SalesLine_LT.SetRange("BET FN Size Run", SizeLine_PT."Size Run");
        SalesLine_LT.SetRange("BET FN Size", Size_P);
        SalesLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        SalesLine_LT.SetRange("BET FN Lot Code", MatrixLine_PT."Lot Code");
        if SalesLine_LT.Find('-') then begin   // Line there - change Values
            SalesLine_LT.SuspendStatusCheck(true);
            if SizeLine_PT.Prefacing then
                SalesLine_LT.Validate(Quantity, Quant_P)
            else begin
                if Quant_P > SalesLine_LT."Outstanding Quantity" then
                    SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity + (Quant_P - SalesLine_LT."Outstanding Quantity"));
                SalesLine_LT.Validate("Qty. to Ship", Quant_P);
            end;
            SalesLine_LT."BET FN Lot Code" := MatrixLine_PT."Lot Code";
            SalesLine_LT."BET FN Lot Quantity" := MatrixLine_PT."Lot Quantity";
            SalesLine_LT."BET FN Lot Quantity Base" := QuantBase_L;
            SalesLine_LT.Validate("Unit Cost (LCY)", DirectCost_P);
            SalesLine_LT.Validate("Unit Price", VKPrice_P);
            SalesLine_LT.Modify();
        end else   // new Line
            if Quant_P > 0 then begin
                EntryNo_L := EntryNo_L + 10000;
                NewSalesLine_LT.Init();
                NewSalesLine_LT."Document Type" := MatrixLine_PT."Document Type";
                NewSalesLine_LT."Document No." := MatrixLine_PT."Document No.";
                NewSalesLine_LT."Line No." := EntryNo_L;
                NewSalesLine_LT.SuspendStatusCheck(true);
                NewSalesLine_LT.Insert(true);

                NewSalesLine_LT.Validate(Type, NewSalesLine_LT.Type::Item);
                NewSalesLine_LT.Validate("No.", SizeLine_PT."Item No.");
                NewSalesLine_LT.Validate("BET FN Colour", MatrixLine_PT.Colour);
                NewSalesLine_LT.Validate("BET FN Size Run", MatrixLine_PT."Size Run");
                NewSalesLine_LT.Validate("BET FN Size", Size_P);
                NewSalesLine_LT."BET FN Lot Code" := MatrixLine_PT."Lot Code";
                NewSalesLine_LT."BET FN Lot Quantity" := MatrixLine_PT."Lot Quantity";
                NewSalesLine_LT."BET FN Lot Quantity Base" := QuantBase_L;
                NewSalesLine_LT.Validate(Quantity, Quant_P);
                NewSalesLine_LT.Validate("Unit Cost (LCY)", DirectCost_P);
                NewSalesLine_LT.Validate("Unit Price", VKPrice_P);
                NewSalesLine_LT.Modify();
            end;
    end;

    [Scope('OnPrem')]
    procedure CheckLotIncludesVariant(MatrixLine_PT: Record "BET FN Sales Line Matrix"; ToCheckSizeCode_P: Code[10]) CheckThisSize: Boolean
    var
        LotHead_LT: Record "BET FN Lot Header";
        LotSizeLine_LT: Record "BET FN Lot Line";
        LotColourLine_LT: Record "BET FN Lot Line";
        LotSizeLineRef_LTR: RecordRef;
        LotColourLineRef_LTR: RecordRef;
        LotSizeFieldRef_L: FieldRef;
        LotColourFieldRef_L: FieldRef;
        SizeCode_L: Code[10];
        SizeQty_L: Decimal;
        i_L: Integer;
    begin
        CheckThisSize := false;
        if (MatrixLine_PT."Lot Code" <> '') and (ToCheckSizeCode_P <> '') then begin
            LotHead_LT.Get(MatrixLine_PT."Item No.", MatrixLine_PT."Lot Code");
            LotSizeLine_LT.Reset();
            LotSizeLine_LT.SetRange("Item No.", LotHead_LT."Item No.");
            LotSizeLine_LT.SetRange("Lot Code", LotHead_LT."Lot Code");
            LotSizeLine_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
            LotSizeLine_LT.SetRange("Line Type", LotSizeLine_LT."Line Type"::Size);
            LotSizeLine_LT.Find('-');
            LotSizeLineRef_LTR.GetTable(LotSizeLine_LT);
            //FN ROP 12.06.18...
            for i_L := LotSizeLine_LT.FieldNo("Field 1") to LotSizeLine_LT.FieldNo("Field 40") do begin
                //statt:FOR i_L := LotSizeLine_LT.FieldNo("Field 1") TO  LotSizeLine_LT.FieldNo("Field 20") do begin
                // ...FN ROP 12.06.18
                SizeCode_L := '';
                SizeQty_L := 0;
                LotSizeFieldRef_L := LotSizeLineRef_LTR.Field(i_L);
                SizeCode_L := Format(LotSizeFieldRef_L.Value());
                if SizeCode_L = ToCheckSizeCode_P then begin
                    LotColourLine_LT.Reset();
                    LotColourLine_LT.SetRange("Item No.", LotHead_LT."Item No.");
                    LotColourLine_LT.SetRange("Lot Code", LotHead_LT."Lot Code");
                    LotColourLine_LT.SetRange("Line Type", LotColourLine_LT."Line Type"::Colour);
                    LotColourLine_LT.SetRange(Colour, MatrixLine_PT.Colour);
                    LotColourLine_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
                    if LotColourLine_LT.Find('-') then begin
                        LotColourLineRef_LTR.GetTable(LotColourLine_LT);
                        LotColourFieldRef_L := LotColourLineRef_LTR.Field(i_L);
                        if not Evaluate(SizeQty_L, Format(LotColourFieldRef_L.Value())) then
                            SizeQty_L := 0;
                        if SizeQty_L <> 0 then begin
                            CheckThisSize := true;
                            //FN ROP 12.06.18...
                            i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 40") + 1;
                            //statt:i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 20") + 1;
                            // ...FN ROP 12.06.18
                        end;
                    end;
                end;
            end;
        end;
    end;
}

