/// <summary>
/// 
/// 
/// Modules: [general-transfer]
/// </summary>
page 5079368 "BET FN Transfer Line Matrix"
{
    // BEDAV   SF  18.03.16 neue Fkt. DisbandMatrix und Trigger OnClosePage() angefügt
    // beterna ROP 19.06.18 #1141, Anzeige 40 Größen

    Caption = 'Transfer Line Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Matrix Buffer";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No.';
                Editable = false;
            }
            field("Description 3"; Rec."Description 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description 3.';
                Editable = false;
            }
            field(Description; Rec.Description)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Description.';
                Editable = false;
            }
            repeater(Control5079225)
            {
                ShowCaption = false;
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Caption = 'Colour Description';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = FieldEditable1_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 1", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 1"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = FieldEditable2_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible2_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 2", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 2"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = FieldEditable3_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible3_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 3", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 3"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = FieldEditable4_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible4_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 4", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 4"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = FieldEditable5_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible5_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 5", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 5"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = FieldEditable6_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible6_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 6", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 6"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = FieldEditable7_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible7_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 7", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 7"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = FieldEditable8_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible8_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 8", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 8"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = FieldEditable9_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible9_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 9", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 9"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = FieldEditable10_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible10_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 10", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 10"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = FieldEditable11_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible11_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 11", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 11"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = FieldEditable12_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible12_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 12", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 12"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = FieldEditable13_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible13_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 13", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 13"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = FieldEditable14_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible14_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 14", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 14"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = FieldEditable15_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible15_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 15", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 15"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = FieldEditable16_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible16_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 16", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 16"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = FieldEditable17_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible17_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 17", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 17"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = FieldEditable18_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible18_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 18", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 18"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = FieldEditable19_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible19_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 19", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 19"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = FieldEditable20_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible20_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 20", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 20"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = FieldEditable21_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible21_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 21", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 21"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = FieldEditable22_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible22_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 22", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 22"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = FieldEditable23_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible23_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 23", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 23"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = FieldEditable24_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible24_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 24", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 24"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = FieldEditable25_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible25_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 25", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 25"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = FieldEditable26_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible26_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 26", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 26"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = FieldEditable27_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible27_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 27", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 27"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = FieldEditable28_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible28_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 28", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 28"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = FieldEditable29_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible29_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 29", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 29"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = FieldEditable30_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible30_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 30", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 30"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = FieldEditable31_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible31_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 31", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 31"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = FieldEditable32_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible32_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 32", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 32"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = FieldEditable33_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible33_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 33", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 33"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = FieldEditable34_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible34_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 34", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 34"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = FieldEditable35_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible35_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 35", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 35"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = FieldEditable36_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible36_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 36", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 36"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = FieldEditable37_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible37_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 37", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 37"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = FieldEditable38_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible38_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 38", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 38"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = FieldEditable39_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible39_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 39", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 39"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = FieldEditable40_G;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                    Visible = FieldVisible40_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 40", Rec."Line Type" = Rec."Line Type"::Quantity);
                        MatrixMgt_GC.CheckInventory(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 40"));
                        ModifyTempRecord();
                        UpdateTotals(TempMatrixBuffer_GTT, Rec."Entry No. Size");
                    end;
                }
                field("Quantity Total"; Rec."Quantity Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FieldsEmphasize;
                }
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
                action("Disband Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Disband Matrix';
                    Tooltip = 'Disband the matrix and apply the changes to the source document';
                    Image = RefreshLines;
                    ShortCutKey = 'Alt+M';

                    trigger OnAction()
                    begin
                        //BEDAV SF 18.03.16...
                        DisbandMatrix(false);
                        DisbandMatrixFromActionMenü_G := true;
                        //...BEDAV SF 18.03.16
                        //STATT:
                        /*
                        MatrixMgt_LC.DisbandMatrixIntoTransferLine(MatrixBufferTemp_GTT,TransferLine_GT);
                        
                        MatrixBufferTemp_GTT.Reset();
                        MatrixBufferTemp_GTT.DeleteAll();
                        */
                        CurrPage.Close();

                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Disband Matrix_Promoted"; "Disband Matrix")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        TempMatrixBuffer_GTT.Get(Rec."Entry No. Size");
        MatrixMgt_GC.UpdateSizeCaptions(SizeCaptions_G, TempMatrixBuffer_GTT);
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        FieldsOnFormat();
    end;

    trigger OnClosePage()
    begin
        //BEDAV SF 18.03.16...
        if not DisbandMatrixFromActionMenü_G then
            DisbandMatrix(true);
        //...BEDAV SF 18.03.16
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempMatrixBuffer_GTT.Copy(Rec);
        Found_L := TempMatrixBuffer_GTT.Find(Which);
        Rec := TempMatrixBuffer_GTT;
        exit(Found_L);
    end;

    trigger OnInit()
    begin

        FieldVisible2_G := true;
        FieldVisible3_G := true;
        FieldVisible4_G := true;
        FieldVisible5_G := true;
        FieldVisible6_G := true;
        FieldVisible7_G := true;
        FieldVisible8_G := true;
        FieldVisible9_G := true;
        FieldVisible10_G := true;
        FieldVisible11_G := true;
        FieldVisible12_G := true;
        FieldVisible13_G := true;
        FieldVisible14_G := true;
        FieldVisible15_G := true;
        FieldVisible16_G := true;
        FieldVisible17_G := true;
        FieldVisible18_G := true;
        FieldVisible19_G := true;
        FieldVisible20_G := true;

        //FN ROP 19.06.18...
        FieldVisible21_G := true;
        FieldVisible22_G := true;
        FieldVisible23_G := true;
        FieldVisible24_G := true;
        FieldVisible25_G := true;
        FieldVisible26_G := true;
        FieldVisible27_G := true;
        FieldVisible28_G := true;
        FieldVisible29_G := true;
        FieldVisible30_G := true;
        FieldVisible31_G := true;
        FieldVisible32_G := true;
        FieldVisible33_G := true;
        FieldVisible34_G := true;
        FieldVisible35_G := true;
        FieldVisible36_G := true;
        FieldVisible37_G := true;
        FieldVisible38_G := true;
        FieldVisible39_G := true;
        FieldVisible40_G := true;
        // ...FN ROP 19.06.18

        FieldEditable1_G := true;
        FieldEditable2_G := true;
        FieldEditable3_G := true;
        FieldEditable4_G := true;
        FieldEditable5_G := true;
        FieldEditable6_G := true;
        FieldEditable7_G := true;
        FieldEditable8_G := true;
        FieldEditable9_G := true;
        FieldEditable10_G := true;
        FieldEditable11_G := true;
        FieldEditable12_G := true;
        FieldEditable13_G := true;
        FieldEditable14_G := true;
        FieldEditable15_G := true;
        FieldEditable16_G := true;
        FieldEditable17_G := true;
        FieldEditable18_G := true;
        FieldEditable19_G := true;
        FieldEditable20_G := true;

        //FN ROP 19.06.18...
        FieldEditable21_G := true;
        FieldEditable22_G := true;
        FieldEditable23_G := true;
        FieldEditable24_G := true;
        FieldEditable25_G := true;
        FieldEditable26_G := true;
        FieldEditable27_G := true;
        FieldEditable28_G := true;
        FieldEditable29_G := true;
        FieldEditable30_G := true;
        FieldEditable31_G := true;
        FieldEditable32_G := true;
        FieldEditable33_G := true;
        FieldEditable34_G := true;
        FieldEditable35_G := true;
        FieldEditable36_G := true;
        FieldEditable37_G := true;
        FieldEditable38_G := true;
        FieldEditable39_G := true;
        FieldEditable40_G := true;
        // ...FN ROP 19.06.18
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
        TempMatrixBuffer_GTT.Copy(Rec);
        ResultSteps_L := TempMatrixBuffer_GTT.Next(Steps);
        Rec := TempMatrixBuffer_GTT;
        exit(ResultSteps_L);
    end;

    trigger OnOpenPage()
    begin
        MatrixMgt_GC.CreateMatrixFromTransferLine(TransferLine_GT, TempMatrixBuffer_GTT);
        SetupMatrixForm();
        DisplaySizes();
        DisbandMatrixFromActionMenü_G := false;//BEDAV SF 18.03.16
    end;

    var
        TempMatrixBuffer_GTT: Record "BET FN Matrix Buffer" temporary;
        TransferLine_GT: Record "Transfer Line";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        SizeCaptions_G: array[40] of Code[30];
        [InDataSet]
        FieldsEmphasize: Boolean;
        [InDataSet]
        FieldEditable1_G: Boolean;
        [InDataSet]
        FieldEditable2_G: Boolean;
        [InDataSet]
        FieldEditable3_G: Boolean;
        [InDataSet]
        FieldEditable4_G: Boolean;
        [InDataSet]
        FieldEditable5_G: Boolean;
        [InDataSet]
        FieldEditable6_G: Boolean;
        [InDataSet]
        FieldEditable7_G: Boolean;
        [InDataSet]
        FieldEditable8_G: Boolean;
        [InDataSet]
        FieldEditable9_G: Boolean;
        [InDataSet]
        FieldEditable10_G: Boolean;
        [InDataSet]
        FieldEditable11_G: Boolean;
        [InDataSet]
        FieldEditable12_G: Boolean;
        [InDataSet]
        FieldEditable13_G: Boolean;
        [InDataSet]
        FieldEditable14_G: Boolean;
        [InDataSet]
        FieldEditable15_G: Boolean;
        [InDataSet]
        FieldEditable16_G: Boolean;
        [InDataSet]
        FieldEditable17_G: Boolean;
        [InDataSet]
        FieldEditable18_G: Boolean;
        [InDataSet]
        FieldEditable19_G: Boolean;
        [InDataSet]
        FieldEditable20_G: Boolean;
        [InDataSet]
        FieldEditable21_G: Boolean;
        [InDataSet]
        FieldEditable22_G: Boolean;
        [InDataSet]
        FieldEditable23_G: Boolean;
        [InDataSet]
        FieldEditable24_G: Boolean;
        [InDataSet]
        FieldEditable25_G: Boolean;
        [InDataSet]
        FieldEditable26_G: Boolean;
        [InDataSet]
        FieldEditable27_G: Boolean;
        [InDataSet]
        FieldEditable28_G: Boolean;
        [InDataSet]
        FieldEditable29_G: Boolean;
        [InDataSet]
        FieldEditable30_G: Boolean;
        [InDataSet]
        FieldEditable31_G: Boolean;
        [InDataSet]
        FieldEditable32_G: Boolean;
        [InDataSet]
        FieldEditable33_G: Boolean;
        [InDataSet]
        FieldEditable34_G: Boolean;
        [InDataSet]
        FieldEditable35_G: Boolean;
        [InDataSet]
        FieldEditable36_G: Boolean;
        [InDataSet]
        FieldEditable37_G: Boolean;
        [InDataSet]
        FieldEditable38_G: Boolean;
        [InDataSet]
        FieldEditable39_G: Boolean;
        [InDataSet]
        FieldEditable40_G: Boolean;
        [InDataSet]
        FieldVisible2_G: Boolean;
        [InDataSet]
        FieldVisible3_G: Boolean;
        [InDataSet]
        FieldVisible4_G: Boolean;
        [InDataSet]
        FieldVisible5_G: Boolean;
        [InDataSet]
        FieldVisible6_G: Boolean;
        [InDataSet]
        FieldVisible7_G: Boolean;
        [InDataSet]
        FieldVisible8_G: Boolean;
        [InDataSet]
        FieldVisible9_G: Boolean;
        [InDataSet]
        FieldVisible10_G: Boolean;
        [InDataSet]
        FieldVisible11_G: Boolean;
        [InDataSet]
        FieldVisible12_G: Boolean;
        [InDataSet]
        FieldVisible13_G: Boolean;
        [InDataSet]
        FieldVisible14_G: Boolean;
        [InDataSet]
        FieldVisible15_G: Boolean;
        [InDataSet]
        FieldVisible16_G: Boolean;
        [InDataSet]
        FieldVisible17_G: Boolean;
        [InDataSet]
        FieldVisible18_G: Boolean;
        [InDataSet]
        FieldVisible19_G: Boolean;
        [InDataSet]
        FieldVisible20_G: Boolean;
        [InDataSet]
        FieldVisible21_G: Boolean;
        [InDataSet]
        FieldVisible22_G: Boolean;
        FieldVisible23_G: Boolean;
        [InDataSet]
        FieldVisible24_G: Boolean;
        [InDataSet]
        FieldVisible25_G: Boolean;
        [InDataSet]
        FieldVisible26_G: Boolean;
        [InDataSet]
        FieldVisible27_G: Boolean;
        [InDataSet]
        FieldVisible28_G: Boolean;
        [InDataSet]
        FieldVisible29_G: Boolean;
        [InDataSet]
        FieldVisible30_G: Boolean;
        [InDataSet]
        FieldVisible31_G: Boolean;
        [InDataSet]
        FieldVisible32_G: Boolean;
        [InDataSet]
        FieldVisible33_G: Boolean;
        [InDataSet]
        FieldVisible34_G: Boolean;
        [InDataSet]
        FieldVisible35_G: Boolean;
        [InDataSet]
        FieldVisible36_G: Boolean;
        [InDataSet]
        FieldVisible37_G: Boolean;
        [InDataSet]
        FieldVisible38_G: Boolean;
        [InDataSet]
        FieldVisible39_G: Boolean;
        [InDataSet]
        FieldVisible40_G: Boolean;
        "DisbandMatrixFromActionMenü_G": Boolean;

    procedure SetupMatrixForm()
    begin
        Rec.FilterGroup(2);
        Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size);
        Rec.FilterGroup(0);
    end;

    procedure CheckIfLineTypeEditable(MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Boolean
    begin
        exit(MatrixBuffer_PT."Line Type" = MatrixBuffer_PT."Line Type"::Quantity);
    end;

    procedure CheckIfLineTypeBold(MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Boolean
    begin
        exit(MatrixBuffer_PT."Line Type" in [MatrixBuffer_PT."Line Type"::Size, MatrixBuffer_PT."Line Type"::Total]);
    end;

    local procedure ModifyTempRecord()
    begin
        TempMatrixBuffer_GTT := Rec;
        TempMatrixBuffer_GTT."Line Modified" := true;
        TempMatrixBuffer_GTT.Modify();
    end;

    procedure SetTransferLine(TransferLine_PT: Record "Transfer Line")
    begin
        TransferLine_GT := TransferLine_PT;
    end;

    procedure UpdateTotals(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer)
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
    begin
        MatrixMgt_LC.CreateTotals(MatrixBuffer_PT, EntryNoSize_P);
        CurrPage.Update(false);
    end;

    procedure DisplaySizes()
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        IntegerBuffer_L: Integer;
    begin
        IntegerBuffer_L := MatrixMgt_LC.GetMaxSizeRange(TempMatrixBuffer_GTT);

        FieldVisible2_G := IntegerBuffer_L > 1;
        FieldVisible3_G := IntegerBuffer_L > 2;
        FieldVisible4_G := IntegerBuffer_L > 3;
        FieldVisible5_G := IntegerBuffer_L > 4;
        FieldVisible6_G := IntegerBuffer_L > 5;
        FieldVisible7_G := IntegerBuffer_L > 6;
        FieldVisible8_G := IntegerBuffer_L > 7;
        FieldVisible9_G := IntegerBuffer_L > 8;
        FieldVisible10_G := IntegerBuffer_L > 9;
        FieldVisible11_G := IntegerBuffer_L > 10;
        FieldVisible12_G := IntegerBuffer_L > 11;
        FieldVisible13_G := IntegerBuffer_L > 12;
        FieldVisible14_G := IntegerBuffer_L > 13;
        FieldVisible15_G := IntegerBuffer_L > 14;
        FieldVisible16_G := IntegerBuffer_L > 15;
        FieldVisible17_G := IntegerBuffer_L > 16;
        FieldVisible18_G := IntegerBuffer_L > 17;
        FieldVisible19_G := IntegerBuffer_L > 18;
        FieldVisible20_G := IntegerBuffer_L > 19;

        //FN ROP 19.06.18...
        FieldVisible21_G := IntegerBuffer_L > 20;
        FieldVisible22_G := IntegerBuffer_L > 21;
        FieldVisible23_G := IntegerBuffer_L > 22;
        FieldVisible24_G := IntegerBuffer_L > 23;
        FieldVisible25_G := IntegerBuffer_L > 24;
        FieldVisible26_G := IntegerBuffer_L > 25;
        FieldVisible27_G := IntegerBuffer_L > 26;
        FieldVisible28_G := IntegerBuffer_L > 27;
        FieldVisible29_G := IntegerBuffer_L > 28;
        FieldVisible30_G := IntegerBuffer_L > 29;
        FieldVisible31_G := IntegerBuffer_L > 30;
        FieldVisible32_G := IntegerBuffer_L > 31;
        FieldVisible33_G := IntegerBuffer_L > 32;
        FieldVisible34_G := IntegerBuffer_L > 33;
        FieldVisible35_G := IntegerBuffer_L > 34;
        FieldVisible36_G := IntegerBuffer_L > 35;
        FieldVisible37_G := IntegerBuffer_L > 36;
        FieldVisible38_G := IntegerBuffer_L > 37;
        FieldVisible39_G := IntegerBuffer_L > 38;
        FieldVisible40_G := IntegerBuffer_L > 39;
        // ...FN ROP 19.06.18
    end;

    local procedure SetFieldsEditable()
    var
        Editable_L: Boolean;
        LineEditable_L: Boolean;
    begin
        LineEditable_L := CheckIfLineTypeEditable(Rec);

        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 1"));
        FieldEditable1_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 2"));
        FieldEditable2_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 3"));
        FieldEditable3_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 4"));
        FieldEditable4_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 5"));
        FieldEditable5_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 6"));
        FieldEditable6_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 7"));
        FieldEditable7_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 8"));
        FieldEditable8_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 9"));
        FieldEditable9_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 10"));
        FieldEditable10_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 11"));
        FieldEditable11_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 12"));
        FieldEditable12_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 13"));
        FieldEditable13_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 14"));
        FieldEditable14_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 15"));
        FieldEditable15_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 16"));
        FieldEditable16_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 17"));
        FieldEditable17_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 18"));
        FieldEditable18_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 19"));
        FieldEditable19_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 20"));
        FieldEditable20_G := Editable_L;

        //FN ROP 19.06.18...
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 21"));
        FieldEditable21_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 22"));
        FieldEditable22_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 23"));
        FieldEditable23_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 24"));
        FieldEditable24_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 25"));
        FieldEditable25_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 26"));
        FieldEditable26_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 27"));
        FieldEditable27_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 28"));
        FieldEditable28_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 29"));
        FieldEditable29_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 30"));
        FieldEditable30_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 31"));
        FieldEditable31_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 32"));
        FieldEditable32_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 33"));
        FieldEditable33_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 34"));
        FieldEditable34_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 35"));
        FieldEditable35_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 36"));
        FieldEditable36_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 37"));
        FieldEditable37_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 38"));
        FieldEditable38_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 39"));
        FieldEditable39_G := Editable_L;
        Editable_L := LineEditable_L and
          MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 40"));
        FieldEditable40_G := Editable_L;
        // ...FN ROP 19.06.18
    end;

    local procedure FieldsOnFormat()
    begin
        FieldsEmphasize := CheckIfLineTypeBold(Rec);
    end;

    local procedure DisbandMatrix(AskConfirm_P: Boolean)
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        DisbandMatrixQst: Label 'Would you like to disband the Matrix?';
    begin
        //BEDAV SF 18.03.16
        if AskConfirm_P then
            if not Confirm(DisbandMatrixQst) then
                exit;
        MatrixMgt_LC.DisbandMatrixIntoTransferLine(TempMatrixBuffer_GTT, TransferLine_GT);

        TempMatrixBuffer_GTT.Reset();
        TempMatrixBuffer_GTT.DeleteAll();
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    var
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        // LW 07.02.2013
        if SizeCaptions_G[FieldNo_P] = '' then begin
            RecordRef_LRR.GetTable(Rec);
            FieldRef_LFR := RecordRef_LRR.Field(FieldNo_P + (Rec.FieldNo("Field 1") - 1));
            exit(FieldRef_LFR.Caption());
        end else
            exit(SizeCaptions_G[FieldNo_P]);
    end;
}

