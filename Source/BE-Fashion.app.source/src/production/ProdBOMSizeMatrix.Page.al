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
                    Caption = 'Description';
                    Editable = false;
                }
            }
            repeater(Control5079230)
            {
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Init component sizes (if only one size included!)")
                {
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
    end;

    local procedure FieldOnFormat()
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

