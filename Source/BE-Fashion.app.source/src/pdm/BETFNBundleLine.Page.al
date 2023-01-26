/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
page 5079218 "BET FN Bundle Line"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Bundle Line';
    PageType = Worksheet;
    SourceTable = "BET FN Bundle Line";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Quantity per Lot"; Rec."Quantity per Lot")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity per Lot.';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
            }
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = "Item No.Editable";
                }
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

                    trigger OnValidate()
                    begin
                        ColourOnAfterValidate();
                    end;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';

                    trigger OnValidate()
                    begin
                        SizeRunOnAfterValidate();
                    end;
                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                }
                field("Qty. per Lot Colour"; Rec."Qty. per Lot Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity per Lot Colour.';
                    BlankZero = true;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = SizeCaption[1];
                    Editable = "Field 1Editable";
                    Style = Strong;
                    StyleExpr = "Field 1Emphasize";

                    trigger OnValidate()
                    begin
                        Field1OnAfterValidate();
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = SizeCaption[2];
                    Editable = "Field 2Editable";
                    Style = Strong;
                    StyleExpr = "Field 2Emphasize";

                    trigger OnValidate()
                    begin
                        Field2OnAfterValidate();
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = SizeCaption[3];
                    Editable = "Field 3Editable";
                    Style = Strong;
                    StyleExpr = "Field 3Emphasize";

                    trigger OnValidate()
                    begin
                        Field3OnAfterValidate();
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = SizeCaption[4];
                    Editable = "Field 4Editable";
                    Style = Strong;
                    StyleExpr = "Field 4Emphasize";

                    trigger OnValidate()
                    begin
                        Field4OnAfterValidate();
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = SizeCaption[5];
                    Editable = "Field 5Editable";
                    Style = Strong;
                    StyleExpr = "Field 5Emphasize";

                    trigger OnValidate()
                    begin
                        Field5OnAfterValidate();
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = SizeCaption[6];
                    Editable = "Field 6Editable";
                    Style = Strong;
                    StyleExpr = "Field 6Emphasize";

                    trigger OnValidate()
                    begin
                        Field6OnAfterValidate();
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = SizeCaption[7];
                    Editable = "Field 7Editable";
                    Style = Strong;
                    StyleExpr = "Field 7Emphasize";

                    trigger OnValidate()
                    begin
                        Field7OnAfterValidate();
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = SizeCaption[8];
                    Editable = "Field 8Editable";
                    Style = Strong;
                    StyleExpr = "Field 8Emphasize";

                    trigger OnValidate()
                    begin
                        Field8OnAfterValidate();
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = SizeCaption[9];
                    Editable = "Field 9Editable";
                    Style = Strong;
                    StyleExpr = "Field 9Emphasize";

                    trigger OnValidate()
                    begin
                        Field9OnAfterValidate();
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = SizeCaption[10];
                    Editable = "Field 10Editable";
                    Style = Strong;
                    StyleExpr = "Field 10Emphasize";

                    trigger OnValidate()
                    begin
                        Field10OnAfterValidate();
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = SizeCaption[11];
                    Style = Strong;
                    StyleExpr = "Field 11Emphasize";
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = SizeCaption[12];
                    Style = Strong;
                    StyleExpr = "Field 12Emphasize";
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = SizeCaption[13];
                    Style = Strong;
                    StyleExpr = "Field 13Emphasize";
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = SizeCaption[14];
                    Style = Strong;
                    StyleExpr = "Field 14Emphasize";

                    trigger OnValidate()
                    begin
                        Field14OnAfterValidate();
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = SizeCaption[15];
                    Style = Strong;
                    StyleExpr = "Field 15Emphasize";

                    trigger OnValidate()
                    begin
                        Field15OnAfterValidate();
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = SizeCaption[16];
                    Style = Strong;
                    StyleExpr = "Field 16Emphasize";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Field16OnAfterValidate();
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = SizeCaption[17];
                    Style = Strong;
                    StyleExpr = "Field 17Emphasize";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Field17OnAfterValidate();
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = SizeCaption[18];
                    Style = Strong;
                    StyleExpr = "Field 18Emphasize";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Field18OnAfterValidate();
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = SizeCaption[19];
                    Style = Strong;
                    StyleExpr = "Field 19Emphasize";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Field19OnAfterValidate();
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = SizeCaption[18];
                    Style = Strong;
                    StyleExpr = "Field 20Emphasize";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Field20OnAfterValidate();
                    end;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Re&lease")
                {
                    ApplicationArea = All;
                    Caption = 'Re&lease';
                    Tooltip = 'Re&lease';
                    Image = ReleaseDoc;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        Rec.TestField(Status, Rec.Status::Open);
                        Rec.CreateBOM(Rec);
                    end;
                }
                separator(Action1119402060)
                {
                }
                action("Re&set Status")
                {
                    ApplicationArea = All;
                    Caption = 'Re&set Status';
                    Tooltip = 'Re&set Status';
                    Image = ReOpen;

                    trigger OnAction()
                    begin
                        Rec.DeleteBOM(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Re&lease_Promoted"; "Re&lease")
                {
                }
                actionref("Re&set Status_Promoted"; "Re&set Status")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Quantity per Lot");
        CurrPage.Editable(Rec.Status = Rec.Status::Open);

        //if IsServiceTier then
        //    SetFieldsEditable();
        Field1OnFormat();
        Field2OnFormat();
        Field3OnFormat();
        Field4OnFormat();
        Field5OnFormat();
        Field6OnFormat();
        Field7OnFormat();
        Field8OnFormat();
        Field9OnFormat();
        Field10OnFormat();
        Field11OnFormat();
        Field12OnFormat();
        Field13OnFormat();
        Field14OnFormat();
        Field15OnFormat();
        Field16OnFormat();
        Field17OnFormat();
        Field18OnFormat();
        Field19OnFormat();
        Field20OnFormat();
    end;

    trigger OnInit()
    begin
        "Field 10Editable" := true;
        "Field 9Editable" := true;
        "Field 8Editable" := true;
        "Field 7Editable" := true;
        "Field 6Editable" := true;
        "Field 5Editable" := true;
        "Field 4Editable" := true;
        "Field 3Editable" := true;
        "Field 2Editable" := true;
        "Field 1Editable" := true;
        "Item No.Editable" := true;
    end;

    var
        SizeCaption: array[30] of Code[30];
        [InDataSet]
        "Item No.Editable": Boolean;
        [InDataSet]
        "Field 1Emphasize": Boolean;
        [InDataSet]
        "Field 2Emphasize": Boolean;
        [InDataSet]
        "Field 3Emphasize": Boolean;
        [InDataSet]
        "Field 4Emphasize": Boolean;
        [InDataSet]
        "Field 5Emphasize": Boolean;
        [InDataSet]
        "Field 6Emphasize": Boolean;
        [InDataSet]
        "Field 7Emphasize": Boolean;
        [InDataSet]
        "Field 8Emphasize": Boolean;
        [InDataSet]
        "Field 9Emphasize": Boolean;
        [InDataSet]
        "Field 10Emphasize": Boolean;
        [InDataSet]
        "Field 11Emphasize": Boolean;
        [InDataSet]
        "Field 12Emphasize": Boolean;
        [InDataSet]
        "Field 13Emphasize": Boolean;
        [InDataSet]
        "Field 14Emphasize": Boolean;
        [InDataSet]
        "Field 15Emphasize": Boolean;
        [InDataSet]
        "Field 16Emphasize": Boolean;
        [InDataSet]
        "Field 17Emphasize": Boolean;
        [InDataSet]
        "Field 18Emphasize": Boolean;
        [InDataSet]
        "Field 19Emphasize": Boolean;
        [InDataSet]
        "Field 20Emphasize": Boolean;
        [InDataSet]
        "Field 1Editable": Boolean;
        [InDataSet]
        "Field 2Editable": Boolean;
        [InDataSet]
        "Field 3Editable": Boolean;
        [InDataSet]
        "Field 4Editable": Boolean;
        [InDataSet]
        "Field 5Editable": Boolean;
        [InDataSet]
        "Field 6Editable": Boolean;
        [InDataSet]
        "Field 7Editable": Boolean;
        [InDataSet]
        "Field 8Editable": Boolean;
        [InDataSet]
        "Field 9Editable": Boolean;
        [InDataSet]
        "Field 10Editable": Boolean;

    procedure ShowSize(SizeRunLineLoc: Record "BET FN Bundle Line")
    begin
        Clear(SizeCaption);
        SizeCaption[1] := '11,' + SizeRunLineLoc."Size Run" + ',' + '1' + ',' + SizeRunLineLoc."Field 1";
        SizeCaption[2] := '11,' + SizeRunLineLoc."Size Run" + ',' + '2' + ',' + SizeRunLineLoc."Field 2";
        SizeCaption[3] := '11,' + SizeRunLineLoc."Size Run" + ',' + '3' + ',' + SizeRunLineLoc."Field 3";
        SizeCaption[4] := '11,' + SizeRunLineLoc."Size Run" + ',' + '4' + ',' + SizeRunLineLoc."Field 4";
        SizeCaption[5] := '11,' + SizeRunLineLoc."Size Run" + ',' + '5' + ',' + SizeRunLineLoc."Field 5";
        SizeCaption[6] := '11,' + SizeRunLineLoc."Size Run" + ',' + '6' + ',' + SizeRunLineLoc."Field 6";
        SizeCaption[7] := '11,' + SizeRunLineLoc."Size Run" + ',' + '7' + ',' + SizeRunLineLoc."Field 7";
        SizeCaption[8] := '11,' + SizeRunLineLoc."Size Run" + ',' + '8' + ',' + SizeRunLineLoc."Field 8";
        SizeCaption[9] := '11,' + SizeRunLineLoc."Size Run" + ',' + '9' + ',' + SizeRunLineLoc."Field 9";
        SizeCaption[10] := '11,' + SizeRunLineLoc."Size Run" + ',' + '10' + ',' + SizeRunLineLoc."Field 10";
        SizeCaption[11] := '11,' + SizeRunLineLoc."Size Run" + ',' + '11' + ',' + SizeRunLineLoc."Field 14";
        SizeCaption[12] := '11,' + SizeRunLineLoc."Size Run" + ',' + '12' + ',' + SizeRunLineLoc."Field 15";
        SizeCaption[13] := '11,' + SizeRunLineLoc."Size Run" + ',' + '13' + ',' + SizeRunLineLoc."Field 16";
        SizeCaption[14] := '11,' + SizeRunLineLoc."Size Run" + ',' + '14' + ',' + SizeRunLineLoc."Field 17";
        SizeCaption[15] := '11,' + SizeRunLineLoc."Size Run" + ',' + '15' + ',' + SizeRunLineLoc."Field 18";
        SizeCaption[16] := '11,' + SizeRunLineLoc."Size Run" + ',' + '16' + ',' + SizeRunLineLoc."Field 19";
        SizeCaption[17] := '11,' + SizeRunLineLoc."Size Run" + ',' + '17' + ',' + SizeRunLineLoc."Field 20";
        SizeCaption[18] := '11,' + SizeRunLineLoc."Size Run" + ',' + '18' + ',' + SizeRunLineLoc."Field 18";
        SizeCaption[19] := '11,' + SizeRunLineLoc."Size Run" + ',' + '19' + ',' + SizeRunLineLoc."Field 19";
        SizeCaption[20] := '11,' + SizeRunLineLoc."Size Run" + ',' + '20' + ',' + SizeRunLineLoc."Field 20";
    end;

    procedure CheckVariantExists(LotLineLoc: Record "BET FN Bundle Line"; FieldNoLoc: Integer) ItemVarFound: Boolean
    var
        ItemVar: Record "Item Variant";
        LotSizeLineLoc: Record "BET FN Bundle Line";
        LotSizeLineRef: RecordRef;
        LotSizeLineFieldRef: FieldRef;
        SizeCodeLoc: Code[10];
    begin
        ItemVarFound := false;
        if LotLineLoc."Line Type" = LotLineLoc."Line Type"::Colour then begin
            LotSizeLineLoc.Reset();
            LotSizeLineLoc.SetRange(LotSizeLineLoc."Item No.", LotLineLoc."Item No.");
            LotSizeLineLoc.SetRange(LotSizeLineLoc."Lot Code", LotLineLoc."Lot Code");
            LotSizeLineLoc.SetRange(LotSizeLineLoc."Line Type", LotSizeLineLoc."Line Type"::Size);
            LotSizeLineLoc.SetFilter(LotSizeLineLoc."Line No.", '<%1', LotLineLoc."Line No.");
            if LotSizeLineLoc.Find('+') then begin
                LotSizeLineRef.GetTable(LotSizeLineLoc);
                LotSizeLineFieldRef := LotSizeLineRef.Field(FieldNoLoc);
                SizeCodeLoc := Format(LotSizeLineFieldRef.Value());
                ItemVar.SetRange("Item No.", LotLineLoc."Item No.");
                ItemVar.SetRange("BET FN Size Run", LotLineLoc."Size Run");
                ItemVar.SetRange("BET FN Colour", LotLineLoc.Colour);
                ItemVar.SetRange("BET FN Size", SizeCodeLoc);
                if not ItemVar.IsEmpty() then
                    ItemVarFound := true
            end;
        end;
    end;

    local procedure SetFieldsEditable()
    begin
        if CheckVariantExists(Rec, Rec.FieldNo("Field 1")) then
            "Field 1Editable" := true
        else
            "Field 1Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 2")) then
            "Field 2Editable" := true
        else
            "Field 2Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 3")) then
            "Field 3Editable" := true
        else
            "Field 3Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 4")) then
            "Field 4Editable" := true
        else
            "Field 4Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 5")) then
            "Field 5Editable" := true
        else
            "Field 5Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 6")) then
            "Field 6Editable" := true
        else
            "Field 6Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 7")) then
            "Field 7Editable" := true
        else
            "Field 7Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 8")) then
            "Field 8Editable" := true
        else
            "Field 8Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 9")) then
            "Field 9Editable" := true
        else
            "Field 9Editable" := false;
        if CheckVariantExists(Rec, Rec.FieldNo("Field 10")) then
            "Field 10Editable" := true
        else
            "Field 10Editable" := false;
    end;

    local procedure ColourOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure SizeRunOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field1OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field2OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field3OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field4OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field5OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field6OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field7OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field8OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field9OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field10OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field14OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field15OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field16OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field17OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field18OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field19OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Field20OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure ItemNoOnBeforeInput()
    begin
        "Item No.Editable" := Rec."Line Type" = Rec."Line Type"::Colour;
    end;

    local procedure Field1OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 1Emphasize" := true;
        end;
    end;

    local procedure Field2OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 2Emphasize" := true;
        end;
    end;

    local procedure Field3OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 3Emphasize" := true;
        end;
    end;

    local procedure Field4OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 4Emphasize" := true;
        end;
    end;

    local procedure Field5OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 5Emphasize" := true;
        end;
    end;

    local procedure Field6OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 6Emphasize" := true;
        end;
    end;

    local procedure Field7OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 7Emphasize" := true;
        end;
    end;

    local procedure Field8OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 8Emphasize" := true;
        end;
    end;

    local procedure Field9OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 9Emphasize" := true;
        end;
    end;

    local procedure Field10OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 10Emphasize" := true;
        end;
    end;

    local procedure Field11OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 11Emphasize" := true;
        end;
    end;

    local procedure Field12OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 12Emphasize" := true;
        end;
    end;

    local procedure Field13OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 13Emphasize" := true;
        end;
    end;

    local procedure Field14OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 14Emphasize" := true;
        end;
    end;

    local procedure Field15OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 15Emphasize" := true;
        end;
    end;

    local procedure Field16OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 16Emphasize" := true;
        end;
    end;

    local procedure Field17OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 17Emphasize" := true;
        end;
    end;

    local procedure Field18OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 18Emphasize" := true;
        end;
    end;

    local procedure Field19OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 19Emphasize" := true;
        end;
    end;

    local procedure Field20OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then begin
            "Field 20Emphasize" := true;
        end;
    end;
}

