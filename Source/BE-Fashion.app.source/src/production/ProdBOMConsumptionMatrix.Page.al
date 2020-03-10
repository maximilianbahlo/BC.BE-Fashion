page 5079427 "Prod. BOM Consumption Matrix"
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell (ModelColour_G Code10 => Code35)
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "Field 1Editable" .. "Field 20Editable" -> Field1Editable_G .. Field20Editable_G

    Caption = 'Prod. BOM Consumption Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Production BOM Matrix Buffer";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Prod. BOM No."; ProdBOMNo_G)
                {
                    Caption = 'Prod. BOM';
                    Editable = false;
                }
                field("Model No."; ModelNo_G)
                {
                    Caption = 'Model No.';
                    Editable = false;
                }
                field("Model No.2"; ModelNo2_G)
                {
                    Caption = 'Model No. 2';
                    Editable = false;
                }
                field("Item_GT.Description"; Item_GT.Description)
                {
                    Caption = 'Modell Description';
                    Editable = false;
                }
                field("Model Colour"; ModelColour_G)
                {
                    Caption = 'Model Colour';
                    Editable = false;
                }
                field("Colour Description Col"; ColoursAssigned_GT."Colour Description")
                {
                    Caption = 'Colour Description';
                    Editable = false;
                }
            }
            repeater(Control5079233)
            {
                FreezeColumn = "Ingredient Unit of Measure";
                ShowCaption = false;
                field("Ingredient No."; "Ingredient No.")
                {
                    Editable = false;
                }
                field("Ingredient No. 2"; "Ingredient No. 2")
                {
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    AssistEdit = false;
                    Caption = 'Ingredient Description';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ingredient Size Run"; "Ingredient Size Run")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Ingredient Size"; "Ingredient Size")
                {
                    Editable = false;
                }
                field("Ingredient Colour"; "Ingredient Colour")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ingredient Unit of Measure"; "Ingredient Unit of Measure")
                {
                    Editable = false;
                }
                field("Line Type"; "Line Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Field 1"; "Field 1")
                {
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 1"), "Field 1");
                        ModifyTempRecord();
                    end;
                }
                field("Field 2"; "Field 2")
                {
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 2"), "Field 2");
                        ModifyTempRecord();
                    end;
                }
                field("Field 3"; "Field 3")
                {
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 3"), "Field 3");
                        ModifyTempRecord();
                    end;
                }
                field("Field 4"; "Field 4")
                {
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 4"), "Field 4");
                        ModifyTempRecord();
                    end;
                }
                field("Field 5"; "Field 5")
                {
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 5"), "Field 5");
                        ModifyTempRecord();
                    end;
                }
                field("Field 6"; "Field 6")
                {
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 6"), "Field 6");
                        ModifyTempRecord();
                    end;
                }
                field("Field 7"; "Field 7")
                {
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 7"), "Field 7");
                        ModifyTempRecord();
                    end;
                }
                field("Field 8"; "Field 8")
                {
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 8"), "Field 8");
                        ModifyTempRecord();
                    end;
                }
                field("Field 9"; "Field 9")
                {
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 9"), "Field 9");
                        ModifyTempRecord();
                    end;
                }
                field("Field 10"; "Field 10")
                {
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 10"), "Field 10");
                        ModifyTempRecord();
                    end;
                }
                field("Field 11"; "Field 11")
                {
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 11"), "Field 11");
                        ModifyTempRecord();
                    end;
                }
                field("Field 12"; "Field 12")
                {
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 12"), "Field 12");
                        ModifyTempRecord();
                    end;
                }
                field("Field 13"; "Field 13")
                {
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 13"), "Field 13");
                        ModifyTempRecord();
                    end;
                }
                field("Field 14"; "Field 14")
                {
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 14"), "Field 14");
                        ModifyTempRecord();
                    end;
                }
                field("Field 15"; "Field 15")
                {
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 15"), "Field 15");
                        ModifyTempRecord();
                    end;
                }
                field("Field 16"; "Field 16")
                {
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 16"), "Field 16");
                        ModifyTempRecord();
                    end;
                }
                field("Field 17"; "Field 17")
                {
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 17"), "Field 17");
                        ModifyTempRecord();
                    end;
                }
                field("Field 18"; "Field 18")
                {
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 18"), "Field 18");
                        ModifyTempRecord();
                    end;
                }
                field("Field 19"; "Field 19")
                {
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 19"), "Field 19");
                        ModifyTempRecord();
                    end;
                }
                field("Field 20"; "Field 20")
                {
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MarixConsumptionInsertConsumpt(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 20"), "Field 20");
                        ModifyTempRecord();
                    end;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079202; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Model No.");
                SubPageView = SORTING("No.");
            }
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("F&unction")
            {
                Caption = 'F&unction';
                action("&Inititialize Qty. from Prod. BOM Base")
                {
                    Caption = '&Inititialize Qty. from Prod. BOM Base';
                    Image = ResetStatus;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        TransferValuesFromBasisQst: Label 'Existing Values will be deleted. Do want to transfer the values from basis?';
                    begin
                        if not Confirm(TransferValuesFromBasisQst) then
                            exit;

                        ProdBOMMatrix_GC.InitConsumptionFromBaseBOM(ProdBOMNo_G, ModelNo_G, ModelColour_G);

                        ProdBOMMatrixSizeTmp_GT.DeleteAll();
                        ProdBOMMatrix_GC.CreateMatrixConsumption(ProdBOMNo_G, Item_GT, ModelColour_G, ProdBOMMatrixSizeTmp_GT);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateSizeCaptions(SizeCaptions_G, ProdBOMMatrixSizeTmp_GT);
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        FieldsOnFormat();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        ProdBOMMatrixSizeTmp_GT.Copy(Rec);
        Found_L := ProdBOMMatrixSizeTmp_GT.Find(Which);
        Rec := ProdBOMMatrixSizeTmp_GT;
        exit(Found_L);
    end;

    trigger OnInit()
    begin
        Field20Editable_G := true;
        Field19Editable_G := true;
        Field18Editable_G := true;
        Field17Editable_G := true;
        Field16Editable_G := true;
        Field15Editable_G := true;
        Field14Editable_G := true;
        Field13Editable_G := true;
        Field12Editable_G := true;
        Field11Editable_G := true;
        Field10Editable_G := true;
        Field9Editable_G := true;
        Field8Editable_G := true;
        Field7Editable_G := true;
        Field6Editable_G := true;
        Field5Editable_G := true;
        Field4Editable_G := true;
        Field3Editable_G := true;
        Field2Editable_G := true;
        Field1Editable_G := true;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ModifyTempRecord();
        exit(false);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        ProdBOMMatrixSizeTmp_GT.Copy(Rec);
        ResultSteps_L := ProdBOMMatrixSizeTmp_GT.Next(Steps);
        Rec := ProdBOMMatrixSizeTmp_GT;
        exit(ResultSteps_L);
    end;

    trigger OnOpenPage()
    begin
        if not Item_GT.Get(ModelNo_G) then
            Clear(Item_GT);
        if not ColoursAssigned_GT.Get(ModelNo_G, ModelColour_G) then
            Clear(ColoursAssigned_GT);
        ProdBOMMatrix_GC.CreateMatrixConsumption(ProdBOMNo_G, Item_GT, ModelColour_G, ProdBOMMatrixSizeTmp_GT);

        ModelNo2_G := Item_GT."No. 2";
    end;

    var
        Item_GT: Record Item;
        ColoursAssigned_GT: Record "Colours Assigned";
        ProdBOMMatrixSizeTmp_GT: Record "Production BOM Matrix Buffer" temporary;
        ProdBOMMatrix_GC: Codeunit "Production BOM Mgt.";
        ProdBOMNo_G: Code[20];
        ModelNo_G: Code[20];
        ModelNo2_G: Code[20];
        ModelColour_G: Code[35];
        SizeCaptions_G: array[20] of Code[30];
        [InDataSet]
        FieldsEmphasize_G: Boolean;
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
    procedure SetHeaderInfos(ProdBomNo_P: Code[20]; ModellNo_P: Code[20]; ModellColour_P: Code[35])
    begin
        // BEDAV USC 04.11.15 ModellColour_P Code10 => Code35
        ProdBOMNo_G := ProdBomNo_P;
        ModelNo_G := ModellNo_P;
        ModelColour_G := ModellColour_P;
    end;

    local procedure ModifyTempRecord()
    begin
        ProdBOMMatrixSizeTmp_GT := Rec;
        ProdBOMMatrixSizeTmp_GT.Modify();
    end;

    local procedure SetFieldsEditable()
    begin
        Field1Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 1"));
        Field2Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 2"));
        Field3Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 3"));
        Field4Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 4"));
        Field5Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 5"));
        Field6Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 6"));
        Field7Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 7"));
        Field8Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 8"));
        Field9Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 9"));
        Field10Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 10"));
        Field11Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 11"));
        Field12Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 12"));
        Field13Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 13"));
        Field14Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 14"));
        Field15Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 15"));
        Field16Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 16"));
        Field17Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 17"));
        Field18Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 18"));
        Field19Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 19"));
        Field20Editable_G := ProdBOMMatrix_GC.CheckIfFieldConsumptEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 20"));
    end;

    local procedure FieldsOnFormat()
    begin
        FieldsEmphasize_G := "Line Type" = "Line Type"::Size;
    end;

    [Scope('OnPrem')]
    procedure UpdateSizeCaptions(var SizeCaptions_P: array[20] of Code[30]; MatrixBuffer_PT: Record "Production BOM Matrix Buffer" temporary)
    begin
        Clear(SizeCaptions_P);
        SizeCaptions_P[1] := MatrixBuffer_PT."Field 1";
        SizeCaptions_P[2] := MatrixBuffer_PT."Field 2";
        SizeCaptions_P[3] := MatrixBuffer_PT."Field 3";
        SizeCaptions_P[4] := MatrixBuffer_PT."Field 4";
        SizeCaptions_P[5] := MatrixBuffer_PT."Field 5";
        SizeCaptions_P[6] := MatrixBuffer_PT."Field 6";
        SizeCaptions_P[7] := MatrixBuffer_PT."Field 7";
        SizeCaptions_P[8] := MatrixBuffer_PT."Field 8";
        SizeCaptions_P[9] := MatrixBuffer_PT."Field 9";
        SizeCaptions_P[10] := MatrixBuffer_PT."Field 10";
        SizeCaptions_P[11] := MatrixBuffer_PT."Field 11";
        SizeCaptions_P[12] := MatrixBuffer_PT."Field 12";
        SizeCaptions_P[13] := MatrixBuffer_PT."Field 13";
        SizeCaptions_P[14] := MatrixBuffer_PT."Field 14";
        SizeCaptions_P[15] := MatrixBuffer_PT."Field 15";
        SizeCaptions_P[16] := MatrixBuffer_PT."Field 16";
        SizeCaptions_P[17] := MatrixBuffer_PT."Field 17";
        SizeCaptions_P[18] := MatrixBuffer_PT."Field 18";
        SizeCaptions_P[19] := MatrixBuffer_PT."Field 19";
        SizeCaptions_P[20] := MatrixBuffer_PT."Field 20";
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaptions_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaptions_G[FieldNo_P]);
    end;
}

