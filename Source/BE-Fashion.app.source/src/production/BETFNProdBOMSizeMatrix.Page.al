/// <summary>
/// 
/// 
/// Modules: [production]
/// </summary>
page 5079419 "BET FN Prod BOM Size Matrix"
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell (ModelColour_G Code10 => Code35)
    // beterna MTH 07.08.18 MBS div. Umstellungen auf Temporär -> sonst Filter-Fehler
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert
    //                             - "Field 1Editable" .. "Field 20Editable" -> Field1Editable_G .. Field20Editable_G

    Caption = 'Prod. BOM Matrix Size';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Prod BOM Mtx Buf";

    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Prod. BOM No."; ProdBOMNo_G)
                {
                    Tooltip = 'Specifies the value of the Prod. BOM No. field.';
                    ApplicationArea = All;
                    Caption = 'Prod. BOM';
                    Editable = false;
                }
                field("Model No."; ModelNo_G)
                {
                    Tooltip = 'Specifies the value of the Model No. field.';
                    ApplicationArea = All;
                    Caption = 'Model No.';
                    Editable = false;
                }
                field("Model No.2"; ModelNo2_G)
                {
                    Tooltip = 'Specifies the value of the Model No.2 field.';
                    ApplicationArea = All;
                    Caption = 'Model No. 2';
                    Editable = false;
                }
                field("Item_GT.Description"; Item_GT.Description)
                {
                    Tooltip = 'Specifies the value of the item description field.';
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                }
            }
            repeater(Control5079230)
            {
                ShowCaption = false;
                field("Ingredient No."; Rec."Ingredient No.")
                {
                    Tooltip = 'Specifies the value of the Ingredient No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Ingredient No. 2"; Rec."Ingredient No. 2")
                {
                    Tooltip = 'Specifies the value of the Ingredient No. 2 field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Tooltip = 'Specifies the value of the Item Description field.';
                    ApplicationArea = All;
                    AssistEdit = false;
                    Caption = 'Ingredient Description';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Ingredient Size Run"; Rec."Ingredient Size Run")
                {
                    Tooltip = 'Specifies the value of the Ingredient Size Run field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Ingredient Unit of Measure"; Rec."Ingredient Unit of Measure")
                {
                    Tooltip = 'Specifies the value of the Ingredient Unit of Measure field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    Tooltip = 'Specifies the value of the Line Type field.';
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    Tooltip = 'Specifies the value of the Field 1 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 1" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 1", Rec.FieldNo("Field 1"), xRec."Field 1");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 1", Rec.FieldNo("Field 1"), xRec."Field 1");
                        ModifyTempRecord();
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    Tooltip = 'Specifies the value of the Field 2 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 2" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 2", Rec.FieldNo("Field 2"), xRec."Field 2");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 2", Rec.FieldNo("Field 2"), xRec."Field 2");
                        ModifyTempRecord();
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    Tooltip = 'Specifies the value of the Field 3 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 3" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 3", Rec.FieldNo("Field 3"), xRec."Field 3");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 3", Rec.FieldNo("Field 3"), xRec."Field 3");
                        ModifyTempRecord();
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    Tooltip = 'Specifies the value of the Field 4 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 4" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 4", Rec.FieldNo("Field 4"), xRec."Field 4");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 4", Rec.FieldNo("Field 4"), xRec."Field 4");
                        ModifyTempRecord();
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    Tooltip = 'Specifies the value of the Field 5 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 5" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 5", Rec.FieldNo("Field 5"), xRec."Field 5");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 5", Rec.FieldNo("Field 5"), xRec."Field 5");
                        ModifyTempRecord();
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    Tooltip = 'Specifies the value of the Field 6 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 6" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 6", Rec.FieldNo("Field 6"), xRec."Field 6");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 6", Rec.FieldNo("Field 6"), xRec."Field 6");
                        ModifyTempRecord();
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    Tooltip = 'Specifies the value of the Field 7 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 7" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 7", Rec.FieldNo("Field 7"), xRec."Field 7");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 7", Rec.FieldNo("Field 7"), xRec."Field 7");
                        ModifyTempRecord();
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    Tooltip = 'Specifies the value of the Field 8 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 8" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 8", Rec.FieldNo("Field 8"), xRec."Field 8");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 8", Rec.FieldNo("Field 8"), xRec."Field 8");
                        ModifyTempRecord();
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    Tooltip = 'Specifies the value of the Field 9 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 9" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 9", Rec.FieldNo("Field 9"), xRec."Field 9");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 9", Rec.FieldNo("Field 9"), xRec."Field 9");
                        ModifyTempRecord();
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    Tooltip = 'Specifies the value of the Field 10 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 10" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 10", Rec.FieldNo("Field 10"), xRec."Field 10");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 10", Rec.FieldNo("Field 10"), xRec."Field 10");
                        ModifyTempRecord();
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    Tooltip = 'Specifies the value of the Field 11 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 11" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 11", Rec.FieldNo("Field 11"), xRec."Field 11");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 11", Rec.FieldNo("Field 11"), xRec."Field 11");
                        ModifyTempRecord();
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    Tooltip = 'Specifies the value of the Field 12 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 12" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 12", Rec.FieldNo("Field 12"), xRec."Field 12");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 12", Rec.FieldNo("Field 12"), xRec."Field 12");
                        ModifyTempRecord();
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    Tooltip = 'Specifies the value of the Field 13 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 13" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 13", Rec.FieldNo("Field 13"), xRec."Field 13");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 13", Rec.FieldNo("Field 13"), xRec."Field 13");
                        ModifyTempRecord();
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    Tooltip = 'Specifies the value of the Field 14 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 14" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 14", Rec.FieldNo("Field 14"), xRec."Field 14");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 14", Rec.FieldNo("Field 14"), xRec."Field 14");
                        ModifyTempRecord();
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    Tooltip = 'Specifies the value of the Field 15 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 15" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 15", Rec.FieldNo("Field 15"), xRec."Field 15");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 15", Rec.FieldNo("Field 15"), xRec."Field 15");
                        ModifyTempRecord();
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    Tooltip = 'Specifies the value of the Field 16 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 16" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 16", Rec.FieldNo("Field 16"), xRec."Field 16");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 16", Rec.FieldNo("Field 16"), xRec."Field 16");
                        ModifyTempRecord();
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    Tooltip = 'Specifies the value of the Field 17 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 17" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 17", Rec.FieldNo("Field 17"), xRec."Field 17");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 17", Rec.FieldNo("Field 17"), xRec."Field 17");
                        ModifyTempRecord();
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    Tooltip = 'Specifies the value of the Field 18 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 18" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 18", Rec.FieldNo("Field 18"), xRec."Field 18");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 18", Rec.FieldNo("Field 18"), xRec."Field 18");
                        ModifyTempRecord();
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    Tooltip = 'Specifies the value of the Field 19 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 19" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 19", Rec.FieldNo("Field 19"), xRec."Field 19");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 19", Rec.FieldNo("Field 19"), xRec."Field 19");
                        ModifyTempRecord();
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    Tooltip = 'Specifies the value of the Field 20 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 20" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 20", Rec.FieldNo("Field 20"), xRec."Field 20");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 20", Rec.FieldNo("Field 20"), xRec."Field 20");
                        ModifyTempRecord();
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    Tooltip = 'Specifies the value of the Field 21 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 21" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 21", Rec.FieldNo("Field 21"), xRec."Field 21");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 21", Rec.FieldNo("Field 21"), xRec."Field 21");
                        ModifyTempRecord();
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    Tooltip = 'Specifies the value of the Field 22 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 22" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 22", Rec.FieldNo("Field 22"), xRec."Field 22");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 22", Rec.FieldNo("Field 22"), xRec."Field 22");
                        ModifyTempRecord();
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    Tooltip = 'Specifies the value of the Field 23 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 23" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 23", Rec.FieldNo("Field 23"), xRec."Field 23");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 23", Rec.FieldNo("Field 23"), xRec."Field 23");
                        ModifyTempRecord();
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    Tooltip = 'Specifies the value of the Field 24 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 24" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 24", Rec.FieldNo("Field 24"), xRec."Field 24");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 24", Rec.FieldNo("Field 24"), xRec."Field 24");
                        ModifyTempRecord();
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    Tooltip = 'Specifies the value of the Field 25 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 25" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 25", Rec.FieldNo("Field 25"), xRec."Field 25");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 25", Rec.FieldNo("Field 25"), xRec."Field 25");
                        ModifyTempRecord();
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    Tooltip = 'Specifies the value of the Field 26 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 26" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 26", Rec.FieldNo("Field 26"), xRec."Field 26");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 26", Rec.FieldNo("Field 26"), xRec."Field 26");
                        ModifyTempRecord();
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    Tooltip = 'Specifies the value of the Field 27 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 27" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 27", Rec.FieldNo("Field 27"), xRec."Field 27");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 27", Rec.FieldNo("Field 27"), xRec."Field 27");
                        ModifyTempRecord();
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    Tooltip = 'Specifies the value of the Field 28 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 28" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 28", Rec.FieldNo("Field 28"), xRec."Field 28");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 28", Rec.FieldNo("Field 28"), xRec."Field 28");
                        ModifyTempRecord();
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    Tooltip = 'Specifies the value of the Field 29 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 29" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 29", Rec.FieldNo("Field 29"), xRec."Field 29");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 29", Rec.FieldNo("Field 29"), xRec."Field 29");
                        ModifyTempRecord();
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    Tooltip = 'Specifies the value of the Field 30 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 30" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 30", Rec.FieldNo("Field 30"), xRec."Field 30");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 30", Rec.FieldNo("Field 30"), xRec."Field 30");
                        ModifyTempRecord();
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    Tooltip = 'Specifies the value of the Field 31 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 31" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 31", Rec.FieldNo("Field 31"), xRec."Field 31");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 31", Rec.FieldNo("Field 31"), xRec."Field 31");
                        ModifyTempRecord();
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    Tooltip = 'Specifies the value of the Field 32 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 32" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 32", Rec.FieldNo("Field 32"), xRec."Field 32");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 32", Rec.FieldNo("Field 32"), xRec."Field 32");
                        ModifyTempRecord();
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    Tooltip = 'Specifies the value of the Field 33 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 33" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 33", Rec.FieldNo("Field 33"), xRec."Field 33");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 33", Rec.FieldNo("Field 33"), xRec."Field 33");
                        ModifyTempRecord();
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    Tooltip = 'Specifies the value of the Field 34 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 34" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 34", Rec.FieldNo("Field 34"), xRec."Field 34");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 34", Rec.FieldNo("Field 34"), xRec."Field 34");
                        ModifyTempRecord();
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    Tooltip = 'Specifies the value of the Field 35 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 35" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 35", Rec.FieldNo("Field 35"), xRec."Field 35");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 35", Rec.FieldNo("Field 35"), xRec."Field 35");
                        ModifyTempRecord();
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    Tooltip = 'Specifies the value of the Field 36 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 36" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 36", Rec.FieldNo("Field 36"), xRec."Field 36");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 36", Rec.FieldNo("Field 36"), xRec."Field 36");
                        ModifyTempRecord();
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    Tooltip = 'Specifies the value of the Field 37 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 37" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 37", Rec.FieldNo("Field 37"), xRec."Field 37");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 37", Rec.FieldNo("Field 37"), xRec."Field 37");
                        ModifyTempRecord();
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    Tooltip = 'Specifies the value of the Field 38 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 38" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 38", Rec.FieldNo("Field 38"), xRec."Field 38");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 38", Rec.FieldNo("Field 38"), xRec."Field 38");
                        ModifyTempRecord();
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    Tooltip = 'Specifies the value of the Field 39 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 39" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 39", Rec.FieldNo("Field 39"), xRec."Field 39");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 39", Rec.FieldNo("Field 39"), xRec."Field 39");
                        ModifyTempRecord();
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    Tooltip = 'Specifies the value of the Field 40 field.';
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = Field40Editable_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize_G;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Size_L: Code[10];
                    begin
                        Size_L := ProdBOMMatrix_GC.MatrixSizeLookup(Rec);
                        if Size_L <> '' then begin
                            Rec."Field 40" := Size_L;
                            ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 40", Rec.FieldNo("Field 40"), xRec."Field 40");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ProdBOMMatrix_GC.MatrixSizeInsertSize(Rec, TempProdBOMMatrixSize_GT, Rec."Field 40", Rec.FieldNo("Field 40"), xRec."Field 40");
                        ModifyTempRecord();
                    end;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079202; "BET FN Item Picture Part")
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
                    Tooltip = '&Init component sizes (if only one size included!)';
                    Image = Insert;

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

                        TempProdBOMMatrixSize_GT.DeleteAll();
                        ProdBOMMatrix_GC.CreateMatrixSize(ProdBOMNo_G, Item_GT, TempProdBOMMatrixSize_GT);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Init component sizes (if only one size included!)_Promoted"; "&Init component sizes (if only one size included!)")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        UpdateSizeCaptions(SizeCaptions_G, TempProdBOMMatrixSize_GT);

        if Rec.GetPosition() <> TempProdBOMMatrixSize_GT.GetPosition() then begin
            TempProdBOMMatrixSize_GT := Rec;
            TempProdBOMMatrixSize_GT.SetPosition(Rec.GetPosition());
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

        Rec.Reset();
        TempProdBOMMatrixSize_GT.Copy(Rec, true);
        Rec.SetFilter("Line Type", '<>%1', rec."Line Type"::Size);

    end;

    var
        Item_GT: Record Item;
        TempProdBOMMatrixSize_GT: Record "BET FN Prod BOM Mtx Buf" temporary;
        ProdBOMMatrix_GC: Codeunit "BET FN Prod BOM Mgt";
        ProdBOMNo_G: Code[20];
        ModelNo_G: Code[20];
        ModelNo2_G: Code[20];
        ModelColour_G: Code[35];
        SizeCaptions_G: array[40] of Code[30];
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

    procedure SetHeaderInfos(ProdBomNo_P: Code[20]; ModellNo_P: Code[20]; ModellColour_P: Code[35])
    begin
        // BEDAV USC 04.11.15 ModellColour_P Code10=>Code35
        ProdBOMNo_G := ProdBomNo_P;
        ModelNo_G := ModellNo_P;
        ModelColour_G := ModellColour_P;
    end;

    local procedure ModifyTempRecord()
    begin
        TempProdBOMMatrixSize_GT := Rec;
        TempProdBOMMatrixSize_GT.Modify();

        //CurrPage.Update(false);
    end;

    local procedure SetFieldsEditable()
    begin
        Field1Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 1"));
        Field2Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 2"));
        Field3Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 3"));
        Field4Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 4"));
        Field5Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 5"));
        Field6Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 6"));
        Field7Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 7"));
        Field8Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 8"));
        Field9Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 9"));
        Field10Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 10"));
        Field11Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 11"));
        Field12Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 12"));
        Field13Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 13"));
        Field14Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 14"));
        Field15Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 15"));
        Field16Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 16"));
        Field17Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 17"));
        Field18Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 18"));
        Field19Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 19"));
        Field20Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 20"));
        // beterna CLI 19.05.20 #1405...
        Field21Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 21"));
        Field22Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 22"));
        Field23Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 23"));
        Field24Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 24"));
        Field25Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 25"));
        Field26Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 26"));
        Field27Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 27"));
        Field28Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 28"));
        Field29Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 29"));
        Field30Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 30"));
        Field31Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 31"));
        Field32Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 32"));
        Field33Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 33"));
        Field34Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 34"));
        Field35Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 35"));
        Field36Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 36"));
        Field37Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 37"));
        Field38Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 38"));
        Field39Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 39"));
        Field40Editable_G := ProdBOMMatrix_GC.CheckIfFieldEditable(Rec, TempProdBOMMatrixSize_GT, Rec.FieldNo("Field 40"));
        // ...beterna CLI 19.05.20
    end;

    local procedure FieldOnFormat()
    begin
        FieldsEmphasize_G := Rec."Line Type" = Rec."Line Type"::Size;
    end;

    procedure UpdateSizeCaptions(var SizeCaptions_P: array[40] of Code[30]; MatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf" temporary)
    var
        RecRef_L: RecordRef;
        I_L: Integer;
    begin
        RecRef_L.GetTable(MatrixBuffer_PT);
        for I_L := 1 to 40 do
            SizeCaptions_P[I_L] := '11,' + ConvertStr(MatrixBuffer_PT."Ingredient Size Run", ',', '.') + ',' + Format(I_L) + ',' + Format(RecRef_L.Field(1000 + I_L));
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaptions_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaptions_G[FieldNo_P]);
    end;
}

