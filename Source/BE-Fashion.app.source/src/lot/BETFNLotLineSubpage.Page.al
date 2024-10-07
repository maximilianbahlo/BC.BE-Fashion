/// <summary>
/// [lot]
/// Modules: 
/// </summary>
page 5079212 "BET FN Lot Line Subpage"
{
    // BEDAV USC 05.06.14: komplett überarbeitet
    // BEDAV THK 14.04.16 - Darstellung nur noch temporär
    //                       - div. Felder nicht mehr editierbar
    //                       - Zeilen nur noch modifizierbar
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell -> Tab. "Lot Line" nur noch temporär
    // BEDAV DAN 21.10.16 Neue Farbe zufügen in existierendes Lot

    Caption = 'Lot Line';
    DataCaptionFields = "Item No.", "Lot Code";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Lot Line";
    SourceTableTemporary = true;
    SourceTableView = sorting("Item No.", "Lot Code", "Line No.")
                      where("Line Type" = filter(<> Size));
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Text; Rec.Text)
                {
                    ToolTip = 'Specifies the Text.';
                    Editable = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ToolTip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 1"));
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ToolTip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 2"));
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ToolTip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 3"));
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ToolTip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 4"));
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ToolTip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 5"));
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ToolTip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 6"));
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ToolTip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 7"));
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ToolTip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 8"));
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ToolTip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 9"));
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ToolTip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 10"));
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ToolTip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 11"));
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ToolTip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 12"));
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ToolTip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 13"));
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ToolTip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 14"));
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ToolTip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 15"));
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ToolTip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 16"));
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ToolTip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 17"));
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ToolTip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 18"));
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ToolTip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 19"));
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ToolTip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable;
                    Style = Strong;
                    StyleExpr = FieldEmphasize;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 20"));
                    end;
                }
                field("Total Quantity (Colour,Base)"; Rec."Total Quantity (Colour,Base)")
                {
                    ToolTip = 'Specifies the Total Quantity (Colour,Base).';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowSize(TempBETFNLotLine);
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        FieldOnFormat();
    end;

    trigger OnInit()
    begin
        Field1Editable := true;
        Field2Editable := true;
        Field3Editable := true;
        Field4Editable := true;
        Field5Editable := true;
        Field6Editable := true;
        Field7Editable := true;
        Field8Editable := true;
        Field9Editable := true;
        Field10Editable := true;
        Field11Editable := true;
        Field12Editable := true;
        Field13Editable := true;
        Field14Editable := true;
        Field15Editable := true;
        Field16Editable := true;
        Field17Editable := true;
        Field18Editable := true;
        Field19Editable := true;
        Field20Editable := true;
    end;

    var
        TempBETFNLotLine: Record "BET FN Lot Line" temporary;
        Field1Editable: Boolean;
        Field2Editable: Boolean;
        Field3Editable: Boolean;
        Field4Editable: Boolean;
        Field5Editable: Boolean;
        Field6Editable: Boolean;
        Field7Editable: Boolean;
        Field8Editable: Boolean;
        Field9Editable: Boolean;
        Field10Editable: Boolean;
        Field11Editable: Boolean;
        Field12Editable: Boolean;
        Field13Editable: Boolean;
        Field14Editable: Boolean;
        Field15Editable: Boolean;
        Field16Editable: Boolean;
        Field17Editable: Boolean;
        Field18Editable: Boolean;
        Field19Editable: Boolean;
        Field20Editable: Boolean;
        FieldEmphasize: Boolean;
        SizeCaption: array[30] of Code[30];

    procedure ShowSize(SizeRunLine_PT: Record "BET FN Lot Line")
    begin
        Clear(SizeCaption);
        SizeCaption[1] := SizeRunLine_PT."Field 1";
        SizeCaption[2] := SizeRunLine_PT."Field 2";
        SizeCaption[3] := SizeRunLine_PT."Field 3";
        SizeCaption[4] := SizeRunLine_PT."Field 4";
        SizeCaption[5] := SizeRunLine_PT."Field 5";
        SizeCaption[6] := SizeRunLine_PT."Field 6";
        SizeCaption[7] := SizeRunLine_PT."Field 7";
        SizeCaption[8] := SizeRunLine_PT."Field 8";
        SizeCaption[9] := SizeRunLine_PT."Field 9";
        SizeCaption[10] := SizeRunLine_PT."Field 10";
        SizeCaption[11] := SizeRunLine_PT."Field 11";
        SizeCaption[12] := SizeRunLine_PT."Field 12";
        SizeCaption[13] := SizeRunLine_PT."Field 13";
        SizeCaption[14] := SizeRunLine_PT."Field 14";
        SizeCaption[15] := SizeRunLine_PT."Field 15";
        SizeCaption[16] := SizeRunLine_PT."Field 16";
        SizeCaption[17] := SizeRunLine_PT."Field 17";
        SizeCaption[18] := SizeRunLine_PT."Field 18";
        SizeCaption[19] := SizeRunLine_PT."Field 19";
        SizeCaption[20] := SizeRunLine_PT."Field 20";
    end;

    procedure CheckVariantExists(LotLine_PT: Record "BET FN Lot Line"; FieldNo_P: Integer) ItemVarFound: Boolean
    var
        ItemVariant: Record "Item Variant";
        LotSizeLineRecordRef: RecordRef;
        LotSizeLineFieldRef: FieldRef;
        SizeCode: Code[10];
    begin
        ItemVarFound := false;
        if LotLine_PT."Line Type" = LotLine_PT."Line Type"::Colour then begin
            LotSizeLineRecordRef.GetTable(TempBETFNLotLine);
            LotSizeLineFieldRef := LotSizeLineRecordRef.Field(FieldNo_P);
            SizeCode := Format(LotSizeLineFieldRef.Value());

            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");

            ItemVariant.SetRange("Item No.", LotLine_PT."Item No.");
            ItemVariant.SetRange("BET FN Size Run", LotLine_PT."Size Run");
            ItemVariant.SetRange("BET FN Colour", LotLine_PT.Colour);
            ItemVariant.SetRange("BET FN Size", SizeCode);
            ItemVarFound := not ItemVariant.IsEmpty();
        end;
    end;

    local procedure SetFieldsEditable()
    begin
        if CheckVariantExists(Rec, Rec.FieldNo("Field 1")) then
            Field1Editable := true
        else
            Field1Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 2")) then
            Field2Editable := true
        else
            Field2Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 3")) then
            Field3Editable := true
        else
            Field3Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 4")) then
            Field4Editable := true
        else
            Field4Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 5")) then
            Field5Editable := true
        else
            Field5Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 6")) then
            Field6Editable := true
        else
            Field6Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 7")) then
            Field7Editable := true
        else
            Field7Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 8")) then
            Field8Editable := true
        else
            Field8Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 9")) then
            Field9Editable := true
        else
            Field9Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 10")) then
            Field10Editable := true
        else
            Field10Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 11")) then
            Field11Editable := true
        else
            Field11Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 12")) then
            Field12Editable := true
        else
            Field12Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 13")) then
            Field13Editable := true
        else
            Field13Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 14")) then
            Field14Editable := true
        else
            Field14Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 15")) then
            Field15Editable := true
        else
            Field15Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 16")) then
            Field16Editable := true
        else
            Field16Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 17")) then
            Field17Editable := true
        else
            Field17Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 18")) then
            Field18Editable := true
        else
            Field18Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 19")) then
            Field19Editable := true
        else
            Field19Editable := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 20")) then
            Field20Editable := true
        else
            Field20Editable := false;
    end;

    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if SizeCaption[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption[FieldNo_P]);
    end;

    local procedure FieldOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            FieldEmphasize := true
        else
            FieldEmphasize := false;
    end;

    procedure CallTempLotMatrix(LotHeader_PT: Record "BET FN Lot Header"; AllColours_P: Boolean)
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNLotMgt: Codeunit "BET FN Lot Mgt";
        SizeRun: Code[10];
    begin
        if (LotHeader_PT."Item No." = '') or (LotHeader_PT."Lot Code" = '') then
            exit;

        if (LotHeader_PT."Size Run" = '') and (LotHeader_PT."Size Run Group" = '') then
            exit;

        if LotHeader_PT."Size Run" = '' then begin
            BETFNSizeRunsTotal.Reset();
            BETFNSizeRunsTotal.SetCurrentKey("Size Run Group", "Size Run Group Sequence");
            BETFNSizeRunsTotal.SetRange("Size Run Group", LotHeader_PT."Size Run Group");
            if not BETFNSizeRunsTotal.FindFirst() then
                exit
            else
                SizeRun := BETFNSizeRunsTotal.Code;
        end else
            SizeRun := LotHeader_PT."Size Run";

        TempBETFNLotLine.Reset();
        TempBETFNLotLine.DeleteAll();

        BETFNLotMgt.CreateTempLotLines(LotHeader_PT."Item No.", LotHeader_PT."Lot Code", Rec, SizeRun, TempBETFNLotLine, AllColours_P);

        Rec.Reset();
    end;

    local procedure ModifyLotLine(var LotLine_PT: Record "BET FN Lot Line"; FieldNo_P: Integer)
    var
        BETFNLotMgt: Codeunit "BET FN Lot Mgt";
    begin
        BETFNLotMgt.DisbandLotLine(LotLine_PT, TempBETFNLotLine, FieldNo_P);
    end;
}

