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
    SourceTableView = SORTING("Item No.", "Lot Code", "Line No.")
                      WHERE("Line Type" = FILTER(<> Size));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    Editable = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 1"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 2"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 3"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 4"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 5"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 6"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 7"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 8"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 9"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 10"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 11"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 12"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 13"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 14"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 15"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 16"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 17"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 18"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 19"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = false;
                    Width = 5;

                    trigger OnValidate()
                    begin
                        ModifyLotLine(Rec, Rec.FieldNo("Field 20"));  // BEDAV THK 14.04.16
                    end;
                }
                field("Total Quantity (Colour,Base)"; Rec."Total Quantity (Colour,Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity (Colour,Base).';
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
        ShowSize(TempLotSizeLine_GTT);
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        FieldOnFormat();
    end;

    trigger OnInit()
    begin
        Field1Editable_G := true;
        Field2Editable_G := true;
        Field3Editable_G := true;
        Field4Editable_G := true;
        Field5Editable_G := true;
        Field6Editable_G := true;
        Field7Editable_G := true;
        Field8Editable_G := true;
        Field9Editable_G := true;
        Field10Editable_G := true;
        Field11Editable_G := true;
        Field12Editable_G := true;
        Field13Editable_G := true;
        Field14Editable_G := true;
        Field15Editable_G := true;
        Field16Editable_G := true;
        Field17Editable_G := true;
        Field18Editable_G := true;
        Field19Editable_G := true;
        Field20Editable_G := true;
    end;

    var
        TempLotSizeLine_GTT: Record "BET FN Lot Line" temporary;
        SizeCaption_G: array[30] of Code[30];
        [InDataSet]
        FieldEmphasize_G: Boolean;
        [InDataSet]
        Field1Editable_G: Boolean;
        [InDataSet]
        Field2Editable_G: Boolean;
        [InDataSet]
        Field3Editable_G: Boolean;
        [InDataSet]
        Field4Editable_G: Boolean;
        [InDataSet]
        Field5Editable_G: Boolean;
        [InDataSet]
        Field6Editable_G: Boolean;
        [InDataSet]
        Field7Editable_G: Boolean;
        [InDataSet]
        Field8Editable_G: Boolean;
        [InDataSet]
        Field9Editable_G: Boolean;
        [InDataSet]
        Field10Editable_G: Boolean;
        [InDataSet]
        Field11Editable_G: Boolean;
        [InDataSet]
        Field12Editable_G: Boolean;
        [InDataSet]
        Field13Editable_G: Boolean;
        [InDataSet]
        Field14Editable_G: Boolean;
        [InDataSet]
        Field15Editable_G: Boolean;
        [InDataSet]
        Field16Editable_G: Boolean;
        [InDataSet]
        Field17Editable_G: Boolean;
        [InDataSet]
        Field18Editable_G: Boolean;
        [InDataSet]
        Field19Editable_G: Boolean;
        [InDataSet]
        Field20Editable_G: Boolean;

    [Scope('OnPrem')]
    procedure ShowSize(SizeRunLine_PT: Record "BET FN Lot Line")
    begin
        Clear(SizeCaption_G);
        SizeCaption_G[1] := SizeRunLine_PT."Field 1";
        SizeCaption_G[2] := SizeRunLine_PT."Field 2";
        SizeCaption_G[3] := SizeRunLine_PT."Field 3";
        SizeCaption_G[4] := SizeRunLine_PT."Field 4";
        SizeCaption_G[5] := SizeRunLine_PT."Field 5";
        SizeCaption_G[6] := SizeRunLine_PT."Field 6";
        SizeCaption_G[7] := SizeRunLine_PT."Field 7";
        SizeCaption_G[8] := SizeRunLine_PT."Field 8";
        SizeCaption_G[9] := SizeRunLine_PT."Field 9";
        SizeCaption_G[10] := SizeRunLine_PT."Field 10";
        SizeCaption_G[11] := SizeRunLine_PT."Field 11";
        SizeCaption_G[12] := SizeRunLine_PT."Field 12";
        SizeCaption_G[13] := SizeRunLine_PT."Field 13";
        SizeCaption_G[14] := SizeRunLine_PT."Field 14";
        SizeCaption_G[15] := SizeRunLine_PT."Field 15";
        SizeCaption_G[16] := SizeRunLine_PT."Field 16";
        SizeCaption_G[17] := SizeRunLine_PT."Field 17";
        SizeCaption_G[18] := SizeRunLine_PT."Field 18";
        SizeCaption_G[19] := SizeRunLine_PT."Field 19";
        SizeCaption_G[20] := SizeRunLine_PT."Field 20";
    end;

    [Scope('OnPrem')]
    procedure CheckVariantExists(LotLine_PT: Record "BET FN Lot Line"; FieldNo_P: Integer) ItemVarFound: Boolean
    var
        ItemVar_LT: Record "Item Variant";
        LotSizeLineRef_LTR: RecordRef;
        LotSizeLineFieldRef_L: FieldRef;
        SizeCode_L: Code[10];
    begin
        ItemVarFound := false;
        if LotLine_PT."Line Type" = LotLine_PT."Line Type"::Colour then begin
            LotSizeLineRef_LTR.GetTable(TempLotSizeLine_GTT);
            LotSizeLineFieldRef_L := LotSizeLineRef_LTR.Field(FieldNo_P);
            SizeCode_L := Format(LotSizeLineFieldRef_L.Value());

            ItemVar_LT.Reset();
            ItemVar_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");

            ItemVar_LT.SetRange("Item No.", LotLine_PT."Item No.");
            ItemVar_LT.SetRange("BET FN Size Run", LotLine_PT."Size Run");
            ItemVar_LT.SetRange("BET FN Colour", LotLine_PT.Colour);
            ItemVar_LT.SetRange("BET FN Size", SizeCode_L);
            ItemVarFound := not ItemVar_LT.IsEmpty();
        end;
    end;

    local procedure SetFieldsEditable()
    begin
        if CheckVariantExists(Rec, Rec.FieldNo("Field 1")) then
            Field1Editable_G := true
        else
            Field1Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 2")) then
            Field2Editable_G := true
        else
            Field2Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 3")) then
            Field3Editable_G := true
        else
            Field3Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 4")) then
            Field4Editable_G := true
        else
            Field4Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 5")) then
            Field5Editable_G := true
        else
            Field5Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 6")) then
            Field6Editable_G := true
        else
            Field6Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 7")) then
            Field7Editable_G := true
        else
            Field7Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 8")) then
            Field8Editable_G := true
        else
            Field8Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 9")) then
            Field9Editable_G := true
        else
            Field9Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 10")) then
            Field10Editable_G := true
        else
            Field10Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 11")) then
            Field11Editable_G := true
        else
            Field11Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 12")) then
            Field12Editable_G := true
        else
            Field12Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 13")) then
            Field13Editable_G := true
        else
            Field13Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 14")) then
            Field14Editable_G := true
        else
            Field14Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 15")) then
            Field15Editable_G := true
        else
            Field15Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 16")) then
            Field16Editable_G := true
        else
            Field16Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 17")) then
            Field17Editable_G := true
        else
            Field17Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 18")) then
            Field18Editable_G := true
        else
            Field18Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 19")) then
            Field19Editable_G := true
        else
            Field19Editable_G := false;

        if CheckVariantExists(Rec, Rec.FieldNo("Field 20")) then
            Field20Editable_G := true
        else
            Field20Editable_G := false;
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text[30]
    begin
        if SizeCaption_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaption_G[FieldNo_P]);
    end;

    local procedure FieldOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            FieldEmphasize_G := true
        else
            FieldEmphasize_G := false;
    end;

    [Scope('OnPrem')]
    procedure CallTempLotMatrix(LotHeader_PT: Record "BET FN Lot Header"; AllColours_P: Boolean)
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        LotMgt_LC: Codeunit "BET FN Lot Mgt";
        SizeRun_L: Code[10];
    begin
        // BEDAV THK 14.04.16
        if (LotHeader_PT."Item No." = '') or (LotHeader_PT."Lot Code" = '') then
            exit;

        if (LotHeader_PT."Size Run" = '') and (LotHeader_PT."Size Run Group" = '') then
            exit;

        if LotHeader_PT."Size Run" = '' then begin
            SizeRunsTotal_LT.Reset();
            SizeRunsTotal_LT.SetCurrentKey("Size Run Group", "Size Run Group Sequence");
            SizeRunsTotal_LT.SetRange("Size Run Group", LotHeader_PT."Size Run Group");
            if not SizeRunsTotal_LT.FindFirst() then
                exit
            else
                SizeRun_L := SizeRunsTotal_LT.Code;
        end else
            SizeRun_L := LotHeader_PT."Size Run";

        TempLotSizeLine_GTT.Reset();
        TempLotSizeLine_GTT.DeleteAll();

        //BEDAV DAN 21.10.16..
        //LotMgt_LC.CreateTempLotLines(LotHeader_PT."Item No.",LotHeader_PT."Lot Code",Rec,SizeRun_L,LotSizeLine_GTT);
        LotMgt_LC.CreateTempLotLines(LotHeader_PT."Item No.", LotHeader_PT."Lot Code", Rec, SizeRun_L, TempLotSizeLine_GTT, AllColours_P);
        //..BEDAV DAN 21.10.16

        Rec.Reset();
    end;

    local procedure ModifyLotLine(var LotLine_PT: Record "BET FN Lot Line"; FieldNo_P: Integer)
    var
        LotMgt_LC: Codeunit "BET FN Lot Mgt";
    begin
        // BEDAV THK 14.04.16
        LotMgt_LC.DisbandLotLine(LotLine_PT, TempLotSizeLine_GTT, FieldNo_P);
    end;
}

