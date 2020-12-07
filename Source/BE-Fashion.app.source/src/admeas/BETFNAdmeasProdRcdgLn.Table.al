/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5407730 "BET FN Admeas Prod Rcdg Ln"
{
    // beterna FD 25.07.17  - Toleranz

    Caption = 'Admeas. Prod. Recording Line';

    fields
    {
        field(1; "Admeas. Prod. Dev. Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Prod. Dev. Doc. No.';
        }
        field(2; "Recording No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Recording No.';
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(7; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line';
            InitValue = Admeasurement;
            OptionCaption = 'Size,Admeasurement';
            OptionMembers = Size,Admeasurement;
        }
        field(8; "Admeasurement Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeasurement Code';
        }
        field(9; "Admeas. Scale No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Scale No.';
            TableRelation = "BET FN Admeasurement Scale";
        }
        field(10; "Admeas. Scale Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Scale Line No.';
        }
        field(11; Tolerance; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Tolerance';
            Description = 'beterna FD 25.07.17';
        }
        field(101; "Size 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 1"));
                CalculateDifference(Rec, FieldNo("Size 1"), "Size 1");
            end;
        }
        field(102; "Size 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 2"));
                CalculateDifference(Rec, FieldNo("Size 2"), "Size 2");
            end;
        }
        field(103; "Size 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 3"));
                CalculateDifference(Rec, FieldNo("Size 3"), "Size 3");
            end;
        }
        field(104; "Size 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 4"));
                CalculateDifference(Rec, FieldNo("Size 4"), "Size 4");
            end;
        }
        field(105; "Size 5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 5"));
                CalculateDifference(Rec, FieldNo("Size 5"), "Size 5");
            end;
        }
        field(106; "Size 6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 6"));
                CalculateDifference(Rec, FieldNo("Size 6"), "Size 6");
            end;
        }
        field(107; "Size 7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 7"));
                CalculateDifference(Rec, FieldNo("Size 7"), "Size 7");
            end;
        }
        field(108; "Size 8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 8"));
                CalculateDifference(Rec, FieldNo("Size 8"), "Size 8");
            end;
        }
        field(109; "Size 9"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 9"));
                CalculateDifference(Rec, FieldNo("Size 9"), "Size 9");
            end;
        }
        field(110; "Size 10"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 10"));
                CalculateDifference(Rec, FieldNo("Size 10"), "Size 10");
            end;
        }
        field(111; "Size 11"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 11"));
                CalculateDifference(Rec, FieldNo("Size 11"), "Size 11");
            end;
        }
        field(112; "Size 12"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Größe 12';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 12"));
                CalculateDifference(Rec, FieldNo("Size 12"), "Size 12");
            end;
        }
        field(113; "Size 13"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 13"));
                CalculateDifference(Rec, FieldNo("Size 13"), "Size 13");
            end;
        }
        field(114; "Size 14"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 14"));
                CalculateDifference(Rec, FieldNo("Size 14"), "Size 14");
            end;
        }
        field(115; "Size 15"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 15"));
                CalculateDifference(Rec, FieldNo("Size 15"), "Size 15");
            end;
        }
        field(116; "Size 16"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 16"));
                CalculateDifference(Rec, FieldNo("Size 16"), "Size 16");
            end;
        }
        field(117; "Size 17"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 17"));
                CalculateDifference(Rec, FieldNo("Size 17"), "Size 17");
            end;
        }
        field(118; "Size 18"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 18"));
                CalculateDifference(Rec, FieldNo("Size 18"), "Size 18");
            end;
        }
        field(119; "Size 19"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 19"));
                CalculateDifference(Rec, FieldNo("Size 19"), "Size 19");
            end;
        }
        field(120; "Size 20"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 20"));
                CalculateDifference(Rec, FieldNo("Size 20"), "Size 20");
            end;
        }
        field(201; "Difference 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 1"));
            end;
        }
        field(202; "Difference 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 2"));
            end;
        }
        field(203; "Difference 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 3"));
            end;
        }
        field(204; "Difference 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 4"));
            end;
        }
        field(205; "Difference 5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 5"));
            end;
        }
        field(206; "Difference 6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 6"));
            end;
        }
        field(207; "Difference 7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 7"));
            end;
        }
        field(208; "Difference 8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 8"));
            end;
        }
        field(209; "Difference 9"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 9"));
            end;
        }
        field(210; "Difference 10"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 10"));
            end;
        }
        field(211; "Difference 11"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 11"));
            end;
        }
        field(212; "Difference 12"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 12"));
            end;
        }
        field(213; "Difference 13"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 13"));
            end;
        }
        field(214; "Difference 14"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 14"));
            end;
        }
        field(215; "Difference 15"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 15"));
            end;
        }
        field(216; "Difference 16"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 16"));
            end;
        }
        field(217; "Difference 17"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 17"));
            end;
        }
        field(218; "Difference 18"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 18"));
            end;
        }
        field(219; "Difference 19"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 19"));
            end;
        }
        field(220; "Difference 20"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 20"));
            end;
        }
        field(301; "Reference 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 1';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 1"));
                CalculateDifference(Rec, FieldNo("Size 1"), "Size 1");
            end;
        }
        field(302; "Reference 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 2';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 2"));
                CalculateDifference(Rec, FieldNo("Size 2"), "Size 2");
            end;
        }
        field(303; "Reference 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 3';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 3"));
                CalculateDifference(Rec, FieldNo("Size 3"), "Size 3");
            end;
        }
        field(304; "Reference 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Referenz 4';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 4"));
                CalculateDifference(Rec, FieldNo("Size 4"), "Size 4");
            end;
        }
        field(305; "Reference 5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 5';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 5"));
                CalculateDifference(Rec, FieldNo("Size 5"), "Size 5");
            end;
        }
        field(306; "Reference 6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 6';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 6"));
                CalculateDifference(Rec, FieldNo("Size 6"), "Size 6");
            end;
        }
        field(307; "Reference 7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 7';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 7"));
                CalculateDifference(Rec, FieldNo("Size 7"), "Size 7");
            end;
        }
        field(308; "Reference 8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 8';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 8"));
                CalculateDifference(Rec, FieldNo("Size 8"), "Size 8");
            end;
        }
        field(309; "Reference 9"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 9';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 9"));
                CalculateDifference(Rec, FieldNo("Size 9"), "Size 9");
            end;
        }
        field(310; "Reference 10"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 10';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 10"));
                CalculateDifference(Rec, FieldNo("Size 10"), "Size 10");
            end;
        }
        field(311; "Reference 11"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 11';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 11"));
                CalculateDifference(Rec, FieldNo("Size 11"), "Size 11");
            end;
        }
        field(312; "Reference 12"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 12';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 12"));
                CalculateDifference(Rec, FieldNo("Size 12"), "Size 12");
            end;
        }
        field(313; "Reference 13"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 13';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 13"));
                CalculateDifference(Rec, FieldNo("Size 13"), "Size 13");
            end;
        }
        field(314; "Reference 14"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 14';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 14"));
                CalculateDifference(Rec, FieldNo("Size 14"), "Size 14");
            end;
        }
        field(315; "Reference 15"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 15';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 15"));
                CalculateDifference(Rec, FieldNo("Size 15"), "Size 15");
            end;
        }
        field(316; "Reference 16"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 16';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 16"));
                CalculateDifference(Rec, FieldNo("Size 16"), "Size 16");
            end;
        }
        field(317; "Reference 17"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 17';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 17"));
                CalculateDifference(Rec, FieldNo("Size 17"), "Size 17");
            end;
        }
        field(318; "Reference 18"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 18';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 18"));
                CalculateDifference(Rec, FieldNo("Size 18"), "Size 18");
            end;
        }
        field(319; "Reference 19"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference 19';

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 19"));
                CalculateDifference(Rec, FieldNo("Size 19"), "Size 19");
            end;
        }
        field(320; "Reference 20"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Referenz 20';
            Editable = true;

            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 20"));
                CalculateDifference(Rec, FieldNo("Size 20"), "Size 20");
            end;
        }
    }

    keys
    {
        key(Key1; "Admeas. Prod. Dev. Doc. No.", "Recording No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        PDMSetup_GT: Record "BET FN PDM Setup";
        PDMSetupRead_G: Boolean;

    [Scope('OnPrem')]
    procedure FormatField(FieldNo_P: Integer)
    var
        AdmProdDevRecLine_LT: Record "BET FN Admeas Prod Rcdg Ln";
        RecRef_LRR: RecordRef;
        Fieldref_LFR: FieldRef;
        CodeBuffer_L: Code[10];
        DecBuffer_L: Decimal;
    begin
        Clear(RecRef_LRR);
        Clear(CodeBuffer_L);
        AdmProdDevRecLine_LT := Rec;
        AdmProdDevRecLine_LT.SetRecFilter();
        RecRef_LRR.GetTable(AdmProdDevRecLine_LT);
        Fieldref_LFR := RecRef_LRR.Field(FieldNo_P);

        CodeBuffer_L := Fieldref_LFR.Value();
        if not Evaluate(DecBuffer_L, CodeBuffer_L) then
            exit;

        if DecBuffer_L mod 1 = 0 then
            Fieldref_LFR.Value := Format(DecBuffer_L, 0, '<Precision,1:1><Standard Format,0>');
        RecRef_LRR.Modify();
        Get("Admeas. Prod. Dev. Doc. No.", "Recording No.", "Line No.");
    end;

    [Scope('OnPrem')]
    procedure CalculateDifference(var AdmeasureLine_PT: Record "BET FN Admeas Prod Rcdg Ln"; CurrFieldNo_P: Integer; Value_P: Code[20])
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        DecBuffer_L: Decimal;
        RefValue_L: Decimal;
    begin
        Clear(RecRef_LRR);
        RecRef_LRR.GetTable(AdmeasureLine_PT);
        FieldRef_LFR := RecRef_LRR.Field(CurrFieldNo_P + 200);
        if Evaluate(RefValue_L, Format(FieldRef_LFR.Value())) then;
        FieldRef_LFR := RecRef_LRR.Field(CurrFieldNo_P + 100);
        Clear(DecBuffer_L);
        if Evaluate(DecBuffer_L, Value_P) then
            FieldRef_LFR.Value := Format(Round(DecBuffer_L - RefValue_L, 0.00001), 0, '<Precision,1:1><Standard Format,0>')
        else
            FieldRef_LFR.Value := Format(DecBuffer_L, 0, '<Precision,1:1><Standard Format,0>');
        RecRef_LRR.SetTable(AdmeasureLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CalcStyleEmphasis(AdmeasProdRecordingLine_PT: Record "BET FN Admeas Prod Rcdg Ln"; xRefValue_P: Code[20]; RefValue_P: Code[20]; nRefValue_P: Code[20]; Diff_P: Code[20]; var Style_P: Text)
    var
        xRefValue_L: Decimal;
        RefValue_L: Decimal;
        nRefValue_L: Decimal;
        RefDiff_L: Decimal;
        xDiff_L: Decimal;
        nDiff_L: Decimal;
        Diff_L: Decimal;
        Tolerance_L: Decimal;
    begin
        // beterna FD 25.07.17
        GetPDMSetup();
        if not Evaluate(Diff_L, Diff_P) then
            Diff_L := 0;

        if AdmeasProdRecordingLine_PT.Tolerance > 0 then
            Tolerance_L := AdmeasProdRecordingLine_PT.Tolerance
        else begin
            if not Evaluate(xRefValue_L, xRefValue_P) then
                xRefValue_L := 0;
            if not Evaluate(RefValue_L, RefValue_P) then
                RefValue_L := 0;
            if not Evaluate(nRefValue_L, nRefValue_P) then
                nRefValue_L := 0;

            if (xRefValue_L = RefValue_L) and (RefValue_L = nRefValue_L) and (RefValue_L = 0) then
                exit;

            if xRefValue_L > 0 then
                xDiff_L := Abs(xRefValue_L - RefValue_L);

            if nRefValue_L > 0 then
                nDiff_L := Abs(nRefValue_L - RefValue_L);

            if (xDiff_L <> 0) and (nDiff_L <> 0) then
                RefDiff_L := (xDiff_L + nDiff_L) / 2
            else begin
                if xDiff_L = 0 then
                    RefDiff_L := nDiff_L;
                if nDiff_L = 0 then
                    RefDiff_L := xDiff_L;
            end;

            Tolerance_L := RefDiff_L * PDMSetup_GT."Admeas. Scale Tolerance Factor";
        end;

        if ((Abs(Diff_L) >= Tolerance_L) and (Tolerance_L > 0))
          or ((Tolerance_L = 0) and (Abs(Diff_L) > 0))
        then
            Style_P := 'Unfavorable'
        else
            if Abs(Diff_L) > 0 then
                Style_P := 'Strong'
            else
                Style_P := 'Standard';
    end;

    local procedure GetPDMSetup()
    begin
        // beterna FD 25.07.17
        if not PDMSetupRead_G then
            PDMSetup_GT.Get();
        PDMSetupRead_G := true;
    end;
}

//#pragma implicitwith restore

