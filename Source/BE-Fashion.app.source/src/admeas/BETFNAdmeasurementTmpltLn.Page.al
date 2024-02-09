/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138703 "BET FN Admeasurement Tmplt Ln"
{
    // beterna FD 26.06.17  - ShowCaption nicht mehr Abhängig von Size Runs Assigned
    // beterna FD 25.07.17  - Einrichtbare Toleranz für Maßpunkte

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Admeasurement Tmplt Ln";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                FreezeColumn = "Admeasurement Description";
                ShowCaption = false;
                field("Template Name"; Rec."Template Name")
                {
                    ToolTip = 'Specifies the Template Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Template Description"; Rec."Template Description")
                {
                    ToolTip = 'Specifies the Template Description.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Admeasurement Code"; Rec."Admeasurement Code")
                {
                    ToolTip = 'Specifies the Admeasurement Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Admeasurement Description"; Rec."Admeasurement Description")
                {
                    ToolTip = 'Specifies the Admeasurement Description.';
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ToolTip = 'Specifies the Tolerance.';
                }
                field("Gradin Size 1"; Rec."Gradin Size 1")
                {
                    ToolTip = 'Specifies the Gradin Size 1.';
                    CaptionClass = Name[1];
                    Editable = "Gradin Size 1Editable";
                }
                field("Gradin Size 2"; Rec."Gradin Size 2")
                {
                    ToolTip = 'Specifies the Gradin Size 2.';
                    CaptionClass = Name[2];
                    Editable = "Gradin Size 2Editable";
                }
                field("Gradin Size 3"; Rec."Gradin Size 3")
                {
                    ToolTip = 'Specifies the Gradin Size 3.';
                    CaptionClass = Name[3];
                    Editable = "Gradin Size 3Editable";
                }
                field("Gradin Size 4"; Rec."Gradin Size 4")
                {
                    ToolTip = 'Specifies the Gradin Size 4.';
                    CaptionClass = Name[4];
                    Editable = "Gradin Size 4Editable";
                }
                field("Gradin Size 5"; Rec."Gradin Size 5")
                {
                    ToolTip = 'Specifies the Gradin Size 5.';
                    CaptionClass = Name[5];
                    Editable = "Gradin Size 5Editable";
                }
                field("Gradin Size 6"; Rec."Gradin Size 6")
                {
                    ToolTip = 'Specifies the Gradin Size 6.';
                    CaptionClass = Name[6];
                    Editable = "Gradin Size 6Editable";
                }
                field("Gradin Size 7"; Rec."Gradin Size 7")
                {
                    ToolTip = 'Specifies the Gradin Size 7.';
                    CaptionClass = Name[7];
                    Editable = "Gradin Size 7Editable";
                }
                field("Gradin Size 8"; Rec."Gradin Size 8")
                {
                    ToolTip = 'Specifies the Gradin Size 8.';
                    CaptionClass = Name[8];
                    Editable = "Gradin Size 8Editable";
                }
                field("Gradin Size 9"; Rec."Gradin Size 9")
                {
                    ToolTip = 'Specifies the Gradin Size 9.';
                    CaptionClass = Name[9];
                    Editable = "Gradin Size 9Editable";
                }
                field("Gradin Size 10"; Rec."Gradin Size 10")
                {
                    ToolTip = 'Specifies the Gradin Size 10.';
                    CaptionClass = Name[10];
                    Editable = "Gradin Size 10Editable";
                }
                field("Gradin Size 11"; Rec."Gradin Size 11")
                {
                    ToolTip = 'Specifies the Gradin Size 11.';
                    CaptionClass = Name[11];
                    Editable = "Gradin Size 11Editable";
                }
                field("Gradin Size 12"; Rec."Gradin Size 12")
                {
                    ToolTip = 'Specifies the Gradin Size 12.';
                    CaptionClass = Name[12];
                    Editable = "Gradin Size 12Editable";
                }
                field("Gradin Size 13"; Rec."Gradin Size 13")
                {
                    ToolTip = 'Specifies the Gradin Size 13.';
                    CaptionClass = Name[13];
                    Editable = "Gradin Size 13Editable";
                }
                field("Gradin Size 14"; Rec."Gradin Size 14")
                {
                    ToolTip = 'Specifies the Gradin Size 14.';
                    CaptionClass = Name[14];
                    Editable = "Gradin Size 14Editable";
                }
                field("Gradin Size 15"; Rec."Gradin Size 15")
                {
                    ToolTip = 'Specifies the Gradin Size 15.';
                    CaptionClass = Name[15];
                    Editable = "Gradin Size 15Editable";
                }
                field("Gradin Size 16"; Rec."Gradin Size 16")
                {
                    ToolTip = 'Specifies the Gradin Size 16.';
                    CaptionClass = Name[16];
                    Editable = "Gradin Size 16Editable";
                }
                field("Gradin Size 17"; Rec."Gradin Size 17")
                {
                    ToolTip = 'Specifies the Gradin Size 17.';
                    CaptionClass = Name[17];
                    Editable = "Gradin Size 17Editable";
                }
                field("Gradin Size 18"; Rec."Gradin Size 18")
                {
                    ToolTip = 'Specifies the Gradin Size 18.';
                    CaptionClass = Name[18];
                    Editable = "Gradin Size 18Editable";
                }
                field("Gradin Size 19"; Rec."Gradin Size 19")
                {
                    ToolTip = 'Specifies the Gradin Size 19.';
                    CaptionClass = Name[19];
                    Editable = "Gradin Size 19Editable";
                }
                field("Gradin Size 20"; Rec."Gradin Size 20")
                {
                    ToolTip = 'Specifies the Gradin Size 20.';
                    CaptionClass = Name[20];
                    Editable = "Gradin Size 20Editable";
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowCaption(Rec);
        GradinSize1OnFormat();
        GradinSize2OnFormat();
        GradinSize3OnFormat();
        GradinSize4OnFormat();
        GradinSize5OnFormat();
        GradinSize6OnFormat();
        GradinSize7OnFormat();
        GradinSize8OnFormat();
        GradinSize9OnFormat();
        GradinSize10OnFormat();
        GradinSize11OnFormat();
        GradinSize12OnFormat();
        GradinSize13OnFormat();
        GradinSize14OnFormat();
        GradinSize15OnFormat();
        GradinSize16OnFormat();
        GradinSize17OnFormat();
        GradinSize18OnFormat();
        GradinSize19OnFormat();
        GradinSize20OnFormat();
    end;

    trigger OnInit()
    begin
        "Gradin Size 1Editable" := false;
        "Gradin Size 2Editable" := false;
        "Gradin Size 3Editable" := false;
        "Gradin Size 4Editable" := false;
        "Gradin Size 5Editable" := false;
        "Gradin Size 6Editable" := false;
        "Gradin Size 7Editable" := false;
        "Gradin Size 8Editable" := false;
        "Gradin Size 9Editable" := false;
        "Gradin Size 10Editable" := false;
        "Gradin Size 11Editable" := false;
        "Gradin Size 12Editable" := false;
        "Gradin Size 13Editable" := false;
        "Gradin Size 14Editable" := false;
        "Gradin Size 15Editable" := false;
        "Gradin Size 16Editable" := false;
        "Gradin Size 17Editable" := false;
        "Gradin Size 18Editable" := false;
        "Gradin Size 19Editable" := false;
        "Gradin Size 20Editable" := false;
    end;

    var
        "Gradin Size 1Editable": Boolean;
        "Gradin Size 2Editable": Boolean;
        "Gradin Size 3Editable": Boolean;
        "Gradin Size 4Editable": Boolean;
        "Gradin Size 5Editable": Boolean;
        "Gradin Size 6Editable": Boolean;
        "Gradin Size 7Editable": Boolean;
        "Gradin Size 8Editable": Boolean;
        "Gradin Size 9Editable": Boolean;
        "Gradin Size 10Editable": Boolean;
        "Gradin Size 11Editable": Boolean;
        "Gradin Size 12Editable": Boolean;
        "Gradin Size 13Editable": Boolean;
        "Gradin Size 14Editable": Boolean;
        "Gradin Size 15Editable": Boolean;
        "Gradin Size 16Editable": Boolean;
        "Gradin Size 17Editable": Boolean;
        "Gradin Size 18Editable": Boolean;
        "Gradin Size 19Editable": Boolean;
        "Gradin Size 20Editable": Boolean;
        Name: array[20] of Text[30];

    /// <summary>
    /// Show Caption.
    /// </summary>
    /// <param name="BETFNAdmeasurementTmpltLnParam">Record "BET FN Admeasurement Tmplt Ln".</param>
    procedure ShowCaption(BETFNAdmeasurementTmpltLnParam: Record "BET FN Admeasurement Tmplt Ln")
    var
        BETFNAdmeasurementTmpltLn: Record "BET FN Admeasurement Tmplt Ln";
        RecordRef: RecordRef;
        Counter: Integer;
        FieldReference: Integer;
    begin
        Clear(Name);
        if (BETFNAdmeasurementTmpltLnParam."Gradin Size Run" = '') then
            exit;
        Counter := 0;

        // beterna FD 26.06.17...
        BETFNAdmeasurementTmpltLn.Reset();
        BETFNAdmeasurementTmpltLn.SetRange("Template Name", BETFNAdmeasurementTmpltLnParam."Template Name");
        BETFNAdmeasurementTmpltLn.SetRange("Line Type", BETFNAdmeasurementTmpltLn."Line Type"::Size);
        if not BETFNAdmeasurementTmpltLn.FindFirst() then
            exit;

        RecordRef.GetTable(BETFNAdmeasurementTmpltLn);
        for FieldReference := BETFNAdmeasurementTmpltLn.FieldNo("Gradin Size 1") to BETFNAdmeasurementTmpltLn.FieldNo("Gradin Size 20") do begin
            Counter += 1;
            if Format(RecordRef.Field(FieldReference)) <> '' then
                Name[Counter] := '11,' + ConvertStr(BETFNAdmeasurementTmpltLn."Gradin Size Run", ',', '.') + ',' + Format(Counter) + ',' + Format(RecordRef.Field(FieldReference))
            else
                Name[Counter] := ' ';
        end;
        // ...beterna FD 26.06.17
    end;

    /// <summary>
    /// Field Editable.
    /// </summary>
    /// <param name="BETFNAdmeasurementTmpltLnParam">Record "BET FN Admeasurement Tmplt Ln".</param>
    /// <param name="CurrFieldNoParam">Integer.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FieldEditable(BETFNAdmeasurementTmpltLnParam: Record "BET FN Admeasurement Tmplt Ln"; CurrFieldNoParam: Integer): Boolean
    var
        BETFNAdmeasurementTmpltLn: Record "BET FN Admeasurement Tmplt Ln";
        RecordRef: RecordRef;
        FieldReference: FieldRef;
        AdmeasurementTmpltLnSize: Code[10];
        GradinReferenceSize: Code[10];
    begin
        BETFNAdmeasurementTmpltLnParam.SetRecFilter();
        Clear(RecordRef);
        RecordRef.GetTable(BETFNAdmeasurementTmpltLnParam);
        FieldReference := RecordRef.Field(301);
        GradinReferenceSize := FieldReference.Value();

        BETFNAdmeasurementTmpltLn.Reset();
        BETFNAdmeasurementTmpltLn.SetRange("Template Name", BETFNAdmeasurementTmpltLnParam."Template Name");
        BETFNAdmeasurementTmpltLn.SetRange("Line Type", BETFNAdmeasurementTmpltLn."Line Type"::Size);
        if not BETFNAdmeasurementTmpltLn.FindFirst() then
            exit(false);

        Clear(RecordRef);
        RecordRef.GetTable(BETFNAdmeasurementTmpltLn);
        FieldReference := RecordRef.Field(CurrFieldNoParam);
        AdmeasurementTmpltLnSize := FieldReference.Value();
        if AdmeasurementTmpltLnSize <> '' then
            if GradinReferenceSize = AdmeasurementTmpltLnSize then
                exit(false)
            else
                exit(true);
        exit(false);
    end;

    local procedure GradinSize1OnFormat()
    begin
        "Gradin Size 1Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 1"));
    end;

    local procedure GradinSize2OnFormat()
    begin
        "Gradin Size 2Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 2"));
    end;

    local procedure GradinSize3OnFormat()
    begin
        "Gradin Size 3Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 3"));
    end;

    local procedure GradinSize4OnFormat()
    begin
        "Gradin Size 4Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 4"));
    end;

    local procedure GradinSize5OnFormat()
    begin
        "Gradin Size 5Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 5"));
    end;

    local procedure GradinSize6OnFormat()
    begin
        "Gradin Size 6Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 6"));
    end;

    local procedure GradinSize7OnFormat()
    begin
        "Gradin Size 7Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 7"));
    end;

    local procedure GradinSize8OnFormat()
    begin
        "Gradin Size 8Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 8"));
    end;

    local procedure GradinSize9OnFormat()
    begin
        "Gradin Size 9Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 9"));
    end;

    local procedure GradinSize10OnFormat()
    begin
        "Gradin Size 10Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 10"));
    end;

    local procedure GradinSize11OnFormat()
    begin
        "Gradin Size 11Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 11"));
    end;

    local procedure GradinSize12OnFormat()
    begin
        "Gradin Size 12Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 12"));
    end;

    local procedure GradinSize13OnFormat()
    begin
        "Gradin Size 13Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 13"));
    end;

    local procedure GradinSize14OnFormat()
    begin
        "Gradin Size 14Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 14"));
    end;

    local procedure GradinSize15OnFormat()
    begin
        "Gradin Size 15Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 15"));
    end;

    local procedure GradinSize16OnFormat()
    begin
        "Gradin Size 16Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 16"));
    end;

    local procedure GradinSize17OnFormat()
    begin
        "Gradin Size 17Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 17"));
    end;

    local procedure GradinSize18OnFormat()
    begin
        "Gradin Size 18Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 18"));
    end;

    local procedure GradinSize19OnFormat()
    begin
        "Gradin Size 19Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 19"));
    end;

    local procedure GradinSize20OnFormat()
    begin
        "Gradin Size 20Editable" := FieldEditable(Rec, Rec.FieldNo("Gradin Size 20"));
    end;
}
