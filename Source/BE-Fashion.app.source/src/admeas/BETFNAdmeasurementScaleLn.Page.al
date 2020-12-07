/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138692 "BET FN Admeasurement Scale Ln"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Admeasurement Scale Ln";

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
                    Width = 20;
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tolerance.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Width = 5;
                }
                field("1"; Rec."1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1.';
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    CaptionClass = GetCaptionClassValue(1);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("2"; Rec."2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("3"; Rec."3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("4"; Rec."4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("5"; Rec."5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("6"; Rec."6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("7"; Rec."7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("8"; Rec."8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("9"; Rec."9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("10"; Rec."10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("11"; Rec."11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("12"; Rec."12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 12.';
                    CaptionClass = GetCaptionClassValue(13);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("13"; Rec."13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("14"; Rec."14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("15"; Rec."15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("16"; Rec."16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("17"; Rec."17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("18"; Rec."18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("19"; Rec."19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    //The DecimalPlaces property is only supported on fields of type Decimal.
                    //DecimalPlaces = 1:2;
                    Width = 5;
                }
                field("20"; Rec."20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 20.';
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
        AdmScaleLine_LT: Record "BET FN Admeasurement Scale Ln";
    begin
        AdmScaleLine_LT.Reset();
        AdmScaleLine_LT.SetRange("Document No.", Rec."Document No.");  // beterna FD 21.06.17
        AdmScaleLine_LT.SetRange("Line Type", AdmScaleLine_LT."Line Type"::Size);
        if AdmScaleLine_LT.Find('-') then
            ShowSize(AdmScaleLine_LT)
    end;

    trigger OnOpenPage()
    var
        AdmScaleLine_LT: Record "BET FN Admeasurement Scale Ln";
    begin
        AdmScaleLine_LT.Reset();
        AdmScaleLine_LT.SetRange("Document No.", Rec.GetFilter("Document No."));  // beterna FD 21.06.17
        AdmScaleLine_LT.SetRange("Line Type", AdmScaleLine_LT."Line Type"::Size);
        if AdmScaleLine_LT.Find('-') then
            ShowSize(AdmScaleLine_LT)
    end;

    var
        SizeCaption: array[30] of Text;

    [Scope('OnPrem')]
    procedure ShowSize(SizeRunLineLoc: Record "BET FN Admeasurement Scale Ln")
    begin
        Clear(SizeCaption);
        SizeCaption[1] := SizeRunLineLoc."1";
        SizeCaption[2] := SizeRunLineLoc."2";
        SizeCaption[3] := SizeRunLineLoc."3";
        SizeCaption[4] := SizeRunLineLoc."4";
        SizeCaption[5] := SizeRunLineLoc."5";
        SizeCaption[6] := SizeRunLineLoc."6";
        SizeCaption[7] := SizeRunLineLoc."7";
        SizeCaption[8] := SizeRunLineLoc."8";
        SizeCaption[9] := SizeRunLineLoc."9";
        SizeCaption[10] := SizeRunLineLoc."10";
        SizeCaption[11] := SizeRunLineLoc."11";
        SizeCaption[12] := SizeRunLineLoc."12";
        SizeCaption[13] := SizeRunLineLoc."13";
        SizeCaption[14] := SizeRunLineLoc."14";
        SizeCaption[15] := SizeRunLineLoc."15";
        SizeCaption[16] := SizeRunLineLoc."16";
        SizeCaption[17] := SizeRunLineLoc."17";
        SizeCaption[18] := SizeRunLineLoc."18";
        SizeCaption[19] := SizeRunLineLoc."19";
        SizeCaption[20] := SizeRunLineLoc."20";
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        // BEDAV USC 13.02.13..
        // statt: IF SizeCaption[FieldNo_P] = '' THEN
        if (SizeCaption[FieldNo_P] = Format(FieldNo_P)) or (SizeCaption[FieldNo_P] = '') then
            exit(' ');
        exit(SizeCaption[FieldNo_P]);
    end;
}

//#pragma implicitwith restore

