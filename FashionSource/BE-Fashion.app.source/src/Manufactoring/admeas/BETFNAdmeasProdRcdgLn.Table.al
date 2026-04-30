/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5407730 "BET FN Admeas Prod Rcdg Ln"
{

    Caption = 'Admeas. Prod. Recording Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Admeas Prod Rcdg Ln" = r,
                      tabledata "BET FN PDM Setup" = r;

    fields
    {
        field(1; "Admeas. Prod. Dev. Doc. No."; Code[20])
        {
            Caption = 'Admeas. Prod. Dev. Doc. No.';
        }
        field(2; "Recording No."; Integer)
        {
            Caption = 'Recording No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(6; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(7; "Line Type"; Option)
        {
            Caption = 'Line';
            InitValue = Admeasurement;
            OptionCaption = 'Size,Admeasurement';
            OptionMembers = Size,Admeasurement;
        }
        field(8; "Admeasurement Code"; Code[10])
        {
            Caption = 'Admeasurement Code';
            ToolTip = 'Specifies the Admeasurement Code.';
        }
        field(9; "Admeas. Scale No."; Code[20])
        {
            Caption = 'Admeas. Scale No.';
            TableRelation = "BET FN Admeasurement Scale";
        }
        field(10; "Admeas. Scale Line No."; Integer)
        {
            Caption = 'Admeas. Scale Line No.';
        }
        field(11; Tolerance; Decimal)
        {
            Caption = 'Tolerance';
            ToolTip = 'Specifies the Tolerance.';
        }
        field(101; "Size 1"; Code[20])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the Size 1.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 1"));
                CalculateDifference(Rec, FieldNo("Size 1"), "Size 1");
            end;
        }
        field(102; "Size 2"; Code[20])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Size 2.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 2"));
                CalculateDifference(Rec, FieldNo("Size 2"), "Size 2");
            end;
        }
        field(103; "Size 3"; Code[20])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the Size 3.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 3"));
                CalculateDifference(Rec, FieldNo("Size 3"), "Size 3");
            end;
        }
        field(104; "Size 4"; Code[20])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the Size 4.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 4"));
                CalculateDifference(Rec, FieldNo("Size 4"), "Size 4");
            end;
        }
        field(105; "Size 5"; Code[20])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the Size 5.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 5"));
                CalculateDifference(Rec, FieldNo("Size 5"), "Size 5");
            end;
        }
        field(106; "Size 6"; Code[20])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the Size 6.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 6"));
                CalculateDifference(Rec, FieldNo("Size 6"), "Size 6");
            end;
        }
        field(107; "Size 7"; Code[20])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the Size 7.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 7"));
                CalculateDifference(Rec, FieldNo("Size 7"), "Size 7");
            end;
        }
        field(108; "Size 8"; Code[20])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the Size 8.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 8"));
                CalculateDifference(Rec, FieldNo("Size 8"), "Size 8");
            end;
        }
        field(109; "Size 9"; Code[20])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the Size 9.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 9"));
                CalculateDifference(Rec, FieldNo("Size 9"), "Size 9");
            end;
        }
        field(110; "Size 10"; Code[20])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the Size 10.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 10"));
                CalculateDifference(Rec, FieldNo("Size 10"), "Size 10");
            end;
        }
        field(111; "Size 11"; Code[20])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the Size 11.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 11"));
                CalculateDifference(Rec, FieldNo("Size 11"), "Size 11");
            end;
        }
        field(112; "Size 12"; Code[20])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the Size 12.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 12"));
                CalculateDifference(Rec, FieldNo("Size 12"), "Size 12");
            end;
        }
        field(113; "Size 13"; Code[20])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the Size 13.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 13"));
                CalculateDifference(Rec, FieldNo("Size 13"), "Size 13");
            end;
        }
        field(114; "Size 14"; Code[20])
        {
            Caption = 'Size 14';
            Editable = true;
            ToolTip = 'Specifies the Size 14.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 14"));
                CalculateDifference(Rec, FieldNo("Size 14"), "Size 14");
            end;
        }
        field(115; "Size 15"; Code[20])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the Size 15.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 15"));
                CalculateDifference(Rec, FieldNo("Size 15"), "Size 15");
            end;
        }
        field(116; "Size 16"; Code[20])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the Size 16.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 16"));
                CalculateDifference(Rec, FieldNo("Size 16"), "Size 16");
            end;
        }
        field(117; "Size 17"; Code[20])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the Size 17.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 17"));
                CalculateDifference(Rec, FieldNo("Size 17"), "Size 17");
            end;
        }
        field(118; "Size 18"; Code[20])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the Size 18.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 18"));
                CalculateDifference(Rec, FieldNo("Size 18"), "Size 18");
            end;
        }
        field(119; "Size 19"; Code[20])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the Size 19.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 19"));
                CalculateDifference(Rec, FieldNo("Size 19"), "Size 19");
            end;
        }
        field(120; "Size 20"; Code[20])
        {
            Caption = 'Size 20';
            Editable = true;
            ToolTip = 'Specifies the Size 20.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 20"));
                CalculateDifference(Rec, FieldNo("Size 20"), "Size 20");
            end;
        }
        field(201; "Difference 1"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 1.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 1"));
            end;
        }
        field(202; "Difference 2"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 2.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 2"));
            end;
        }
        field(203; "Difference 3"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 3.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 3"));
            end;
        }
        field(204; "Difference 4"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 4.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 4"));
            end;
        }
        field(205; "Difference 5"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 5.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 5"));
            end;
        }
        field(206; "Difference 6"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 6.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 6"));
            end;
        }
        field(207; "Difference 7"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 7.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 7"));
            end;
        }
        field(208; "Difference 8"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 8.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 8"));
            end;
        }
        field(209; "Difference 9"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 9.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 9"));
            end;
        }
        field(210; "Difference 10"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 10.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 10"));
            end;
        }
        field(211; "Difference 11"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 11.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 11"));
            end;
        }
        field(212; "Difference 12"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 12.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 12"));
            end;
        }
        field(213; "Difference 13"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 13.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 13"));
            end;
        }
        field(214; "Difference 14"; Code[20])
        {
            Caption = 'Difference';
            Editable = true;
            ToolTip = 'Specifies the Difference 14.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 14"));
            end;
        }
        field(215; "Difference 15"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 15.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 15"));
            end;
        }
        field(216; "Difference 16"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 16.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 16"));
            end;
        }
        field(217; "Difference 17"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 17.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 17"));
            end;
        }
        field(218; "Difference 18"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 18.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 18"));
            end;
        }
        field(219; "Difference 19"; Code[20])
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference 19.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 19"));
            end;
        }
        field(220; "Difference 20"; Code[20])
        {
            Caption = 'Difference';
            Editable = true;
            ToolTip = 'Specifies the Difference 20.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 20"));
            end;
        }
        field(301; "Reference 1"; Code[20])
        {
            Caption = 'Reference 1';
            ToolTip = 'Specifies the Reference 1.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 1"));
                CalculateDifference(Rec, FieldNo("Size 1"), "Size 1");
            end;
        }
        field(302; "Reference 2"; Code[20])
        {
            Caption = 'Reference 2';
            ToolTip = 'Specifies the Reference 2.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 2"));
                CalculateDifference(Rec, FieldNo("Size 2"), "Size 2");
            end;
        }
        field(303; "Reference 3"; Code[20])
        {
            Caption = 'Reference 3';
            ToolTip = 'Specifies the Reference 3.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 3"));
                CalculateDifference(Rec, FieldNo("Size 3"), "Size 3");
            end;
        }
        field(304; "Reference 4"; Code[20])
        {
            Caption = 'Referenz 4';
            ToolTip = 'Specifies the Reference 4.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 4"));
                CalculateDifference(Rec, FieldNo("Size 4"), "Size 4");
            end;
        }
        field(305; "Reference 5"; Code[20])
        {
            Caption = 'Reference 5';
            ToolTip = 'Specifies the Reference 5.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 5"));
                CalculateDifference(Rec, FieldNo("Size 5"), "Size 5");
            end;
        }
        field(306; "Reference 6"; Code[20])
        {
            Caption = 'Reference 6';
            ToolTip = 'Specifies the Reference 6.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 6"));
                CalculateDifference(Rec, FieldNo("Size 6"), "Size 6");
            end;
        }
        field(307; "Reference 7"; Code[20])
        {
            Caption = 'Reference 7';
            ToolTip = 'Specifies the Reference 7.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 7"));
                CalculateDifference(Rec, FieldNo("Size 7"), "Size 7");
            end;
        }
        field(308; "Reference 8"; Code[20])
        {
            Caption = 'Reference 8';
            ToolTip = 'Specifies the Reference 8.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 8"));
                CalculateDifference(Rec, FieldNo("Size 8"), "Size 8");
            end;
        }
        field(309; "Reference 9"; Code[20])
        {
            Caption = 'Reference 9';
            ToolTip = 'Specifies the Reference 9.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 9"));
                CalculateDifference(Rec, FieldNo("Size 9"), "Size 9");
            end;
        }
        field(310; "Reference 10"; Code[20])
        {
            Caption = 'Reference 10';
            ToolTip = 'Specifies the Reference 10.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 10"));
                CalculateDifference(Rec, FieldNo("Size 10"), "Size 10");
            end;
        }
        field(311; "Reference 11"; Code[20])
        {
            Caption = 'Reference 11';
            ToolTip = 'Specifies the Reference 11.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 11"));
                CalculateDifference(Rec, FieldNo("Size 11"), "Size 11");
            end;
        }
        field(312; "Reference 12"; Code[20])
        {
            Caption = 'Reference 12';
            ToolTip = 'Specifies the Reference 12.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 12"));
                CalculateDifference(Rec, FieldNo("Size 12"), "Size 12");
            end;
        }
        field(313; "Reference 13"; Code[20])
        {
            Caption = 'Reference 13';
            ToolTip = 'Specifies the Reference 13.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 13"));
                CalculateDifference(Rec, FieldNo("Size 13"), "Size 13");
            end;
        }
        field(314; "Reference 14"; Code[20])
        {
            Caption = 'Reference 14';
            Editable = true;
            ToolTip = 'Specifies the Reference 14.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 14"));
                CalculateDifference(Rec, FieldNo("Size 14"), "Size 14");
            end;
        }
        field(315; "Reference 15"; Code[20])
        {
            Caption = 'Reference 15';
            ToolTip = 'Specifies the Reference 15.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 15"));
                CalculateDifference(Rec, FieldNo("Size 15"), "Size 15");
            end;
        }
        field(316; "Reference 16"; Code[20])
        {
            Caption = 'Reference 16';
            ToolTip = 'Specifies the Reference 16.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 16"));
                CalculateDifference(Rec, FieldNo("Size 16"), "Size 16");
            end;
        }
        field(317; "Reference 17"; Code[20])
        {
            Caption = 'Reference 17';
            ToolTip = 'Specifies the Reference 17.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 17"));
                CalculateDifference(Rec, FieldNo("Size 17"), "Size 17");
            end;
        }
        field(318; "Reference 18"; Code[20])
        {
            Caption = 'Reference 18';
            ToolTip = 'Specifies the Reference 18.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 18"));
                CalculateDifference(Rec, FieldNo("Size 18"), "Size 18");
            end;
        }
        field(319; "Reference 19"; Code[20])
        {
            Caption = 'Reference 19';
            ToolTip = 'Specifies the Reference 19.';
            trigger OnValidate()
            begin
                FormatField(FieldNo("Size 19"));
                CalculateDifference(Rec, FieldNo("Size 19"), "Size 19");
            end;
        }
        field(320; "Reference 20"; Code[20])
        {
            Caption = 'Referenz 20';
            Editable = true;
            ToolTip = 'Specifies the Reference 20.';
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
        BETFNPDMSetup: Record "BET FN PDM Setup";
        PDMSetupRead: Boolean;

    /// <summary>
    /// Format Field.
    /// </summary>
    /// <param name="FieldNo">Integer.</param>
    procedure FormatField(FieldNo: Integer)
    var
        BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        CodeBuffer: Code[10];
        DecBuffer: Decimal;
    begin
        Clear(RecordRef);
        Clear(CodeBuffer);
        BETFNAdmeasProdRcdgLn := Rec;
        BETFNAdmeasProdRcdgLn.SetRecFilter();
        RecordRef.GetTable(BETFNAdmeasProdRcdgLn);
        FieldRef := RecordRef.Field(FieldNo);

        CodeBuffer := FieldRef.Value();
        if not Evaluate(DecBuffer, CodeBuffer) then
            exit;

        if DecBuffer mod 1 = 0 then
            FieldRef.Value := Format(DecBuffer, 0, '<Precision,1:1><Standard Format,0>');
        RecordRef.Modify();
        Get("Admeas. Prod. Dev. Doc. No.", "Recording No.", "Line No.");
    end;

    /// <summary>
    /// Calculate Difference.
    /// </summary>
    /// <param name="BETFNAdmeasProdRcdgLn">VAR Record "BET FN Admeas Prod Rcdg Ln".</param>
    /// <param name="CurrFieldNoParam">Integer.</param>
    /// <param name="Value">Code[20].</param>
    procedure CalculateDifference(var BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln"; CurrFieldNoParam: Integer; Value: Code[20])
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        DecBuffer: Decimal;
        RefValue: Decimal;
    begin
        Clear(RecordRef);
        RecordRef.GetTable(BETFNAdmeasProdRcdgLn);
        FieldRef := RecordRef.Field(CurrFieldNoParam + 200);
        if Evaluate(RefValue, Format(FieldRef.Value())) then;
        FieldRef := RecordRef.Field(CurrFieldNoParam + 100);
        Clear(DecBuffer);
        if Evaluate(DecBuffer, Value) then
            FieldRef.Value := Format(Round(DecBuffer - RefValue, 0.00001), 0, '<Precision,1:1><Standard Format,0>')
        else
            FieldRef.Value := Format(DecBuffer, 0, '<Precision,1:1><Standard Format,0>');
        RecordRef.SetTable(BETFNAdmeasProdRcdgLn);
    end;

    /// <summary>
    /// Calc Style Emphasis.
    /// </summary>
    /// <param name="BETFNAdmeasProdRcdgLn">Record "BET FN Admeas Prod Rcdg Ln".</param>
    /// <param name="xRefValue">Code[20].</param>
    /// <param name="RefValue">Code[20].</param>
    /// <param name="nRefValue">Code[20].</param>
    /// <param name="Diff">Code[20].</param>
    /// <param name="Style">VAR Text.</param>
    procedure CalcStyleEmphasis(BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln"; xRefValue: Code[20]; RefValue: Code[20]; nRefValue: Code[20]; Diff: Code[20]; var Style: Text)
    var
        DiffL: Decimal;
        nDiffL: Decimal;
        nRefValueL: Decimal;
        RefDiffL: Decimal;
        RefValueL: Decimal;
        ToleranceL: Decimal;
        xDiffL: Decimal;
        xRefValueL: Decimal;
    begin
        GetPDMSetup();
        if not Evaluate(DiffL, Diff) then
            DiffL := 0;

        if BETFNAdmeasProdRcdgLn.Tolerance > 0 then
            ToleranceL := BETFNAdmeasProdRcdgLn.Tolerance
        else begin
            if not Evaluate(xRefValueL, xRefValue) then
                xRefValueL := 0;
            if not Evaluate(RefValueL, RefValue) then
                RefValueL := 0;
            if not Evaluate(nRefValueL, nRefValue) then
                nRefValueL := 0;

            if (xRefValueL = RefValueL) and (RefValueL = nRefValueL) and (RefValueL = 0) then
                exit;

            if xRefValueL > 0 then
                xDiffL := Abs(xRefValueL - RefValueL);

            if nRefValueL > 0 then
                nDiffL := Abs(nRefValueL - RefValueL);

            if (xDiffL <> 0) and (nDiffL <> 0) then
                RefDiffL := (xDiffL + nDiffL) / 2
            else begin
                if xDiffL = 0 then
                    RefDiffL := nDiffL;
                if nDiffL = 0 then
                    RefDiffL := xDiffL;
            end;

            ToleranceL := RefDiffL * BETFNPDMSetup."Admeas. Scale Tolerance Factor";
        end;

        if ((Abs(DiffL) >= ToleranceL) and (ToleranceL > 0))
          or ((ToleranceL = 0) and (Abs(DiffL) > 0))
        then
            Style := Format(PageStyle::Unfavorable)
        else
            if Abs(DiffL) > 0 then
                Style := Format(PageStyle::Strong)
            else
                Style := Format(PageStyle::Standard);
    end;

    local procedure GetPDMSetup()
    begin
        if not PDMSetupRead then
            BETFNPDMSetup.Get();
        PDMSetupRead := true;
    end;
}
