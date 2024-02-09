/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138696 "BET FN Admeas Prod Dvlpmt Ln"
{
    // beterna FD 22.06.17  - #859 Primärschlüssel
    // beterna FD 25.07.17  - Hervorhebung Abweichungen

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Admeas Prod Dvlpmt Ln";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                FreezeColumn = Tolerance;
                ShowCaption = false;
                field("Admeasurement Code"; Rec."Admeasurement Code")
                {
                    ToolTip = 'Specifies the Admeasurement Code.';
                    Width = 5;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Hinweis; Rec.Hinweis)
                {
                    ToolTip = 'Specifies the Notice.';
                    Width = 10;
                }
                field("Default Value"; Rec."Default Value")
                {
                    ToolTip = 'Specifies the Default Value.';
                    Width = 6;
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ToolTip = 'Specifies the Tolerance.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Width = 4;
                }
                field("1"; Rec."1")
                {
                    ToolTip = 'Specifies the 1.';
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    CaptionClass = SizeCaption[1];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 1"; Rec."Difference 1")
                {
                    ToolTip = 'Specifies the Difference 1.';
                    Editable = false;
                    StyleExpr = DiffSize01Style;
                    Width = 4;
                }
                field("2"; Rec."2")
                {
                    ToolTip = 'Specifies the 2.';
                    CaptionClass = SizeCaption[2];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 2"; Rec."Difference 2")
                {
                    ToolTip = 'Specifies the Difference 2.';
                    Editable = false;
                    StyleExpr = DiffSize02Style;
                    Width = 4;
                }
                field("3"; Rec."3")
                {
                    ToolTip = 'Specifies the 3.';
                    CaptionClass = SizeCaption[3];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 3"; Rec."Difference 3")
                {
                    ToolTip = 'Specifies the Difference 3.';
                    Editable = false;
                    StyleExpr = DiffSize03Style;
                    Width = 4;
                }
                field("4"; Rec."4")
                {
                    ToolTip = 'Specifies the 4.';
                    CaptionClass = SizeCaption[4];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 4"; Rec."Difference 4")
                {
                    ToolTip = 'Specifies the Difference 4.';
                    Editable = false;
                    StyleExpr = DiffSize04Style;
                    Width = 4;
                }
                field("5"; Rec."5")
                {
                    ToolTip = 'Specifies the 5.';
                    CaptionClass = SizeCaption[5];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 5"; Rec."Difference 5")
                {
                    ToolTip = 'Specifies the Difference 5.';
                    Editable = false;
                    StyleExpr = DiffSize05Style;
                    Width = 4;
                }
                field("6"; Rec."6")
                {
                    ToolTip = 'Specifies the 6.';
                    CaptionClass = SizeCaption[6];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 6"; Rec."Difference 6")
                {
                    ToolTip = 'Specifies the Difference 6.';
                    Editable = false;
                    StyleExpr = DiffSize06Style;
                    Width = 4;
                }
                field("7"; Rec."7")
                {
                    ToolTip = 'Specifies the 7.';
                    CaptionClass = SizeCaption[7];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 7"; Rec."Difference 7")
                {
                    ToolTip = 'Specifies the Difference 7.';
                    Editable = false;
                    StyleExpr = DiffSize07Style;
                    Width = 4;
                }
                field("8"; Rec."8")
                {
                    ToolTip = 'Specifies the 8.';
                    CaptionClass = SizeCaption[8];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 8"; Rec."Difference 8")
                {
                    ToolTip = 'Specifies the Difference 8.';
                    Editable = false;
                    StyleExpr = DiffSize08Style;
                    Width = 4;
                }
                field("9"; Rec."9")
                {
                    ToolTip = 'Specifies the 9.';
                    CaptionClass = SizeCaption[9];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 9"; Rec."Difference 9")
                {
                    ToolTip = 'Specifies the Difference 9.';
                    Editable = false;
                    StyleExpr = DiffSize09Style;
                    Width = 4;
                }
                field("10"; Rec."10")
                {
                    ToolTip = 'Specifies the 10.';
                    CaptionClass = SizeCaption[10];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 10"; Rec."Difference 10")
                {
                    ToolTip = 'Specifies the Difference 10.';
                    Editable = false;
                    StyleExpr = DiffSize10Style;
                    Width = 4;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        // beterna FD 22.06.17...
        BETFNAdmeasProdDvlpmtLn.Reset();
        BETFNAdmeasProdDvlpmtLn.SetRange("Document No.", Rec."Document No.");
        BETFNAdmeasProdDvlpmtLn.SetRange("Item No.", Rec."Item No.");
        BETFNAdmeasProdDvlpmtLn.SetRange("Size Run", Rec."Size Run");
        BETFNAdmeasProdDvlpmtLn.SetRange("Line Type", BETFNAdmeasProdDvlpmtLn."Line Type"::Size);
        if BETFNAdmeasProdDvlpmtLn.Find('-') then
            ShowSize(BETFNAdmeasProdDvlpmtLn);
        // ...beterna FD 22.06.17
    end;

    trigger OnAfterGetRecord()
    begin
        FieldEmphasis(Rec);  // beterna FD 27.06.17
    end;

    var
        BETFNAdmeasProdDvlpmtLn: Record "BET FN Admeas Prod Dvlpmt Ln";
        DiffSize01Style: Text;
        DiffSize02Style: Text;
        DiffSize03Style: Text;
        DiffSize04Style: Text;
        DiffSize05Style: Text;
        DiffSize06Style: Text;
        DiffSize07Style: Text;
        DiffSize08Style: Text;
        DiffSize09Style: Text;
        DiffSize10Style: Text;
        SizeCaption: array[30] of Text[80];

    /// <summary>
    /// Show Size.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmtLnSizeLine">Record "BET FN Admeas Prod Dvlpmt Ln".</param>
    procedure ShowSize(BETFNAdmeasProdDvlpmtLnSizeLine: Record "BET FN Admeas Prod Dvlpmt Ln")
    var
        BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        Code: Code[20];
        i: Integer;
        k: Integer;
        Text: Text[50];
    begin
        Clear(SizeCaption);
        RecordRef.GetTable(BETFNAdmeasProdDvlpmtLnSizeLine);
        k := 0;
        for i := BETFNAdmeasProdDvlpmtLnSizeLine.FieldNo(BETFNAdmeasProdDvlpmtLnSizeLine."1") to BETFNAdmeasProdDvlpmtLnSizeLine.FieldNo(BETFNAdmeasProdDvlpmtLnSizeLine."20") do begin
            k := k + 1;
            FieldRef := RecordRef.Field(i);
            Code := Format(FieldRef.Value());
            if Code <> '' then begin
                Text := '';
                if BETFNAdmeasProdRcdgHdr.Get(BETFNAdmeasProdDvlpmtLnSizeLine."Document No.", Code) then
                    Text := BETFNAdmeasProdRcdgHdr.Description
                else
                    Text := DelChr(Code, '>', ' ');
                SizeCaption[k] := '11,' + BETFNAdmeasProdDvlpmtLnSizeLine."Size Run" + ',' + Format(k) + ',' + Text;
            end;
        end;
    end;

    local procedure FieldEmphasis(BETFNAdmeasProdDvlpmtLnParam: Record "BET FN Admeas Prod Dvlpmt Ln")
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
        BETFNAdmeasProdDvlpmtLnSalesLine: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln";
        RecordRefValue: RecordRef;
        RecordRefSize: RecordRef;
        DiffValue: Code[20];
        nRefValue: Code[20];
        RefValue: Code[20];
        xRefValue: Code[20];
        ColumnNo: Integer;
        FieldNo: Integer;
        i: Integer;
        IntBuffer: Integer;
        SizeIndex: Integer;
    begin
        // beterna FD 25.07.17
        Clear(DiffSize01Style);
        Clear(DiffSize02Style);
        Clear(DiffSize03Style);
        Clear(DiffSize04Style);
        Clear(DiffSize05Style);
        Clear(DiffSize06Style);
        Clear(DiffSize07Style);
        Clear(DiffSize08Style);
        Clear(DiffSize09Style);
        Clear(DiffSize10Style);

        BETFNAdmeasProdDvlpmt.Get(BETFNAdmeasProdDvlpmtLnParam."Document No.");

        BETFNAdmeasProdDvlpmtLnSalesLine.Reset();
        BETFNAdmeasProdDvlpmtLnSalesLine.SetRange("Document No.", BETFNAdmeasProdDvlpmtLnParam."Document No.");
        BETFNAdmeasProdDvlpmtLnSalesLine.SetRange("Line Type", BETFNAdmeasProdDvlpmtLnSalesLine."Line Type"::Size);
        if not BETFNAdmeasProdDvlpmtLnSalesLine.FindFirst() then
            exit;

        RecordRefSize.GetTable(BETFNAdmeasProdDvlpmtLnSalesLine);
        Clear(i);
        Clear(FieldNo);
        for FieldNo := BETFNAdmeasProdDvlpmtLnParam.FieldNo("1") to BETFNAdmeasProdDvlpmtLnParam.FieldNo("20") do begin
            i += 1;
            Clear(IntBuffer);
            if not Evaluate(IntBuffer, Format(RecordRefSize.Field(FieldNo))) then
                IntBuffer := 0;

            Clear(ColumnNo);
            BETFNAdmeasProdRcdgLn.Reset();
            BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
            BETFNAdmeasProdRcdgLn.SetRange("Recording No.", IntBuffer);
            BETFNAdmeasProdRcdgLn.SetRange("Line Type", BETFNAdmeasProdRcdgLn."Line Type"::Size);
            if BETFNAdmeasProdRcdgLn.FindFirst() then begin
                Clear(RecordRefValue);
                RecordRefValue.GetTable(BETFNAdmeasProdRcdgLn);
                Clear(SizeIndex);
                for SizeIndex := BETFNAdmeasProdRcdgLn.FieldNo("Size 1") to BETFNAdmeasProdRcdgLn.FieldNo("Size 20") do
                    if Format(RecordRefValue.Field(SizeIndex)) = BETFNAdmeasProdDvlpmt."Gradin Reference Size" then begin
                        ColumnNo := SizeIndex;
                        SizeIndex := BETFNAdmeasProdRcdgLn.FieldNo("Size 20")
                    end;
            end;

            if ColumnNo <> 0 then begin
                BETFNAdmeasProdRcdgLn.Reset();
                BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
                BETFNAdmeasProdRcdgLn.SetRange("Recording No.", IntBuffer);
                BETFNAdmeasProdRcdgLn.SetRange("Line Type", BETFNAdmeasProdRcdgLn."Line Type"::Admeasurement);
                BETFNAdmeasProdRcdgLn.SetRange("Admeas. Scale No.", BETFNAdmeasProdDvlpmtLnParam."Admeas. Scale No.");
                BETFNAdmeasProdRcdgLn.SetRange("Admeas. Scale Line No.", BETFNAdmeasProdDvlpmtLnParam."Admeas. Scale Line No.");
                if BETFNAdmeasProdRcdgLn.FindFirst() then begin
                    Clear(RecordRefValue);
                    RecordRefValue.GetTable(BETFNAdmeasProdRcdgLn);

                    if ColumnNo > BETFNAdmeasProdRcdgLn.FieldNo("Size 1") then
                        xRefValue := Format(RecordRefValue.Field(ColumnNo + 199))
                    else
                        xRefValue := '0';
                    RefValue := Format(RecordRefValue.Field(ColumnNo + 200));
                    if ColumnNo < BETFNAdmeasProdRcdgLn.FieldNo("Size 20") then
                        nRefValue := Format(RecordRefValue.Field(ColumnNo + 201))
                    else
                        nRefValue := '0';

                    //Differenz
                    DiffValue := Format(RecordRefValue.Field(ColumnNo + 100));

                    case i of
                        1:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize01Style);
                        2:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize02Style);
                        3:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize03Style);
                        4:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize04Style);
                        5:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize05Style);
                        6:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize06Style);
                        7:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize07Style);
                        8:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize08Style);
                        9:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize09Style);
                        10:
                            BETFNAdmeasProdRcdgLn.CalcStyleEmphasis(BETFNAdmeasProdRcdgLn, xRefValue, RefValue, nRefValue, DiffValue, DiffSize10Style);
                    end;
                end;
            end;
        end;
    end;
}
