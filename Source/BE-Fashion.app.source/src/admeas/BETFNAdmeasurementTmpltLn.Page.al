/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138703 "BET FN Admeasurement Tmplt Ln"
{
    // beterna FD 26.06.17  - ShowCaption nicht mehr Abhängig von Size Runs Assigned
    // beterna FD 25.07.17  - Einrichtbare Toleranz für Maßpunkte

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    PopulateAllFields = true;
    SourceTable = "BET FN Admeasurement Tmplt Ln";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                FreezeColumn = "Admeasurement Description";
                ShowCaption = false;
                field("Template Name"; Rec."Template Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Template Description"; Rec."Template Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Description.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Admeasurement Code"; Rec."Admeasurement Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeasurement Code.';
                }
                field("Admeasurement Description"; Rec."Admeasurement Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Admeasurement Description.';
                }
                field(Tolerance; Rec.Tolerance)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tolerance.';
                }
                field("Gradin Size 1"; Rec."Gradin Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 1.';
                    CaptionClass = Name[1];
                    Editable = "Gradin Size 1Editable";
                }
                field("Gradin Size 2"; Rec."Gradin Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 2.';
                    CaptionClass = Name[2];
                    Editable = "Gradin Size 2Editable";
                }
                field("Gradin Size 3"; Rec."Gradin Size 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 3.';
                    CaptionClass = Name[3];
                    Editable = "Gradin Size 3Editable";
                }
                field("Gradin Size 4"; Rec."Gradin Size 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 4.';
                    CaptionClass = Name[4];
                    Editable = "Gradin Size 4Editable";
                }
                field("Gradin Size 5"; Rec."Gradin Size 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 5.';
                    CaptionClass = Name[5];
                    Editable = "Gradin Size 5Editable";
                }
                field("Gradin Size 6"; Rec."Gradin Size 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 6.';
                    CaptionClass = Name[6];
                    Editable = "Gradin Size 6Editable";
                }
                field("Gradin Size 7"; Rec."Gradin Size 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 7.';
                    CaptionClass = Name[7];
                    Editable = "Gradin Size 7Editable";
                }
                field("Gradin Size 8"; Rec."Gradin Size 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 8.';
                    CaptionClass = Name[8];
                }
                field("Gradin Size 9"; Rec."Gradin Size 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 9.';
                    CaptionClass = Name[9];
                }
                field("Gradin Size 10"; Rec."Gradin Size 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 10.';
                    CaptionClass = Name[10];
                }
                field("Gradin Size 11"; Rec."Gradin Size 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 11.';
                    CaptionClass = Name[11];
                }
                field("Gradin Size 12"; Rec."Gradin Size 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 12.';
                    CaptionClass = Name[12];
                }
                field("Gradin Size 13"; Rec."Gradin Size 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 13.';
                    CaptionClass = Name[13];
                }
                field("Gradin Size 14"; Rec."Gradin Size 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 14.';
                    CaptionClass = Name[14];
                }
                field("Gradin Size 15"; Rec."Gradin Size 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 15.';
                    CaptionClass = Name[15];
                }
                field("Gradin Size 16"; Rec."Gradin Size 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 16.';
                    CaptionClass = Name[16];
                }
                field("Gradin Size 17"; Rec."Gradin Size 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 17.';
                    CaptionClass = Name[17];
                }
                field("Gradin Size 18"; Rec."Gradin Size 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 18.';
                    CaptionClass = Name[18];
                }
                field("Gradin Size 19"; Rec."Gradin Size 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 19.';
                    CaptionClass = Name[19];
                }
                field("Gradin Size 20"; Rec."Gradin Size 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size 20.';
                    CaptionClass = Name[20];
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
    end;

    trigger OnInit()
    begin
        "Gradin Size 7Editable" := true;
        "Gradin Size 6Editable" := true;
        "Gradin Size 5Editable" := true;
        "Gradin Size 4Editable" := true;
        "Gradin Size 3Editable" := true;
        "Gradin Size 2Editable" := true;
        "Gradin Size 1Editable" := true;
    end;

    var
        Name: array[20] of Text[30];
        [InDataSet]
        "Gradin Size 1Editable": Boolean;
        [InDataSet]
        "Gradin Size 2Editable": Boolean;
        [InDataSet]
        "Gradin Size 3Editable": Boolean;
        [InDataSet]
        "Gradin Size 4Editable": Boolean;
        [InDataSet]
        "Gradin Size 5Editable": Boolean;
        [InDataSet]
        "Gradin Size 6Editable": Boolean;
        [InDataSet]
        "Gradin Size 7Editable": Boolean;

    [Scope('OnPrem')]
    procedure ShowCaption(LP_AdmeasurementTemplateLine: Record "BET FN Admeasurement Tmplt Ln")
    var
        AdmeasurementTemplateLineSize_LT: Record "BET FN Admeasurement Tmplt Ln";
        RecRef_LRR: RecordRef;
        FieldIndex_L: Integer;
        i: Integer;
    begin
        Clear(Name);
        if (LP_AdmeasurementTemplateLine."Gradin Size Run" = '') then
            exit;
        i := 0;

        // beterna FD 26.06.17...
        AdmeasurementTemplateLineSize_LT.Reset();
        AdmeasurementTemplateLineSize_LT.SetRange("Template Name", LP_AdmeasurementTemplateLine."Template Name");
        AdmeasurementTemplateLineSize_LT.SetRange("Line Type", AdmeasurementTemplateLineSize_LT."Line Type"::Size);
        if not AdmeasurementTemplateLineSize_LT.FindFirst() then
            exit;

        RecRef_LRR.GetTable(AdmeasurementTemplateLineSize_LT);
        for FieldIndex_L := AdmeasurementTemplateLineSize_LT.FieldNo("Gradin Size 1") to AdmeasurementTemplateLineSize_LT.FieldNo("Gradin Size 20") do begin
            i += 1;
            if Format(RecRef_LRR.Field(FieldIndex_L)) <> '' then
                Name[i] := '11,' + AdmeasurementTemplateLineSize_LT."Gradin Size Run" + ',' + Format(i) + ',' + Format(RecRef_LRR.Field(FieldIndex_L))
            else
                Name[i] := ' ';
        end;
        // ...beterna FD 26.06.17
    end;

    [Scope('OnPrem')]
    procedure FieldEditable(LP_AdmeasurementTemplateLine: Record "BET FN Admeasurement Tmplt Ln"; L_CurrFieldNo: Integer): Boolean
    var
        LT_SizesAssigned: Record "BET FN Sizes Assigned";
        L_RecRef: RecordRef;
        L_FieldRef: FieldRef;
        L_Value: Code[10];
    begin
        if (LP_AdmeasurementTemplateLine."Gradin Size Run" = '') or
         (LP_AdmeasurementTemplateLine."Gradin Reference Size" = '')
        then
            exit(true);

        LP_AdmeasurementTemplateLine.SetRecFilter();
        Clear(L_RecRef);
        L_RecRef.GetTable(LP_AdmeasurementTemplateLine);
        L_FieldRef := L_RecRef.Field(301);
        L_Value := L_Fieldref.Value();

        LT_SizesAssigned.Reset();
        LT_SizesAssigned.SetCurrentKey("Size Run", Sequence);
        LT_SizesAssigned.SetRange("Size Run", LP_AdmeasurementTemplateLine."Gradin Size Run");
        LT_SizesAssigned.Find('-');
        if L_CurrFieldNo - 100 > 0 then
            LT_SizesAssigned.Next((L_CurrFieldNo - 100));
        if L_Value = LT_SizesAssigned.Size then
            exit(false)
        else
            exit(true);
        exit(true);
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
}

//#pragma implicitwith restore

