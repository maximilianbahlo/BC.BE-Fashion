/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138692 "BET FN Admeasurement Scale Ln"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Admeasurement Scale Ln";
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
                    Width = 20;
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ToolTip = 'Specifies the Tolerance.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Width = 5;
                }
                field("1"; Rec."1")
                {
                    ToolTip = 'Specifies the 1.';
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    CaptionClass = GetCaptionClassValue(1);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("2"; Rec."2")
                {
                    ToolTip = 'Specifies the 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("3"; Rec."3")
                {
                    ToolTip = 'Specifies the 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("4"; Rec."4")
                {
                    ToolTip = 'Specifies the 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("5"; Rec."5")
                {
                    ToolTip = 'Specifies the 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("6"; Rec."6")
                {
                    ToolTip = 'Specifies the 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("7"; Rec."7")
                {
                    ToolTip = 'Specifies the 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("8"; Rec."8")
                {
                    ToolTip = 'Specifies the 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("9"; Rec."9")
                {
                    ToolTip = 'Specifies the 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("10"; Rec."10")
                {
                    ToolTip = 'Specifies the 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("11"; Rec."11")
                {
                    ToolTip = 'Specifies the 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("12"; Rec."12")
                {
                    ToolTip = 'Specifies the 12.';
                    CaptionClass = GetCaptionClassValue(13);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("13"; Rec."13")
                {
                    ToolTip = 'Specifies the 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("14"; Rec."14")
                {
                    ToolTip = 'Specifies the 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("15"; Rec."15")
                {
                    ToolTip = 'Specifies the 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("16"; Rec."16")
                {
                    ToolTip = 'Specifies the 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("17"; Rec."17")
                {
                    ToolTip = 'Specifies the 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("18"; Rec."18")
                {
                    ToolTip = 'Specifies the 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("19"; Rec."19")
                {
                    ToolTip = 'Specifies the 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("20"; Rec."20")
                {
                    ToolTip = 'Specifies the 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
    begin
        Clear(SizeCaption);
        BETFNAdmeasurementScaleLn.Reset();
        BETFNAdmeasurementScaleLn.SetRange("Document No.", Rec."Document No.");  // beterna FD 21.06.17
        BETFNAdmeasurementScaleLn.SetRange("Line Type", BETFNAdmeasurementScaleLn."Line Type"::Size);
        if BETFNAdmeasurementScaleLn.Find('-') then
            ShowSize(BETFNAdmeasurementScaleLn)
    end;

    trigger OnOpenPage()
    begin
        Clear(SizeCaption);
    end;

    var
        SizeCaption: array[30] of Text;

    /// <summary>
    /// Show Size.
    /// </summary>
    /// <param name="BETFNAdmeasurementScaleLn">Record "BET FN Admeasurement Scale Ln".</param>
    procedure ShowSize(BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln")
    begin
        SizeCaption[1] := BETFNAdmeasurementScaleLn."1";
        SizeCaption[2] := BETFNAdmeasurementScaleLn."2";
        SizeCaption[3] := BETFNAdmeasurementScaleLn."3";
        SizeCaption[4] := BETFNAdmeasurementScaleLn."4";
        SizeCaption[5] := BETFNAdmeasurementScaleLn."5";
        SizeCaption[6] := BETFNAdmeasurementScaleLn."6";
        SizeCaption[7] := BETFNAdmeasurementScaleLn."7";
        SizeCaption[8] := BETFNAdmeasurementScaleLn."8";
        SizeCaption[9] := BETFNAdmeasurementScaleLn."9";
        SizeCaption[10] := BETFNAdmeasurementScaleLn."10";
        SizeCaption[11] := BETFNAdmeasurementScaleLn."11";
        SizeCaption[12] := BETFNAdmeasurementScaleLn."12";
        SizeCaption[13] := BETFNAdmeasurementScaleLn."13";
        SizeCaption[14] := BETFNAdmeasurementScaleLn."14";
        SizeCaption[15] := BETFNAdmeasurementScaleLn."15";
        SizeCaption[16] := BETFNAdmeasurementScaleLn."16";
        SizeCaption[17] := BETFNAdmeasurementScaleLn."17";
        SizeCaption[18] := BETFNAdmeasurementScaleLn."18";
        SizeCaption[19] := BETFNAdmeasurementScaleLn."19";
        SizeCaption[20] := BETFNAdmeasurementScaleLn."20";
    end;

    /// <summary>
    /// Get Caption Class Value.
    /// </summary>
    /// <param name="FieldNo">Integer.</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetCaptionClassValue(FieldNo: Integer): Text
    begin
        // BEDAV USC 13.02.13..
        // statt: if SizeCaption[FieldNo_P] = '' then
        if SizeCaption[FieldNo] = '' then
            exit(' ');
        exit(SizeCaption[FieldNo]);
    end;
}
