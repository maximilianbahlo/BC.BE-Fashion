/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138696 "Admeas. Prod. Development Line"
{
    // beterna FD 22.06.17  - #859 Primärschlüssel
    // beterna FD 25.07.17  - Hervorhebung Abweichungen

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "Admeas. Prod. Development Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                FreezeColumn = Tolerance;
                ShowCaption = false;
                field("Admeasurement Code"; Rec."Admeasurement Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeasurement Code.';
                    Width = 5;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Hinweis; Rec.Hinweis)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hinweis.';
                    Width = 10;
                }
                field("Default Value"; Rec."Default Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Value.';
                    Width = 6;
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tolerance.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Width = 4;
                }
                field("1"; Rec."1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1.';
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    CaptionClass = SizeCaption[1];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 1"; Rec."Difference 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 1.';
                    Editable = false;
                    StyleExpr = DiffSize01Style_G;
                    Width = 4;
                }
                field("2"; Rec."2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2.';
                    CaptionClass = SizeCaption[2];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 2"; Rec."Difference 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 2.';
                    Editable = false;
                    StyleExpr = DiffSize02Style_G;
                    Width = 4;
                }
                field("3"; Rec."3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3.';
                    CaptionClass = SizeCaption[3];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 3"; Rec."Difference 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 3.';
                    Editable = false;
                    StyleExpr = DiffSize03Style_G;
                    Width = 4;
                }
                field("4"; Rec."4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4.';
                    CaptionClass = SizeCaption[4];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 4"; Rec."Difference 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 4.';
                    Editable = false;
                    StyleExpr = DiffSize04Style_G;
                    Width = 4;
                }
                field("5"; Rec."5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5.';
                    CaptionClass = SizeCaption[5];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 5"; Rec."Difference 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 5.';
                    Editable = false;
                    StyleExpr = DiffSize05Style_G;
                    Width = 4;
                }
                field("6"; Rec."6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 6.';
                    CaptionClass = SizeCaption[6];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 6"; Rec."Difference 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 6.';
                    Editable = false;
                    StyleExpr = DiffSize06Style_G;
                    Width = 4;
                }
                field("7"; Rec."7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 7.';
                    CaptionClass = SizeCaption[7];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 7"; Rec."Difference 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 7.';
                    Editable = false;
                    StyleExpr = DiffSize07Style_G;
                    Width = 4;
                }
                field("8"; Rec."8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 8.';
                    CaptionClass = SizeCaption[8];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 8"; Rec."Difference 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 8.';
                    Editable = false;
                    StyleExpr = DiffSize08Style_G;
                    Width = 4;
                }
                field("9"; Rec."9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 9.';
                    CaptionClass = SizeCaption[9];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 9"; Rec."Difference 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 9.';
                    Editable = false;
                    StyleExpr = DiffSize09Style_G;
                    Width = 4;
                }
                field("10"; Rec."10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 10.';
                    CaptionClass = SizeCaption[10];
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 6;
                }
                field("Difference 10"; Rec."Difference 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference 10.';
                    Editable = false;
                    StyleExpr = DiffSize10Style_G;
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
        AdmeasScaleProdDevLine_LT.Reset();
        AdmeasScaleProdDevLine_LT.SetRange("Document No.", Rec."Document No.");
        AdmeasScaleProdDevLine_LT.SetRange("Item No.", Rec."Item No.");
        AdmeasScaleProdDevLine_LT.SetRange("Size Run", Rec."Size Run");
        AdmeasScaleProdDevLine_LT.SetRange("Line Type", AdmeasScaleProdDevLine_LT."Line Type"::Size);
        if AdmeasScaleProdDevLine_LT.Find('-') then
            ShowSize(AdmeasScaleProdDevLine_LT);
        // ...beterna FD 22.06.17
    end;

    trigger OnAfterGetRecord()
    begin
        FieldEmphasis(Rec);  // beterna FD 27.06.17
    end;

    var
        AdmeasScaleProdDevLine_LT: Record "Admeas. Prod. Development Line";
        SizeCaption: array[30] of Text[80];
        DiffSize01Style_G: Text;
        DiffSize02Style_G: Text;
        DiffSize03Style_G: Text;
        DiffSize04Style_G: Text;
        DiffSize05Style_G: Text;
        DiffSize06Style_G: Text;
        DiffSize07Style_G: Text;
        DiffSize08Style_G: Text;
        DiffSize09Style_G: Text;
        DiffSize10Style_G: Text;

    [Scope('OnPrem')]
    procedure ShowSize(SizeRunLineLoc: Record "Admeas. Prod. Development Line")
    var
        AdmeasProdRecordingHeader_LT: Record "Admeas. Prod. Recording Header";
        SizeLine_LRR: RecordRef;
        SizeLine_LFR: FieldRef;
        i: Integer;
        k: Integer;
        Text_L: Text[50];
        Code_L: Code[20];
    begin
        Clear(SizeCaption);
        SizeLine_LRR.GetTable(SizeRunLineLoc);
        k := 0;
        for i := SizeRunLineLoc.FieldNo(SizeRunLineLoc."1") to SizeRunLineLoc.FieldNo(SizeRunLineLoc."20") do begin
            k := k + 1;
            SizeLine_LFR := SizeLine_LRR.Field(i);
            Code_L := Format(SizeLine_LFR.Value());
            if Code_L <> '' then begin
                Text_L := '';
                if AdmeasProdRecordingHeader_LT.Get(SizeRunLineLoc."Document No.", Code_L) then
                    Text_L := AdmeasProdRecordingHeader_LT.Description
                else
                    Text_L := DelChr(Code_L, '>', ' ');
                SizeCaption[k] := '11,' + SizeRunLineLoc."Size Run" + ',' + Format(k) + ',' + Text_L;
            end;
        end;
    end;

    local procedure FieldEmphasis(AdmeasProdDevelopmentLine_PT: Record "Admeas. Prod. Development Line")
    var
        AdmeasProdDevelopment_LT: Record "Admeas. Prod. Development";
        SizeLine_LT: Record "Admeas. Prod. Development Line";
        AdmeasProdRecordingLine_LT: Record "Admeas. Prod. Recording Line";
        RecRefSize_LRR: RecordRef;
        RecRefRecValue_LRR: RecordRef;
        FieldNo_L: Integer;
        SizeIndex_L: Integer;
        ColumnNo_L: Integer;
        IntBuffer_L: Integer;
        xRefValue_L: Code[20];
        RefValue_L: Code[20];
        nRefValue_L: Code[20];
        DiffValue_L: Code[20];
        i: Integer;
    begin
        // beterna FD 25.07.17
        Clear(DiffSize01Style_G);
        Clear(DiffSize02Style_G);
        Clear(DiffSize03Style_G);
        Clear(DiffSize04Style_G);
        Clear(DiffSize05Style_G);
        Clear(DiffSize06Style_G);
        Clear(DiffSize07Style_G);
        Clear(DiffSize08Style_G);
        Clear(DiffSize09Style_G);
        Clear(DiffSize10Style_G);

        AdmeasProdDevelopment_LT.Get(AdmeasProdDevelopmentLine_PT."Document No.");

        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Document No.", AdmeasProdDevelopmentLine_PT."Document No.");
        SizeLine_LT.SetRange("Line Type", SizeLine_LT."Line Type"::Size);
        if not SizeLine_LT.FindFirst() then
            exit;

        RecRefSize_LRR.GetTable(SizeLine_LT);
        Clear(i);
        Clear(FieldNo_L);
        for FieldNo_L := AdmeasProdDevelopmentLine_PT.FieldNo("1") to AdmeasProdDevelopmentLine_PT.FieldNo("20") do begin
            i += 1;
            Clear(IntBuffer_L);
            if not Evaluate(IntBuffer_L, Format(RecRefSize_LRR.Field(FieldNo_L))) then
                IntBuffer_L := 0;

            Clear(ColumnNo_L);
            AdmeasProdRecordingLine_LT.Reset();
            AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDevelopment_LT."No.");
            AdmeasProdRecordingLine_LT.SetRange("Recording No.", IntBuffer_L);
            AdmeasProdRecordingLine_LT.SetRange("Line Type", AdmeasProdRecordingLine_LT."Line Type"::Size);
            if AdmeasProdRecordingLine_LT.FindFirst() then begin
                Clear(RecRefRecValue_LRR);
                RecRefRecValue_LRR.GetTable(AdmeasProdRecordingLine_LT);
                Clear(SizeIndex_L);
                for SizeIndex_L := AdmeasProdRecordingLine_LT.FieldNo("Size 1") to AdmeasProdRecordingLine_LT.FieldNo("Size 20") do
                    if Format(RecRefRecValue_LRR.Field(SizeIndex_L)) = AdmeasProdDevelopment_LT."Gradin Reference Size" then begin
                        ColumnNo_L := SizeIndex_L;
                        SizeIndex_L := AdmeasProdRecordingLine_LT.FieldNo("Size 20")
                    end;
            end;

            if ColumnNo_L <> 0 then begin
                AdmeasProdRecordingLine_LT.Reset();
                AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDevelopment_LT."No.");
                AdmeasProdRecordingLine_LT.SetRange("Recording No.", IntBuffer_L);
                AdmeasProdRecordingLine_LT.SetRange("Line Type", AdmeasProdRecordingLine_LT."Line Type"::Admeasurement);
                AdmeasProdRecordingLine_LT.SetRange("Admeas. Scale No.", AdmeasProdDevelopmentLine_PT."Admeas. Scale No.");
                AdmeasProdRecordingLine_LT.SetRange("Admeas. Scale Line No.", AdmeasProdDevelopmentLine_PT."Admeas. Scale Line No.");
                if AdmeasProdRecordingLine_LT.FindFirst() then begin
                    Clear(RecRefRecValue_LRR);
                    RecRefRecValue_LRR.GetTable(AdmeasProdRecordingLine_LT);

                    if ColumnNo_L > AdmeasProdRecordingLine_LT.FieldNo("Size 1") then
                        xRefValue_L := Format(RecRefRecValue_LRR.Field(ColumnNo_L + 199))
                    else
                        xRefValue_L := '0';
                    RefValue_L := Format(RecRefRecValue_LRR.Field(ColumnNo_L + 200));
                    if ColumnNo_L < AdmeasProdRecordingLine_LT.FieldNo("Size 20") then
                        nRefValue_L := Format(RecRefRecValue_LRR.Field(ColumnNo_L + 201))
                    else
                        nRefValue_L := '0';

                    //Differenz
                    DiffValue_L := Format(RecRefRecValue_LRR.Field(ColumnNo_L + 100));

                    case i of
                        1:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize01Style_G);
                        2:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize02Style_G);
                        3:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize03Style_G);
                        4:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize04Style_G);
                        5:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize05Style_G);
                        6:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize06Style_G);
                        7:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize07Style_G);
                        8:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize08Style_G);
                        9:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize09Style_G);
                        10:
                            AdmeasProdRecordingLine_LT.CalcStyleEmphasis(AdmeasProdRecordingLine_LT, xRefValue_L, RefValue_L, nRefValue_L, DiffValue_L, DiffSize10Style_G);
                    end;
                end;
            end;
        end;
    end;
}

//#pragma implicitwith restore

