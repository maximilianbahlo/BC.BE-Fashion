page 5079419 "Prod. BOM Size Matrix"
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell (ModelColour_G Code10 => Code35)
    // beterna MTH 07.08.18 MBS div. Umstellungen auf Temporär -> sonst Filter-Fehler
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert
    //                             - "Field 1Editable" .. "Field 20Editable" -> Field1Editable_G .. Field20Editable_G

    Caption = 'Prod. BOM Matrix Size';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Production BOM Matrix Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Prod. BOM No."; ProdBOMNo_G)
                {
                    ApplicationArea = All;
                    Caption = 'Prod. BOM';
                    Editable = false;
                }
                field("Model No."; ModelNo_G)
                {
                    ApplicationArea = All;
                    Caption = 'Model No.';
                    Editable = false;
                }
                field("Model No.2"; ModelNo2_G)
                {
                    ApplicationArea = All;
                    Caption = 'Model No. 2';
                    Editable = false;
                }
                field("Item_GT.Description"; Item_GT.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                }
            }
            repeater(Control5079230)
            {
                ShowCaption = false;
                field("Ingredient No."; "Ingredient No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Ingredient No. 2"; "Ingredient No. 2")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    AssistEdit = false;
                    Caption = 'Ingredient Description';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ingredient Size Run"; "Ingredient Size Run")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Ingredient Unit of Measure"; "Ingredient Unit of Measure")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Field 1"; "Field 1")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 1" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 1", FieldNo("Field 1"), xRec."Field 1");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 1", FieldNo("Field 1"), xRec."Field 1");
                        ModifyTempRecord();
                    end;
                }
                field("Field 2"; "Field 2")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 2" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 2", FieldNo("Field 2"), xRec."Field 2");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 2", FieldNo("Field 2"), xRec."Field 2");
                        ModifyTempRecord();
                    end;
                }
                field("Field 3"; "Field 3")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 3" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 3", FieldNo("Field 3"), xRec."Field 3");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 3", FieldNo("Field 3"), xRec."Field 3");
                        ModifyTempRecord();
                    end;
                }
                field("Field 4"; "Field 4")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 4" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 4", FieldNo("Field 4"), xRec."Field 4");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 4", FieldNo("Field 4"), xRec."Field 4");
                        ModifyTempRecord();
                    end;
                }
                field("Field 5"; "Field 5")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 5" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 5", FieldNo("Field 5"), xRec."Field 5");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 5", FieldNo("Field 5"), xRec."Field 5");
                        ModifyTempRecord();
                    end;
                }
                field("Field 6"; "Field 6")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 6" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 6", FieldNo("Field 6"), xRec."Field 6");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 6", FieldNo("Field 6"), xRec."Field 6");
                        ModifyTempRecord();
                    end;
                }
                field("Field 7"; "Field 7")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 7" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 7", FieldNo("Field 7"), xRec."Field 7");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 7", FieldNo("Field 7"), xRec."Field 7");
                        ModifyTempRecord();
                    end;
                }
                field("Field 8"; "Field 8")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 8" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 8", FieldNo("Field 8"), xRec."Field 8");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 8", FieldNo("Field 8"), xRec."Field 8");
                        ModifyTempRecord();
                    end;
                }
                field("Field 9"; "Field 9")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 9" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 9", FieldNo("Field 9"), xRec."Field 9");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 9", FieldNo("Field 9"), xRec."Field 9");
                        ModifyTempRecord();
                    end;
                }
                field("Field 10"; "Field 10")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 10" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 10", FieldNo("Field 10"), xRec."Field 10");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 10", FieldNo("Field 10"), xRec."Field 10");
                        ModifyTempRecord();
                    end;
                }
                field("Field 11"; "Field 11")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 11" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 11", FieldNo("Field 11"), xRec."Field 11");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 11", FieldNo("Field 11"), xRec."Field 11");
                        ModifyTempRecord();
                    end;
                }
                field("Field 12"; "Field 12")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 12" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 12", FieldNo("Field 12"), xRec."Field 12");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 12", FieldNo("Field 12"), xRec."Field 12");
                        ModifyTempRecord();
                    end;
                }
                field("Field 13"; "Field 13")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 13" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 13", FieldNo("Field 13"), xRec."Field 13");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 13", FieldNo("Field 13"), xRec."Field 13");
                        ModifyTempRecord();
                    end;
                }
                field("Field 14"; "Field 14")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 14" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 14", FieldNo("Field 14"), xRec."Field 14");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 14", FieldNo("Field 14"), xRec."Field 14");
                        ModifyTempRecord();
                    end;
                }
                field("Field 15"; "Field 15")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 15" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 15", FieldNo("Field 15"), xRec."Field 15");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 15", FieldNo("Field 15"), xRec."Field 15");
                        ModifyTempRecord();
                    end;
                }
                field("Field 16"; "Field 16")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 16" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 16", FieldNo("Field 16"), xRec."Field 16");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 16", FieldNo("Field 16"), xRec."Field 16");
                        ModifyTempRecord();
                    end;
                }
                field("Field 17"; "Field 17")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 17" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 17", FieldNo("Field 17"), xRec."Field 17");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 17", FieldNo("Field 17"), xRec."Field 17");
                        ModifyTempRecord();
                    end;
                }
                field("Field 18"; "Field 18")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 18" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 18", FieldNo("Field 18"), xRec."Field 18");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 18", FieldNo("Field 18"), xRec."Field 18");
                        ModifyTempRecord();
                    end;
                }
                field("Field 19"; "Field 19")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 19" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 19", FieldNo("Field 19"), xRec."Field 19");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 19", FieldNo("Field 19"), xRec."Field 19");
                        ModifyTempRecord();
                    end;
                }
                field("Field 20"; "Field 20")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 20" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 20", FieldNo("Field 20"), xRec."Field 20");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 20", FieldNo("Field 20"), xRec."Field 20");
                        ModifyTempRecord();
                    end;
                }
                field("Field 21"; "Field 21")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 21" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 21", FieldNo("Field 21"), xRec."Field 21");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 21", FieldNo("Field 21"), xRec."Field 21");
                        ModifyTempRecord();
                    end;
                }
                 field("Field 22"; "Field 22")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 22" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 22", FieldNo("Field 22"), xRec."Field 22");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 22", FieldNo("Field 22"), xRec."Field 22");
                        ModifyTempRecord();
                    end;
                }
                field("Field 23"; "Field 23")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 23" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 23", FieldNo("Field 23"), xRec."Field 23");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 23", FieldNo("Field 23"), xRec."Field 23");
                        ModifyTempRecord();
                    end;
                }
                field("Field 24"; "Field 24")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 24" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 24", FieldNo("Field 24"), xRec."Field 24");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 24", FieldNo("Field 24"), xRec."Field 24");
                        ModifyTempRecord();
                    end;
                }
                field("Field 25"; "Field 25")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 25" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 25", FieldNo("Field 25"), xRec."Field 25");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 25", FieldNo("Field 25"), xRec."Field 25");
                        ModifyTempRecord();
                    end;
                }
                field("Field 26"; "Field 26")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 26" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 26", FieldNo("Field 26"), xRec."Field 26");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 26", FieldNo("Field 26"), xRec."Field 26");
                        ModifyTempRecord();
                    end;
                }
                field("Field 27"; "Field 27")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 27" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 27", FieldNo("Field 27"), xRec."Field 27");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 27", FieldNo("Field 27"), xRec."Field 27");
                        ModifyTempRecord();
                    end;
                }
                field("Field 28"; "Field 28")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 28" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 28", FieldNo("Field 28"), xRec."Field 28");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 28", FieldNo("Field 28"), xRec."Field 28");
                        ModifyTempRecord();
                    end;
                }
                field("Field 29"; "Field 29")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 29" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 29", FieldNo("Field 29"), xRec."Field 29");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 29", FieldNo("Field 29"), xRec."Field 29");
                        ModifyTempRecord();
                    end;
                }
                field("Field 30"; "Field 30")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 30" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 30", FieldNo("Field 30"), xRec."Field 30");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 30", FieldNo("Field 30"), xRec."Field 30");
                        ModifyTempRecord();
                    end;
                }
                field("Field 31"; "Field 31")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 31" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 31", FieldNo("Field 31"), xRec."Field 31");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 31", FieldNo("Field 31"), xRec."Field 31");
                        ModifyTempRecord();
                    end;
                }
                field("Field 32"; "Field 32")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 32" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 32", FieldNo("Field 32"), xRec."Field 32");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 32", FieldNo("Field 32"), xRec."Field 32");
                        ModifyTempRecord();
                    end;
                }
                field("Field 33"; "Field 33")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 33" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 33", FieldNo("Field 33"), xRec."Field 33");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 33", FieldNo("Field 33"), xRec."Field 33");
                        ModifyTempRecord();
                    end;
                }
                field("Field 34"; "Field 34")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 34" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 34", FieldNo("Field 34"), xRec."Field 34");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 34", FieldNo("Field 34"), xRec."Field 34");
                        ModifyTempRecord();
                    end;
                }
                field("Field 35"; "Field 35")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 35" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 35", FieldNo("Field 35"), xRec."Field 35");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 35", FieldNo("Field 35"), xRec."Field 35");
                        ModifyTempRecord();
                    end;
                }
                field("Field 36"; "Field 36")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 36" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 36", FieldNo("Field 36"), xRec."Field 36");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 36", FieldNo("Field 36"), xRec."Field 36");
                        ModifyTempRecord();
                    end;
                }
                field("Field 37"; "Field 37")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 37" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 37", FieldNo("Field 3"), xRec."Field 37");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 37", FieldNo("Field 37"), xRec."Field 37");
                        ModifyTempRecord();
                    end;
                }
                field("Field 38"; "Field 38")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 38" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 38", FieldNo("Field 38"), xRec."Field 38");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 38", FieldNo("Field 38"), xRec."Field 38");
                        ModifyTempRecord();
                    end;
                }
                field("Field 39"; "Field 39")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 39" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 39", FieldNo("Field 39"), xRec."Field 39");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 39", FieldNo("Field 39"), xRec."Field 39");
                        ModifyTempRecord();
                    end;
                }
                field("Field 40"; "Field 40")
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = Field40Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        "Field 40" := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 40", FieldNo("Field 40"), xRec."Field 40");
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, ProdBOMMatrixSizeTmp_GT, "Field 40", FieldNo("Field 40"), xRec."Field 40");
                        ModifyTempRecord();
                    end;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079202; "Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Model No.");
                SubPageView = SORTING("No.");
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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
                action("&Init component sizes (if only one size included!)")
                {
                    ApplicationArea = All;
                    Caption = '&Init component sizes (if only one size included!)';
                    Image = Insert;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ProdBOMHeader_LT: Record "Production BOM Header";
                        InitiliazeQst: Label 'Do you want to inititialize?';
                    begin
                        if not Confirm(InitiliazeQst) then
                            exit;

                        ProdBOMHeader_LT.Reset();
                        ProdBOMHeader_LT.Get(ProdBOMNo_G);
                        ProdBOMMatrix_GC.InitIngridSizeIfOnlyOneSize(ProdBOMHeader_LT);

                        ProdBOMMatrixSizeTmp_GT.DeleteAll();
                        ProdBOMMatrix_GC.CreateMatrixSize(ProdBOMNo_G, Item_GT, ProdBOMMatrixSizeTmp_GT);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        UpdateSizeCaptions(SizeCaptions_G, ProdBOMMatrixSizeTmp_GT);

        if GetPosition() <> ProdBOMMatrixSizeTmp_GT.GetPosition() then begin
            ProdBOMMatrixSizeTmp_GT := Rec;
            ProdBOMMatrixSizeTmp_GT.SetPosition(GetPosition());
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        // if IsServiceTier then
        SetFieldsEditable();
        FieldOnFormat();
    end;

    trigger OnInit()
    begin
        // beterna CLI 19.05.20 #1405...
        Field40Editable_G := true;
        Field39Editable_G := true;
        Field38Editable_G := true;
        Field37Editable_G := true;
        Field36Editable_G := true;
        Field35Editable_G := true;
        Field34Editable_G := true;
        Field33Editable_G := true;
        Field32Editable_G := true;
        Field31Editable_G := true;
        Field30Editable_G := true;
        Field29Editable_G := true;
        Field28Editable_G := true;
        Field27Editable_G := true;
        Field26Editable_G := true;
        Field25Editable_G := true;
        Field24Editable_G := true;
        Field23Editable_G := true;
        Field22Editable_G := true;
        Field21Editable_G := true;
        // ...beterna CLI 19.05.20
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

    trigger OnOpenPage()
    begin
        Item_GT.Get(ModelNo_G);
        ProdBOMMatrix_GC.CreateMatrixSize(ProdBOMNo_G, Item_GT, Rec);
        ModelNo2_G := Item_GT."No. 2";

        Reset();
        ProdBOMMatrixSizeTmp_GT.Copy(Rec, true);
    end;

    var
        Item_GT: Record Item;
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
        [InDataSet]
        Field21Editable_G: Boolean;
        [InDataSet]
        Field22Editable_G: Boolean;
        [InDataSet]
        Field23Editable_G: Boolean;
        [InDataSet]
        Field24Editable_G: Boolean;
        [InDataSet]
        Field25Editable_G: Boolean;
        [InDataSet]
        Field26Editable_G: Boolean;
        [InDataSet]
        Field27Editable_G: Boolean;
        [InDataSet]
        Field28Editable_G: Boolean;
        [InDataSet]
        Field29Editable_G: Boolean;
        [InDataSet]
        Field30Editable_G: Boolean;
        [InDataSet]
        Field31Editable_G: Boolean;
        [InDataSet]
        Field32Editable_G: Boolean;
        [InDataSet]
        Field33Editable_G: Boolean;
        [InDataSet]
        Field34Editable_G: Boolean;
        [InDataSet]
        Field35Editable_G: Boolean;
        [InDataSet]
        Field36Editable_G: Boolean;
        [InDataSet]
        Field37Editable_G: Boolean;
        [InDataSet]
        Field38Editable_G: Boolean;
        [InDataSet]
        Field39Editable_G: Boolean;
        [InDataSet]
        Field40Editable_G: Boolean;

    [Scope('OnPrem')]
    procedure SetHeaderInfos(ProdBomNo_P: Code[20]; ModellNo_P: Code[20]; ModellColour_P: Code[35])
    begin
        // BEDAV USC 04.11.15 ModellColour_P Code10=>Code35
        ProdBOMNo_G := ProdBomNo_P;
        ModelNo_G := ModellNo_P;
        ModelColour_G := ModellColour_P;
    end;

    local procedure ModifyTempRecord()
    begin
        ProdBOMMatrixSizeTmp_GT := Rec;
        ProdBOMMatrixSizeTmp_GT.Modify();

        //CurrPage.UPDATE(FALSE);
    end;

    local procedure SetFieldsEditable()
    begin
        Field1Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 1"));
        Field2Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 2"));
        Field3Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 3"));
        Field4Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 4"));
        Field5Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 5"));
        Field6Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 6"));
        Field7Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 7"));
        Field8Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 8"));
        Field9Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 9"));
        Field10Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 10"));
        Field11Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 11"));
        Field12Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 12"));
        Field13Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 13"));
        Field14Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 14"));
        Field15Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 15"));
        Field16Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 16"));
        Field17Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 17"));
        Field18Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 18"));
        Field19Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 19"));
        Field20Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 20"));
        // beterna CLI 19.05.20 #1405...
        Field21Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 21"));
        Field22Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 22"));
        Field23Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 23"));
        Field24Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 24"));
        Field25Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 25"));
        Field26Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 26"));
        Field27Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 27"));
        Field28Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 28"));
        Field29Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 29"));
        Field30Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 30"));
        Field31Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 31"));
        Field32Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 32"));
        Field33Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 33"));
        Field34Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 34"));
        Field35Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 35"));
        Field36Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 36"));
        Field37Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 37"));
        Field38Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 38"));
        Field39Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 39"));
        Field40Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, ProdBOMMatrixSizeTmp_GT, FieldNo("Field 40"));
        // ...beterna CLI 19.05.20
    end;

    local procedure FieldOnFormat()
    begin
        FieldsEmphasize_G := "Line Type" = "Line Type"::Size;
    end;

    [Scope('OnPrem')]
    procedure UpdateSizeCaptions(var SizeCaptions_P: array[40] of Code[30]; MatrixBuffer_PT: Record "Production BOM Matrix Buffer" temporary)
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
        // beterna CLI 19.05.20 #1405...
        SizeCaptions_P[21] := MatrixBuffer_PT."Field 21";
        SizeCaptions_P[22] := MatrixBuffer_PT."Field 22";
        SizeCaptions_P[23] := MatrixBuffer_PT."Field 23";
        SizeCaptions_P[24] := MatrixBuffer_PT."Field 24";
        SizeCaptions_P[25] := MatrixBuffer_PT."Field 25";
        SizeCaptions_P[26] := MatrixBuffer_PT."Field 26";
        SizeCaptions_P[27] := MatrixBuffer_PT."Field 27";
        SizeCaptions_P[28] := MatrixBuffer_PT."Field 28";
        SizeCaptions_P[29] := MatrixBuffer_PT."Field 29";
        SizeCaptions_P[30] := MatrixBuffer_PT."Field 30";
        SizeCaptions_P[31] := MatrixBuffer_PT."Field 31";
        SizeCaptions_P[32] := MatrixBuffer_PT."Field 32";
        SizeCaptions_P[33] := MatrixBuffer_PT."Field 33";
        SizeCaptions_P[34] := MatrixBuffer_PT."Field 34";
        SizeCaptions_P[35] := MatrixBuffer_PT."Field 35";
        SizeCaptions_P[36] := MatrixBuffer_PT."Field 36";
        SizeCaptions_P[37] := MatrixBuffer_PT."Field 37";
        SizeCaptions_P[38] := MatrixBuffer_PT."Field 38";
        SizeCaptions_P[39] := MatrixBuffer_PT."Field 39";
        SizeCaptions_P[40] := MatrixBuffer_PT."Field 40";
        // ...beterna CLI 19.05.20
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaptions_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaptions_G[FieldNo_P]);
    end;
}

