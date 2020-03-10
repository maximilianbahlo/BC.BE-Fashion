page 5232625 "Price Management Matrix"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Price Management Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Matrix Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(Control5079225)
            {
                ShowCaption = false;
                field("Item No."; PriceManagementLine_GT."Item No.")
                {
                    Caption = 'Item No.';
                    Editable = false;
                }
            }
            repeater(Control5079223)
            {
                Editable = Editable2_G;
                FreezeColumn = Price;
                ShowCaption = false;
                field(Description; Description)
                {
                    Editable = false;
                    StyleExpr = StyleVar_G;
                }
                field("Description 2"; "Description 2")
                {
                    Caption = 'Size Run';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Price; Price)
                {
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.UpdateSizePricesFromColourPrice(Rec);
                        if xRec.Price <> Price then
                            "Line Modified" := true;
                    end;
                }
                field("Field 1"; "Field 1")
                {
                    CaptionClass = SizeCaption_G[1];
                    Editable = Field1Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 1", false);
                        if xRec."Field 1" <> "Field 1" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 2"; "Field 2")
                {
                    CaptionClass = SizeCaption_G[2];
                    Editable = Field2Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 2", false);
                        if xRec."Field 2" <> "Field 2" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 3"; "Field 3")
                {
                    CaptionClass = SizeCaption_G[3];
                    Editable = Field3Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 3", false);
                        if xRec."Field 3" <> "Field 3" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 4"; "Field 4")
                {
                    CaptionClass = SizeCaption_G[4];
                    Editable = Field4Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 4", false);
                        if xRec."Field 4" <> "Field 4" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 5"; "Field 5")
                {
                    CaptionClass = SizeCaption_G[5];
                    Editable = Field5Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 5", false);
                        if xRec."Field 5" <> "Field 5" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 6"; "Field 6")
                {
                    CaptionClass = SizeCaption_G[6];
                    Editable = Field6Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 6", false);
                        if xRec."Field 6" <> "Field 6" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 7"; "Field 7")
                {
                    CaptionClass = SizeCaption_G[7];
                    Editable = Field7Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 7", false);
                        if xRec."Field 7" <> "Field 7" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 8"; "Field 8")
                {
                    CaptionClass = SizeCaption_G[8];
                    Editable = Field8Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 8", false);
                        if xRec."Field 8" <> "Field 8" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 9"; "Field 9")
                {
                    CaptionClass = SizeCaption_G[9];
                    Editable = Field9Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 9", false);
                        if xRec."Field 9" <> "Field 9" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 10"; "Field 10")
                {
                    CaptionClass = SizeCaption_G[10];
                    Editable = Field10Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 10", false);
                        if xRec."Field 10" <> "Field 10" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 11"; "Field 11")
                {
                    CaptionClass = SizeCaption_G[11];
                    Editable = Field11Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 11", false);
                        if xRec."Field 11" <> "Field 11" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 12"; "Field 12")
                {
                    CaptionClass = SizeCaption_G[12];
                    Editable = Field12Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 12", false);
                        if xRec."Field 12" <> "Field 12" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 13"; "Field 13")
                {
                    CaptionClass = SizeCaption_G[13];
                    Editable = Field13Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 13", false);
                        if xRec."Field 13" <> "Field 13" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 14"; "Field 14")
                {
                    CaptionClass = SizeCaption_G[14];
                    Editable = Field14Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 14", false);
                        if xRec."Field 14" <> "Field 14" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 15"; "Field 15")
                {
                    CaptionClass = SizeCaption_G[15];
                    Editable = Field15Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 15", false);
                        if xRec."Field 15" <> "Field 15" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 16"; "Field 16")
                {
                    CaptionClass = SizeCaption_G[16];
                    Editable = Field16Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 16", false);
                        if xRec."Field 16" <> "Field 16" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 17"; "Field 17")
                {
                    CaptionClass = SizeCaption_G[17];
                    Editable = Field17Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 17", false);
                        if xRec."Field 17" <> "Field 17" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 18"; "Field 18")
                {
                    CaptionClass = SizeCaption_G[18];
                    Editable = Field18Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 18", false);
                        if xRec."Field 18" <> "Field 18" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 19"; "Field 19")
                {
                    CaptionClass = SizeCaption_G[19];
                    Editable = Field19Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 19", false);
                        if xRec."Field 19" <> "Field 19" then
                            "Line Modified" := true;
                    end;
                }
                field("Field 20"; "Field 20")
                {
                    CaptionClass = SizeCaption_G[20];
                    Editable = Field20Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue("Field 20", false);
                        if xRec."Field 20" <> "Field 20" then
                            "Line Modified" := true;
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unction")
            {
                Caption = 'F&unction';
                action("Disband Price Matrix")
                {
                    Caption = 'Disband Matrix';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+W';

                    trigger OnAction()
                    var
                        GrossSalesPriceRedMgt_LC: Codeunit "Price Management Mgt.";
                    begin
                        Clear(GrossSalesPriceRedMgt_LC);
                        GrossSalesPriceRedMgt_LC.DisbandPriceMatrixIntoDetLine(Rec, PriceManagementLine_GT);

                        CurrPage.Close();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowCaption();
    end;

    trigger OnAfterGetRecord()
    begin
        Editable2_G := ("Source Subtype" = 1) and (PriceManagement_GT.Status = PriceManagement_GT.Status::Open);

        SetStyleExpr();
    end;

    trigger OnOpenPage()
    begin
        ShowCaption();
    end;

    var
        PriceManagement_GT: Record "Price Management";
        PriceManagementLine_GT: Record "Price Management Line";
        MatrixMgt_GC: Codeunit "Matrix Mgt.";
        PriceManagementMgt_GC: Codeunit "Price Management Mgt.";
        SizeCaption_G: array[20] of Text;
        ColourCaption_G: Text;
        [InDataSet]
        StyleVar_G: Text;
        PriceStyle_G: Text;
        Editable2_G: Boolean;
        Field1Edtiable: Boolean;
        Field2Edtiable: Boolean;
        Field3Edtiable: Boolean;
        Field4Edtiable: Boolean;
        Field5Edtiable: Boolean;
        Field6Edtiable: Boolean;
        Field7Edtiable: Boolean;
        Field8Edtiable: Boolean;
        Field9Edtiable: Boolean;
        Field10Edtiable: Boolean;
        Field11Edtiable: Boolean;
        Field12Edtiable: Boolean;
        Field13Edtiable: Boolean;
        Field14Edtiable: Boolean;
        Field15Edtiable: Boolean;
        Field16Edtiable: Boolean;
        Field17Edtiable: Boolean;
        Field18Edtiable: Boolean;
        Field19Edtiable: Boolean;
        Field20Edtiable: Boolean;

    [Scope('OnPrem')]
    procedure CallCalcFunction(PriceMgtLine_PT: Record "Price Management Line")
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        NoDetailLinesErr: Label 'There are no detail lines for Document %1, Line No. %2.', Comment = '%1, %2';
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceMgtLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceMgtLine_PT."Line No.");
        if not PriceMgtDetailLine_LT.IsEmpty() then begin
            PriceManagementLine_GT := PriceMgtLine_PT;
            PriceManagement_GT.Get(PriceManagementLine_GT."Document No.");
            Clear(PriceManagementMgt_GC);
            PriceManagementMgt_GC.CalcPriceMatrix(PriceMgtLine_PT, Rec);
            Reset();
            FindSet();
        end else
            Error(StrSubstNo(NoDetailLinesErr, PriceMgtLine_PT."Document No.", PriceMgtLine_PT."Line No."));
    end;

    [Scope('OnPrem')]
    procedure ShowCaption()
    var
        SizesAssigned_LT: Record "Sizes Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        FieldNo_L: Integer;
        Counter_L: Integer;
        ColourTxt: Label 'Colour';
    begin
        Clear(SizeCaption_G);
        Clear(PriceManagementMgt_GC);
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", "Size Run");
        if SizesAssigned_LT.FindSet() then begin
            Clear(RecRef_LTR);
            Clear(FieldRef_L);
            Clear(Counter_L);
            FieldNo_L := FieldNo("Field 1");
            Counter_L := 1;
            repeat
                SizeCaption_G[Counter_L] := '11,' + '' + ',' + '1' + ',' + SizesAssigned_LT.Size;
                if "Source Subtype" = "Source Subtype"::"1" then   // neue Preiszeile
                    SetEditable(Counter_L, PriceManagementMgt_GC.CheckIfOldPriceExist(Rec, FieldNo_L));
                Counter_L := Counter_L + 1;
                FieldNo_L := FieldNo_L + 1;
            until SizesAssigned_LT.Next() = 0;

            for FieldNo_L := (FieldNo("Field 1") + Counter_L) to (FieldNo("Field 20") + 1) do begin
                SizeCaption_G[Counter_L] := '11,' + '' + ',' + '1' + ',' + ' ';
                SetEditable(Counter_L, false);
                Counter_L := Counter_L + 1;
            end;
        end;

        ColourCaption_G := '11,' + '' + ',' + '1' + ',' + ColourTxt;
    end;

    [Scope('OnPrem')]
    procedure SetEditable(Counter_P: Integer; SetEditable_P: Boolean)
    begin
        case Counter_P of
            1:
                Field1Edtiable := SetEditable_P;
            2:
                Field2Edtiable := SetEditable_P;
            3:
                Field3Edtiable := SetEditable_P;
            4:
                Field4Edtiable := SetEditable_P;
            5:
                Field5Edtiable := SetEditable_P;
            6:
                Field6Edtiable := SetEditable_P;
            7:
                Field7Edtiable := SetEditable_P;
            8:
                Field8Edtiable := SetEditable_P;
            9:
                Field9Edtiable := SetEditable_P;
            10:
                Field10Edtiable := SetEditable_P;
            11:
                Field11Edtiable := SetEditable_P;
            12:
                Field12Edtiable := SetEditable_P;
            13:
                Field13Edtiable := SetEditable_P;
            14:
                Field14Edtiable := SetEditable_P;
            15:
                Field15Edtiable := SetEditable_P;
            16:
                Field16Edtiable := SetEditable_P;
            17:
                Field17Edtiable := SetEditable_P;
            18:
                Field18Edtiable := SetEditable_P;
            19:
                Field19Edtiable := SetEditable_P;
            20:
                Field20Edtiable := SetEditable_P;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetStyleExpr()
    begin
        case "Source Subtype" of
            0:  // alte Preiszeile
                begin
                    StyleVar_G := 'Attention';
                    PriceStyle_G := 'Strong';
                end;
            1:  // neue Preiszeile
                begin
                    StyleVar_G := 'favorable';
                    PriceStyle_G := 'Standard';
                end;
            2:  // Colour Header
                begin
                    StyleVar_G := 'Strong';
                    PriceStyle_G := 'Standard';
                end;
            else begin
                    StyleVar_G := 'Standard';
                    PriceStyle_G := 'Standard';
                end;
        end;
    end;
}

