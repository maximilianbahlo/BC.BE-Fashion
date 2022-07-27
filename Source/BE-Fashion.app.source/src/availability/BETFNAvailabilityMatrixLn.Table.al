/// <summary>
/// [availability]
/// Modules: 
/// </summary>
table 5079313 "BET FN Availability Matrix Ln"
{
    // BEDAV   LT  20.04.15 Feld 8 Änderung von Lagerortfilter auf Lagerort
    // BEDAV   LT  20.04.15 Field 29
    // BEDAV   USC 22.07.15 Item Description: Text30 => Text50
    // BEDAV   USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna ROP 11.06.2018 - #1141 Field 220..239, CalculateSum

    Caption = 'Availability Matrix Line';
    DataCaptionFields = "Item No.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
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
            OptionCaption = 'Size,Order,Inventory,Available,To ship,Remaining,Price,Spacer';
            OptionMembers = Size,"Order",Inventory,Available,"To ship",Remaining,Price,Spacer;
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
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(8; Location; Code[10])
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
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(12; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(13; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(14; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
        }
        field(15; "Last Colour Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Colour Season';
            TableRelation = "BET FN Season";
        }
        field(16; "Additional Date Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Additional Date Line';
        }
        field(17; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(18; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(19; "Line Modified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Modified';
        }
        field(20; "Description 3"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
        }
        field(21; "Main Waregroup Description"; Text[30])
        {

            CalcFormula = Lookup("BET FN Main Waregroup".Description WHERE(Code = FIELD("Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(24; Negative; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Negative';
        }
        field(25; "Amount Total"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Amount Total';
            DecimalPlaces = 2 : 2;
        }
        field(26; Plan; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan';
        }
        field(27; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
        }
        field(28; "Suggested retail price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Suggested retail price';
        }
        field(29; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'BEDAV LT 20.04.15';
            TableRelation = Item;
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
        field(100; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Available List,Sales Order,Master Record';
            OptionMembers = "Available List","Sales Order","Master Record";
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
        }
        field(201; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(202; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(203; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(204; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(205; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(206; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(207; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(208; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(209; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(210; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(211; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(212; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(213; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(214; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(215; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(216; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(217; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(218; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(219; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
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
    }

    keys
    {
        key(Key1; "Source Type", "Source Document Type", "Source Document No.", "Item No.", "Size Run", Colour, "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run", "Line Type")
        {
        }
        key(Key3; "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not possible.';
    begin
        Error(RenameNotAllowedErr);
    end;


    procedure CalculateSum(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Decimal
    var
        DecimalBuffer_L: Decimal;
        DecimalBufferTotal_L: Decimal;
    begin
        AvailabilityMatrixLine_PT."No Values" := true;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 1") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 2") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 3") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 4") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 5") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 6") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 7") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 8") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 9") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 10") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 11") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 12") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 13") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 14") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 15") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 16") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 17") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 18") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 19") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 20") then
            DecimalBuffer_L := 0;

        DecimalBufferTotal_L := DecimalBufferTotal_L + DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then
            AvailabilityMatrixLine_PT."No Values" := false;

        //FN ROP 12.06.18...
        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 21") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;
        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 22") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;
        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 23") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;
        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 24") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 25") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 26") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 27") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 28") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 29") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 30") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 31") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 32") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 33") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 34") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 35") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 36") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 37") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 38") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 39") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;

        if not Evaluate(DecimalBuffer_L, AvailabilityMatrixLine_PT."Field 40") then begin
            DecimalBuffer_L := 0;
        end;

        DecimalBufferTotal_L += DecimalBuffer_L;

        if DecimalBuffer_L <> 0 then begin
            AvailabilityMatrixLine_PT."No Values" := false;
        end;
        // ...FN ROP 12.06.18

        exit(DecimalBufferTotal_L);
    end;
}

