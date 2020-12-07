/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5138693 "BET FN Admeas Prod Dvlpmt Ln"
{
    // BEDAV bg LT 06.11.14
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    // beterna FD 25.07.17  - DecimalPlaces bei Differenzfeldern 1:1 (von 2:2)

    Caption = 'Admeas. Prod. Development Line';

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if GT_Item.Get("Item No.") then
                    Description := GT_Item.Description;
            end;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'beterna FD 21.06.17 Length 30->80';
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line';
            InitValue = Admeasurement;
            OptionCaption = 'Size,Admeasurement';
            OptionMembers = Size,Admeasurement;
        }
        field(6; "Admeasurement Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeasurement Code';
        }
        field(7; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeas Prod Dvlpmt"."No.";
        }
        field(8; "Admeas. Scale No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Scale No.';
            Description = 'beterna FD 22.06.17';
            TableRelation = "BET FN Admeasurement Scale";
        }
        field(9; "Admeas. Scale Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Scale Line No.';
            Description = 'beterna FD 22.06.17';
        }
        field(100; "Default Value"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Default Value';
            DecimalPlaces = 2 : 2;
        }
        field(101; "1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1';

            trigger OnValidate()
            begin
                FormatField(101);
                CalculateDifference(Rec, FieldNo("1"), "1");
            end;
        }
        field(102; "2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2';

            trigger OnValidate()
            begin
                FormatField(102);
                CalculateDifference(Rec, FieldNo("2"), "2");
            end;
        }
        field(103; "3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '3';

            trigger OnValidate()
            begin
                FormatField(103);
                CalculateDifference(Rec, FieldNo("3"), "3");
            end;
        }
        field(104; "4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '4';

            trigger OnValidate()
            begin
                FormatField(104);
                CalculateDifference(Rec, FieldNo("4"), "4");
            end;
        }
        field(105; "5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '5';

            trigger OnValidate()
            begin
                FormatField(105);
                CalculateDifference(Rec, FieldNo("5"), "5");
            end;
        }
        field(106; "6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '6';

            trigger OnValidate()
            begin
                FormatField(106);
                CalculateDifference(Rec, FieldNo("6"), "6");
            end;
        }
        field(107; "7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '7';

            trigger OnValidate()
            begin
                FormatField(107);
                CalculateDifference(Rec, FieldNo("7"), "7");
            end;
        }
        field(108; "8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '8';

            trigger OnValidate()
            begin
                FormatField(108);
                CalculateDifference(Rec, FieldNo("8"), "8");
            end;
        }
        field(109; "9"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '9';

            trigger OnValidate()
            begin
                FormatField(109);
                CalculateDifference(Rec, FieldNo("9"), "9");
            end;
        }
        field(110; "10"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '10';

            trigger OnValidate()
            begin
                FormatField(110);
                CalculateDifference(Rec, FieldNo("10"), "10");
            end;
        }
        field(111; "11"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '11';

            trigger OnValidate()
            begin
                FormatField(111);
                CalculateDifference(Rec, FieldNo("11"), "11");
            end;
        }
        field(112; "12"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '12';

            trigger OnValidate()
            begin
                FormatField(112);
                CalculateDifference(Rec, FieldNo("12"), "12");
            end;
        }
        field(113; "13"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '13';

            trigger OnValidate()
            begin
                FormatField(113);
                CalculateDifference(Rec, FieldNo("13"), "13");
            end;
        }
        field(114; "14"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '14';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(114);
                CalculateDifference(Rec, FieldNo("14"), "14");
            end;
        }
        field(115; "15"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '15';

            trigger OnValidate()
            begin
                FormatField(115);
                CalculateDifference(Rec, FieldNo("15"), "15");
            end;
        }
        field(116; "16"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '16';

            trigger OnValidate()
            begin
                FormatField(116);
                CalculateDifference(Rec, FieldNo("16"), "16");
            end;
        }
        field(117; "17"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '17';

            trigger OnValidate()
            begin
                FormatField(117);
                CalculateDifference(Rec, FieldNo("17"), "17");
            end;
        }
        field(118; "18"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '18';

            trigger OnValidate()
            begin
                FormatField(118);
                CalculateDifference(Rec, FieldNo("18"), "18");
            end;
        }
        field(119; "19"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '19';

            trigger OnValidate()
            begin
                FormatField(119);
                CalculateDifference(Rec, FieldNo("19"), "19");
            end;
        }
        field(120; "20"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '20';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(120);
                CalculateDifference(Rec, FieldNo("20"), "20");
            end;
        }
        field(121; Tolerance; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Tolerance';
        }
        field(201; "Difference 1"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(101);
            end;
        }
        field(202; "Difference 2"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(102);
            end;
        }
        field(203; "Difference 3"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(103);
            end;
        }
        field(204; "Difference 4"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(104);
            end;
        }
        field(205; "Difference 5"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(105);
            end;
        }
        field(206; "Difference 6"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(106);
            end;
        }
        field(207; "Difference 7"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(107);
            end;
        }
        field(208; "Difference 8"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(108);
            end;
        }
        field(209; "Difference 9"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(109);
            end;
        }
        field(210; "Difference 10"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(110);
            end;
        }
        field(211; "Difference 11"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(111);
            end;
        }
        field(212; "Difference 12"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(112);
            end;
        }
        field(213; "Difference 13"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(113);
            end;
        }
        field(214; "Difference 14"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(114);
            end;
        }
        field(215; "Difference 15"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(115);
            end;
        }
        field(216; "Difference 16"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(116);
            end;
        }
        field(217; "Difference 17"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(117);
            end;
        }
        field(218; "Difference 18"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(118);
            end;
        }
        field(219; "Difference 19"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;

            trigger OnValidate()
            begin
                FormatField(119);
            end;
        }
        field(220; "Difference 20"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference';
            DecimalPlaces = 1 : 1;
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(120);
            end;
        }
        field(67500; "Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Name';
            TableRelation = "BET FN Admeasurement Template";
        }
        field(67501; "Template Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Template Line No.';
        }
        field(67502; Hinweis; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Hint';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line Type", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run", "Line Type", "Line No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        GT_Item: Record Item;

    [Scope('OnPrem')]
    procedure FormatField(FieldNo: Integer)
    var
        AdmProdDevLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        RecRef: RecordRef;
        Fieldref: FieldRef;
        Tmp: Code[10];
        tmp1: Decimal;
    begin
        Clear(RecRef);
        Clear(Tmp);
        AdmProdDevLine_LT := Rec;
        AdmProdDevLine_LT.SetRecFilter();
        RecRef.GetTable(AdmProdDevLine_LT);
        Fieldref := RecRef.Field(FieldNo);

        Tmp := Fieldref.Value();
        if not Evaluate(tmp1, Tmp) then
            exit;

        if tmp1 mod 1 = 0 then
            Fieldref.Value := Format(tmp1, 0, '<Precision,1:1><Standard Format,0>');
        RecRef.Modify();
        Get("Document No.", "Line Type", "Line No.");  // beterna FD 21.06.17
    end;

    [Scope('OnPrem')]
    procedure CalculateDifference(var AdmeasureLine_P: Record "BET FN Admeas Prod Dvlpmt Ln"; CurrFieldNo_P: Integer; Value_P: Code[20])
    var
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Value_L: Decimal;
    begin
        Clear(RecRef_L);
        RecRef_L.GetTable(AdmeasureLine_P);
        FieldRef_L := RecRef_L.Field(CurrFieldNo_P + 100);
        if Evaluate(Value_L, Value_P) then
            FieldRef_L.Value := Round(AdmeasureLine_P."Default Value" - Value_L, 0.00001)
        else
            //BEDAV LT 06.11.14...
            //FieldRef_L.VALUE := '';
            FieldRef_L.Value := 0;
        //...BEDAV bg LT 06.11.14
        RecRef_L.SetTable(AdmeasureLine_P);
    end;
}

//#pragma implicitwith restore

