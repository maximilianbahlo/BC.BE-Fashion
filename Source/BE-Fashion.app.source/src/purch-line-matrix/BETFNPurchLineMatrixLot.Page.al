/// <summary>
/// 
/// 
/// Modules: [purch-line-matrix]
/// </summary>
page 5079373 "BET FN Purch Line Matrix Lot"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV THK 29.12.15 - EK-Kopf übergeben
    //                    - Fkt. "Neue Zeile" überarbeitet
    // BEDAV THK 30.12.15 - Kred.-Farben in Farbpuffer befüllen
    // BEDAV THK 22.01.16 - Artikelnr. + Beschreibung sichtbar
    // BEDAV CLI 02.02.16 - PageActions 5079201, 5079202, 5079203, 5079205, 5079206 ersetzen Fkt. "Neue Zeile"
    // BEDAV CLI 09.03.16 - OnOpenPage-Trigger erweitert
    // BEDAV SF 18.03.16 neue Fkt. DisbandMatrix und Trigger OnClosePage() angefügt
    // beterna CLI 30.06.17 - auskommentierten Code vom 02.02.16 aus OnOpenPage-Trigger gelöscht
    // beterna ROP 27.06.18 - #1141, Field 21..Field 40

    Caption = 'Purch. Line Matrix Lot';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Matrix Buffer";
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Control1117300010)
            {
                ShowCaption = false;
                group(Control1119402014)
                {
                    ShowCaption = false;
                    field("Purch. Order No."; PurchaseHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the purchase order no.';
                        Caption = 'Purchase Order No.';
                        Editable = false;
                    }
                    field("Buy-from Vendor No."; PurchaseHeader_GT."Buy-from Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Buy-from Vendor No.';
                        Caption = 'Vendor No.';
                        Editable = false;
                    }
                    field("Buy-from Vendor Name"; PurchaseHeader_GT."Buy-from Vendor Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Buy-from Vendor Name.';
                        Caption = 'Name';
                        Editable = false;
                    }
                }
                group(Control1119402015)
                {
                    ShowCaption = false;
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                        Visible = ItemNoVisible_G;
                    }
                    field("Description 3"; Rec."Description 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description 3.';
                        Editable = false;
                        Visible = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Editable = false;
                        Visible = ItemDescriptionVisible_G;
                    }
                }
            }
            part(ColourBuffer_Ctrl; "BET FN Colour Entry Buffer")
            {
                ApplicationArea = All;
                Caption = 'Farben';
                ShowFilter = false;
                UpdatePropagation = SubPart;
            }
            repeater(Matrix)
            {
                Caption = 'Matrix';
                FreezeColumn = "Line Type";
                field(ItemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = ItemLineNoVisible_G;
                }
                field(ItemDescription; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Editable = false;
                    Visible = ItemLineDescriptionVisible_G;
                    Width = 30;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    Visible = false;
                    Width = 5;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Caption = 'Colour Description';
                    Editable = false;
                    Style = Favorable;
                    StyleExpr = Description2StyleExpr_G;
                    Width = 25;

                    trigger OnValidate()
                    begin
                        FillForAllColourCode(Rec);
                    end;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                    HideValue = SizeRunHide_G;
                    Width = 5;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                    Enabled = false;
                    Visible = false;
                }
                field("Delivery Date"; Rec."Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Date.';
                    Editable = false;
                    Enabled = false;
                    Visible = false;
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = false;
                }
                field("Discount %"; Rec."Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount %.';
                    Editable = false;
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = LineTypeEmphasize_G;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = Field1Emphasize_G;
                    Visible = Field1Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 1", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 1"));
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = Field2Emphasize_G;
                    Visible = Field2Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 2", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 2"));
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = Field3Emphasize_G;
                    Visible = Field3Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 3", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 3"));
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = Field4Emphasize_G;
                    Visible = Field4Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 4", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 4"));
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = Field5Emphasize_G;
                    Visible = Field5Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 5", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 5"));
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = Field6Emphasize_G;
                    Visible = Field6Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 6", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 6"));
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = Field7Emphasize_G;
                    Visible = Field7Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 7", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 7"));
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = Field8Emphasize_G;
                    Visible = Field8Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 8", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 8"));
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = Field9Emphasize_G;
                    Visible = Field9Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 9", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 9"));
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = Field10Emphasize_G;
                    Visible = Field10Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 10", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 10"));
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = Field11Emphasize_G;
                    Visible = Field11Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 11", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 11"));
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = Field12Emphasize_G;
                    Visible = Field12Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 12", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 12"));
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = Field13Emphasize_G;
                    Visible = Field13Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 13", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 13"));
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = Field14Emphasize_G;
                    Visible = Field14Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 14", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 14"));
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = Field15Emphasize_G;
                    Visible = Field15Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 15", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 15"));
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = Field16Emphasize_G;
                    Visible = Field16Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 16", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 16"));
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = Field17Emphasize_G;
                    Visible = Field16Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 17", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 17"));
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = Field18Emphasize_G;
                    Visible = Field18Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 18", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 18"));
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = Field19Emphasize_G;
                    Visible = Field19Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 19", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 19"));
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = Field20Emphasize_G;
                    Visible = Field20Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 20", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 20"));
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    Style = Strong;
                    StyleExpr = Field21Emphasize_G;
                    Visible = Field21Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 21", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 21"));
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = Strong;
                    StyleExpr = Field22Emphasize_G;
                    Visible = Field22Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 22", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 22"));
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = Strong;
                    StyleExpr = Field23Emphasize_G;
                    Visible = Field23Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 23", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 23"));
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = Strong;
                    StyleExpr = Field24Emphasize_G;
                    Visible = Field24Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 24", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 24"));
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = Strong;
                    StyleExpr = Field25Emphasize_G;
                    Visible = Field25Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 25", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 25"));
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = Strong;
                    StyleExpr = Field26Emphasize_G;
                    Visible = Field26Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 26", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 26"));
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = Strong;
                    StyleExpr = Field27Emphasize_G;
                    Visible = Field27Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 27", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 27"));
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = Strong;
                    StyleExpr = Field28Emphasize_G;
                    Visible = Field28Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 28", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 28"));
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = Strong;
                    StyleExpr = Field29Emphasize_G;
                    Visible = Field29Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 29", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 29"));
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = Strong;
                    StyleExpr = Field30Emphasize_G;
                    Visible = Field30Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 30", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 30"));
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Editable = Field31Editable_G;
                    Style = Strong;
                    StyleExpr = Field31Emphasize_G;
                    Visible = Field31Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 31", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 31"));
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Editable = Field32Editable_G;
                    Style = Strong;
                    StyleExpr = Field32Emphasize_G;
                    Visible = Field32Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 32", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 32"));
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Editable = Field33Editable_G;
                    Style = Strong;
                    StyleExpr = Field33Emphasize_G;
                    Visible = Field33Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 33", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 33"));
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Editable = Field34Editable_G;
                    Style = Strong;
                    StyleExpr = Field34Emphasize_G;
                    Visible = Field34Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 34", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 34"));
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Editable = Field35Editable_G;
                    Style = Strong;
                    StyleExpr = Field35Emphasize_G;
                    Visible = Field35Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 35", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 35"));
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Editable = Field36Editable_G;
                    Style = Strong;
                    StyleExpr = Field36Emphasize_G;
                    Visible = Field36Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 36", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 36"));
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Editable = Field37Editable_G;
                    Style = Strong;
                    StyleExpr = Field37Emphasize_G;
                    Visible = Field37Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 37", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 37"));
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Editable = Field38Editable_G;
                    Style = Strong;
                    StyleExpr = Field38Emphasize_G;
                    Visible = Field38Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 38", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 38"));
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Editable = Field39Editable_G;
                    Style = Strong;
                    StyleExpr = Field39Emphasize_G;
                    Visible = Field39Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 39", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 39"));
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Editable = Field40Editable_G;
                    Style = Strong;
                    StyleExpr = Field40Emphasize_G;
                    Visible = Field40Visible_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 40", (Rec."Line Type" = Rec."Line Type"::Quantity) or (Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base"));
                        ModifyTempRecord();

                        UpdateTotalsField(Rec.FieldNo("Field 40"));
                    end;
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                    Width = 8;
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Quantity.';
                    Editable = LotCountEditable_G;
                    Width = 8;

                    trigger OnValidate()
                    begin
                        UpdateFromLotQty(TempMatrixBuffer_GTT, Rec, xRec, Rec."Entry No. Size");
                    end;
                }
                field("Quantity Total"; Rec."Quantity Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = QuantityTotalEmphasize_G;
                    Visible = QuantityTotalVisible_G;
                }
                field("Amount Total"; Rec."Amount Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Total.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = AmountTotalEmphasize_G;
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
                    Tooltip = 'Disband Matrix';
                    Image = RefreshLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Alt+F7';

                    trigger OnAction()
                    begin
                        //ML FD 29.01.13...
                        // Bedav LW 31.05.2013 auskommentiert -> Farbthema  ...
                        /*
                        CurrPage.ColourBuffer_Ctrl.Page.GetColours(ColoursAssigned_GTT);
                        MatrixMgt_LC.SetColours(ColoursAssigned_GTT);
                         */
                        // ... Bedav LW 31.05.2013
                        //...ML FD 29.01.13


                        //BEDAV SF 18.03.16...
                        DisbandMatrix(false);
                        DisbandMatrixFromActionMenue_G := true;
                        //...BEDAV SF 18.03.16
                        //STATT:
                        /*
                        MatrixMgt_LC.SetPurchaseHeader(PurchaseHeader_GT); //BEDAV THK 17.12.15
                        MatrixMgt_LC.DisbandMatrixIntoPurchaseLine(Rec,PurchaseLine_GT);
                        */
                        //MatrixBufferTemp_GTT.Reset(); //ML FD 16.01.13
                        //MatrixBufferTemp_GTT.DeleteAll(); //ML FD 16.01.13
                        //CurrPage.EDITABLE(false); //ML FD 16.01.13
                        CurrPage.Close();

                    end;
                }
            }
            group(Refresh)
            {
                Caption = 'Refresh';
                action("Refresh Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Refresh Matrix';
                    Tooltip = 'Refresh Matrix';
                    Image = EditLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        CreateNewLine(1);
                    end;
                }
            }
            group(Create)
            {
                Caption = 'Create';
                action("Used Lots")
                {
                    ApplicationArea = All;
                    Caption = 'Used Lots';
                    Tooltip = 'Used Lots';
                    Image = ChangeToLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        CreateNewLine(2);
                    end;
                }
                action("New Lot Single Colour")
                {
                    ApplicationArea = All;
                    Caption = 'New Lot Single Colour';
                    Tooltip = 'New Lot Single Colour';
                    Image = NewLotProperties;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        CreateNewLine(3);
                    end;
                }
                action("New Lot Multi Colour")
                {
                    ApplicationArea = All;
                    Caption = 'New Lot Multi Colour';
                    Tooltip = 'New Lot Multi Colour';
                    Image = NewLotProperties;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        CreateNewLine(4);
                    end;
                }
                action("New Lot per Colour")
                {
                    ApplicationArea = All;
                    Caption = 'New Lot per Colour';
                    Tooltip = 'New Lot per Colour';
                    Image = NewLotProperties;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        CreateNewLine(5);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if TempMatrixBuffer_GTT.Get(Rec."Entry No. Size") and (Rec."Line Type" <> Rec."Line Type"::Space) then
            MatrixMgt_GC.UpdateSizeCaptions(SizeCaptions_G, TempMatrixBuffer_GTT)
        else
            Clear(SizeCaptions_G);
    end;

    trigger OnAfterGetRecord()
    var
        PictureMgt_LC: Codeunit "BET FN Picture Mgt";
        RecRef_LRR: RecordRef;
    begin
        SetFieldsEditable();
        CheckIfLineTypeBold(Rec);

        //FN ROP 03.07.18...
        SizeRunHide_G := not (Rec."Line Type" in [Rec."Line Type"::Quantity, Rec."Line Type"::"Quantity to Receive", Rec."Line Type"::"Quantity Lot Base", Rec."Line Type"::"Reference Size"]);
        //statt:SizeRunHide_G := NOT ("Line Type" IN["Line Type"::Quantity,"Line Type"::"Quantity to Receive","Line Type"::"Quantity Lot Base"]);
        // ...FN ROP 03.07.18

        Description2StyleExpr_G := Rec."Line Type" = Rec."Line Type"::Space;
        LotCountEditable_G := (Rec."Lot Code" <> '') and (Rec."Line Type" = Rec."Line Type"::Quantity);

        RecRef_LRR.GetTable(Rec);
        PictureMgt_LC.GetColourPicture(RecRef_LRR);
        RecRef_LRR.SetTable(Rec);
    end;

    trigger OnClosePage()
    begin
        //BEDAV SF 18.03.16...
        if not DisbandMatrixFromActionMenue_G then
            DisbandMatrix(true);
        //...BEDAV SF 18.03.16
    end;

    trigger OnInit()
    begin
        Field1Visible_G := true;
        Field2Visible_G := true;
        Field3Visible_G := true;
        Field4Visible_G := true;
        Field5Visible_G := true;
        Field6Visible_G := true;
        Field7Visible_G := true;
        Field8Visible_G := true;
        Field9Visible_G := true;
        Field10Visible_G := true;
        Field11Visible_G := true;
        Field12Visible_G := true;
        Field13Visible_G := true;
        Field14Visible_G := true;
        Field15Visible_G := true;
        Field16Visible_G := true;
        Field17Visible_G := true;
        Field18Visible_G := true;
        Field19Visible_G := true;
        Field20Visible_G := true;

        //FN ROP 27.06.18...
        Field21Visible_G := true;
        Field22Visible_G := true;
        Field23Visible_G := true;
        Field24Visible_G := true;
        Field25Visible_G := true;
        Field26Visible_G := true;
        Field27Visible_G := true;
        Field28Visible_G := true;
        Field29Visible_G := true;
        Field30Visible_G := true;
        Field31Visible_G := true;
        Field32Visible_G := true;
        Field33Visible_G := true;
        Field34Visible_G := true;
        Field35Visible_G := true;
        Field36Visible_G := true;
        Field37Visible_G := true;
        Field38Visible_G := true;
        Field39Visible_G := true;
        Field40Visible_G := true;
        // ...FN ROP 27.06.18

        QuantityTotalVisible_G := true;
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

        //FN ROP 27.06.18...
        Field21Editable_G := true;
        Field22Editable_G := true;
        Field23Editable_G := true;
        Field24Editable_G := true;
        Field25Editable_G := true;
        Field26Editable_G := true;
        Field27Editable_G := true;
        Field28Editable_G := true;
        Field29Editable_G := true;
        Field30Editable_G := true;
        Field31Editable_G := true;
        Field32Editable_G := true;
        Field33Editable_G := true;
        Field34Editable_G := true;
        Field35Editable_G := true;
        Field36Editable_G := true;
        Field37Editable_G := true;
        Field38Editable_G := true;
        Field39Editable_G := true;
        Field40Editable_G := true;
        // ...FN ROP 27.06.18
        ItemDescriptionVisible_G := true;
        ItemNoVisible_G := true;
        ItemLineNoVisible_G := true;          // BEDAV THK 22.01.16
        ItemLineDescriptionVisible_G := true; // BEDAV THK 22.01.16
    end;

    trigger OnOpenPage()
    var
        LotHeader_LT: Record "BET FN Lot Header";
        NextExtryNo_L: Integer;
    begin
        TempColourEntryBuffer_GTT.Reset();
        GetItemColours(PurchaseLine_GT);

        MatrixMgt_GC.SetPurchaseHeader(PurchaseHeader_GT); // BEDAV THK 29.12.15
        MatrixMgt_GC.SetColours(TempColourEntryBuffer_GTT);    // BEDAV THK 30.12.15
        if IsCompleteDocument_G then
            MatrixMgt_GC.CreateMatrixCompleteDocument(Rec, Database::"Purchase Line", PurchaseLine_GT."Document Type",
              PurchaseLine_GT."Document No.")
        else
            //BEDAV CLI 09.03.16 ...
            //statt:  IF PurchLinesExist() THEN
            //statt:  MatrixMgt_GC.CreateMatrixFromPurchaseLine(PurchaseLine_GT,Rec,IsCompleteDocument_G,ShowAllColours_G)
            if PurchLinesExist() then begin
                MatrixMgt_GC.CreateMatrixFromPurchaseLineSize(PurchaseLine_GT, Rec, NextExtryNo_L);
                LotHeader_LT.Reset();
                LotHeader_LT.SetRange("Item No.", PurchaseLine_GT."No.");
                if not LotHeader_LT.IsEmpty() then
                    MatrixMgt_GC.GetLotHeader(PurchaseLine_GT, Rec);
            end;
        //... BEDAV CLI 09.03.16

        TempMatrixBuffer_GTT.Copy(Rec, true);
        SetupMatrixForm();
        if PurchLinesExist() then
            DisplaySizes();

        DisbandMatrixFromActionMenue_G := false;//BEDAV SF 18.03.16
    end;

    var
        TempMatrixBuffer_GTT: Record "BET FN Matrix Buffer" temporary;
        PurchaseLine_GT: Record "Purchase Line";
        PurchaseHeader_GT: Record "Purchase Header";
        TempColourEntryBuffer_GTT: Record "BET FN Colour Entry Buffer" temporary;
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        SizeCaptions_G: array[40] of Code[30];
        IsCompleteDocument_G: Boolean;
        ShowAllColours_G: Boolean;
        [InDataSet]
        Field1Emphasize_G: Boolean;
        [InDataSet]
        Field2Emphasize_G: Boolean;
        [InDataSet]
        Field3Emphasize_G: Boolean;
        [InDataSet]
        Field4Emphasize_G: Boolean;
        [InDataSet]
        Field5Emphasize_G: Boolean;
        [InDataSet]
        Field6Emphasize_G: Boolean;
        [InDataSet]
        Field7Emphasize_G: Boolean;
        [InDataSet]
        Field8Emphasize_G: Boolean;
        [InDataSet]
        Field9Emphasize_G: Boolean;
        [InDataSet]
        Field10Emphasize_G: Boolean;
        [InDataSet]
        Field11Emphasize_G: Boolean;
        [InDataSet]
        Field12Emphasize_G: Boolean;
        [InDataSet]
        Field13Emphasize_G: Boolean;
        [InDataSet]
        Field14Emphasize_G: Boolean;
        [InDataSet]
        Field15Emphasize_G: Boolean;
        [InDataSet]
        Field16Emphasize_G: Boolean;
        [InDataSet]
        Field17Emphasize_G: Boolean;
        [InDataSet]
        Field18Emphasize_G: Boolean;
        [InDataSet]
        Field19Emphasize_G: Boolean;
        [InDataSet]
        Field20Emphasize_G: Boolean;
        [InDataSet]
        Field21Emphasize_G: Boolean;
        [InDataSet]
        Field22Emphasize_G: Boolean;
        [InDataSet]
        Field23Emphasize_G: Boolean;
        [InDataSet]
        Field24Emphasize_G: Boolean;
        [InDataSet]
        Field25Emphasize_G: Boolean;
        [InDataSet]
        Field26Emphasize_G: Boolean;
        [InDataSet]
        Field27Emphasize_G: Boolean;
        [InDataSet]
        Field28Emphasize_G: Boolean;
        [InDataSet]
        Field29Emphasize_G: Boolean;
        [InDataSet]
        Field30Emphasize_G: Boolean;
        [InDataSet]
        Field31Emphasize_G: Boolean;
        [InDataSet]
        Field32Emphasize_G: Boolean;
        [InDataSet]
        Field33Emphasize_G: Boolean;
        [InDataSet]
        Field34Emphasize_G: Boolean;
        [InDataSet]
        Field35Emphasize_G: Boolean;
        [InDataSet]
        Field36Emphasize_G: Boolean;
        [InDataSet]
        Field37Emphasize_G: Boolean;
        [InDataSet]
        Field38Emphasize_G: Boolean;
        [InDataSet]
        Field39Emphasize_G: Boolean;
        [InDataSet]
        Field40Emphasize_G: Boolean;
        LineTypeEmphasize_G: Boolean;
        [InDataSet]
        QuantityTotalEmphasize_G: Boolean;
        [InDataSet]
        AmountTotalEmphasize_G: Boolean;
        [InDataSet]
        ItemNoVisible_G: Boolean;
        [InDataSet]
        ItemDescriptionVisible_G: Boolean;
        [InDataSet]
        ItemLineNoVisible_G: Boolean;
        [InDataSet]
        ItemLineDescriptionVisible_G: Boolean;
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
        [InDataSet]
        QuantityTotalVisible_G: Boolean;
        Field1Visible_G: Boolean;
        [InDataSet]
        Field2Visible_G: Boolean;
        [InDataSet]
        Field3Visible_G: Boolean;
        [InDataSet]
        Field4Visible_G: Boolean;
        [InDataSet]
        Field5Visible_G: Boolean;
        [InDataSet]
        Field6Visible_G: Boolean;
        [InDataSet]
        Field7Visible_G: Boolean;
        [InDataSet]
        Field8Visible_G: Boolean;
        [InDataSet]
        Field9Visible_G: Boolean;
        [InDataSet]
        Field10Visible_G: Boolean;
        [InDataSet]
        Field11Visible_G: Boolean;
        [InDataSet]
        Field12Visible_G: Boolean;
        [InDataSet]
        Field13Visible_G: Boolean;
        [InDataSet]
        Field14Visible_G: Boolean;
        [InDataSet]
        Field15Visible_G: Boolean;
        [InDataSet]
        Field16Visible_G: Boolean;
        [InDataSet]
        Field17Visible_G: Boolean;
        [InDataSet]
        Field18Visible_G: Boolean;
        [InDataSet]
        Field19Visible_G: Boolean;
        [InDataSet]
        Field20Visible_G: Boolean;
        Field21Visible_G: Boolean;
        [InDataSet]
        Field22Visible_G: Boolean;
        [InDataSet]
        Field23Visible_G: Boolean;
        [InDataSet]
        Field24Visible_G: Boolean;
        [InDataSet]
        Field25Visible_G: Boolean;
        [InDataSet]
        Field26Visible_G: Boolean;
        [InDataSet]
        Field27Visible_G: Boolean;
        [InDataSet]
        Field28Visible_G: Boolean;
        [InDataSet]
        Field29Visible_G: Boolean;
        [InDataSet]
        Field30Visible_G: Boolean;
        [InDataSet]
        Field31Visible_G: Boolean;
        [InDataSet]
        Field32Visible_G: Boolean;
        [InDataSet]
        Field33Visible_G: Boolean;
        [InDataSet]
        Field34Visible_G: Boolean;
        [InDataSet]
        Field35Visible_G: Boolean;
        [InDataSet]
        Field36Visible_G: Boolean;
        [InDataSet]
        Field37Visible_G: Boolean;
        [InDataSet]
        Field38Visible_G: Boolean;
        [InDataSet]
        Field39Visible_G: Boolean;
        [InDataSet]
        Field40Visible_G: Boolean;
        LotCountEditable_G: Boolean;
        SizeRunHide_G: Boolean;
        Description2StyleExpr_G: Boolean;
        DisbandMatrixFromActionMenue_G: Boolean;

    [Scope('OnPrem')]
    procedure SetupMatrixForm()
    begin
        Rec.FilterGroup(2);
        Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size);
        Rec.FilterGroup(0);

        PurchaseHeader_GT.Get(PurchaseLine_GT."Document Type", PurchaseLine_GT."Document No.");
        CurrPage.Editable(PurchaseHeader_GT.Status = PurchaseHeader_GT.Status::Open);

        ItemNoVisible_G := not IsCompleteDocument_G;          // BEDAV THK 22.01.16 NOT
        ItemDescriptionVisible_G := not IsCompleteDocument_G; // BEDAV THK 22.01.16 NOT
        ItemLineNoVisible_G := IsCompleteDocument_G;          // BEDAV THK 22.01.16
        ItemLineDescriptionVisible_G := IsCompleteDocument_G; // BEDAV THK 22.01.16
    end;

    [Scope('OnPrem')]
    procedure CheckIfLineTypeBold(MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Boolean
    var
        Emphasize_L: Boolean;
    begin
        Emphasize_L := MatrixBuffer_PT."Line Type" in [MatrixBuffer_PT."Line Type"::Size, MatrixBuffer_PT."Line Type"::Total, MatrixBuffer_PT."Line Type"::Space];

        Field1Emphasize_G := Emphasize_L;
        Field2Emphasize_G := Emphasize_L;
        Field3Emphasize_G := Emphasize_L;
        Field4Emphasize_G := Emphasize_L;
        Field5Emphasize_G := Emphasize_L;
        Field6Emphasize_G := Emphasize_L;
        Field7Emphasize_G := Emphasize_L;
        Field8Emphasize_G := Emphasize_L;
        Field9Emphasize_G := Emphasize_L;
        Field10Emphasize_G := Emphasize_L;

        Field11Emphasize_G := Emphasize_L;
        Field12Emphasize_G := Emphasize_L;
        Field13Emphasize_G := Emphasize_L;
        Field14Emphasize_G := Emphasize_L;
        Field15Emphasize_G := Emphasize_L;
        Field16Emphasize_G := Emphasize_L;
        Field17Emphasize_G := Emphasize_L;
        Field18Emphasize_G := Emphasize_L;
        Field19Emphasize_G := Emphasize_L;
        Field20Emphasize_G := Emphasize_L;

        Field21Emphasize_G := Emphasize_L;
        Field22Emphasize_G := Emphasize_L;
        Field23Emphasize_G := Emphasize_L;
        Field24Emphasize_G := Emphasize_L;
        Field25Emphasize_G := Emphasize_L;
        Field26Emphasize_G := Emphasize_L;
        Field27Emphasize_G := Emphasize_L;
        Field28Emphasize_G := Emphasize_L;
        Field29Emphasize_G := Emphasize_L;
        Field30Emphasize_G := Emphasize_L;

        Field31Emphasize_G := Emphasize_L;
        Field32Emphasize_G := Emphasize_L;
        Field33Emphasize_G := Emphasize_L;
        Field34Emphasize_G := Emphasize_L;
        Field35Emphasize_G := Emphasize_L;
        Field36Emphasize_G := Emphasize_L;
        Field37Emphasize_G := Emphasize_L;
        Field38Emphasize_G := Emphasize_L;
        Field39Emphasize_G := Emphasize_L;
        Field40Emphasize_G := Emphasize_L;

        QuantityTotalEmphasize_G := Emphasize_L;
        AmountTotalEmphasize_G := Emphasize_L;
        LineTypeEmphasize_G := Emphasize_L;

        exit(Emphasize_L);
    end;

    local procedure ModifyTempRecord()
    begin
        Rec."Line Modified" := true;
        Rec.Modify();
    end;

    [Scope('OnPrem')]
    procedure SetPurchaseLine(PurchaseLine_PT: Record "Purchase Line"; IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean)
    begin
        PurchaseLine_GT := PurchaseLine_PT;
        IsCompleteDocument_G := IsCompleteDocument_P;
        ShowAllColours_G := ShowAllColours_P;
        PurchaseHeader_GT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No."); // BEDAV THK 29.12.15
    end;

    [Scope('OnPrem')]
    procedure UpdateTotals(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer)
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
    begin
        MatrixMgt_LC.CreateTotals(MatrixBuffer_PT, EntryNoSize_P);
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure DisplaySizes()
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        IntegerBuffer_L: Integer;
    begin
        IntegerBuffer_L := MatrixMgt_LC.GetMaxSizeRange(TempMatrixBuffer_GTT);

        QuantityTotalVisible_G := IntegerBuffer_L > 1;
        Field1Visible_G := IntegerBuffer_L > 0;
        Field2Visible_G := IntegerBuffer_L > 1;
        Field3Visible_G := IntegerBuffer_L > 2;
        Field4Visible_G := IntegerBuffer_L > 3;
        Field5Visible_G := IntegerBuffer_L > 4;
        Field6Visible_G := IntegerBuffer_L > 5;
        Field7Visible_G := IntegerBuffer_L > 6;
        Field8Visible_G := IntegerBuffer_L > 7;
        Field9Visible_G := IntegerBuffer_L > 8;
        Field10Visible_G := IntegerBuffer_L > 9;

        Field11Visible_G := IntegerBuffer_L > 10;
        Field12Visible_G := IntegerBuffer_L > 11;
        Field13Visible_G := IntegerBuffer_L > 12;
        Field14Visible_G := IntegerBuffer_L > 13;
        Field15Visible_G := IntegerBuffer_L > 14;
        Field16Visible_G := IntegerBuffer_L > 15;
        Field17Visible_G := IntegerBuffer_L > 16;
        Field18Visible_G := IntegerBuffer_L > 17;
        Field19Visible_G := IntegerBuffer_L > 18;
        Field20Visible_G := IntegerBuffer_L > 19;

        Field21Visible_G := IntegerBuffer_L > 20;
        Field22Visible_G := IntegerBuffer_L > 21;
        Field23Visible_G := IntegerBuffer_L > 22;
        Field24Visible_G := IntegerBuffer_L > 23;
        Field25Visible_G := IntegerBuffer_L > 24;
        Field26Visible_G := IntegerBuffer_L > 25;
        Field27Visible_G := IntegerBuffer_L > 26;
        Field28Visible_G := IntegerBuffer_L > 27;
        Field29Visible_G := IntegerBuffer_L > 28;
        Field30Visible_G := IntegerBuffer_L > 29;

        Field31Visible_G := IntegerBuffer_L > 30;
        Field32Visible_G := IntegerBuffer_L > 31;
        Field33Visible_G := IntegerBuffer_L > 32;
        Field34Visible_G := IntegerBuffer_L > 33;
        Field35Visible_G := IntegerBuffer_L > 34;
        Field36Visible_G := IntegerBuffer_L > 35;
        Field37Visible_G := IntegerBuffer_L > 36;
        Field38Visible_G := IntegerBuffer_L > 37;
        Field39Visible_G := IntegerBuffer_L > 38;
        Field40Visible_G := IntegerBuffer_L > 39;
    end;

    local procedure SetFieldsEditable()
    begin
        Field1Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 1"));
        Field2Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 2"));
        Field3Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 3"));
        Field4Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 4"));
        Field5Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 5"));
        Field6Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 6"));
        Field7Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 7"));
        Field8Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 8"));
        Field9Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 9"));
        Field10Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 10"));
        Field11Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 11"));
        Field12Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 12"));
        Field13Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 13"));
        Field14Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 14"));
        Field15Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 15"));
        Field16Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 16"));
        Field17Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 17"));
        Field18Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 18"));
        Field19Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 19"));
        Field20Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 20"));

        Field21Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 21"));
        Field22Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 22"));
        Field23Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 23"));
        Field24Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 24"));
        Field25Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 25"));
        Field26Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 26"));
        Field27Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 27"));
        Field28Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 28"));
        Field29Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 29"));
        Field30Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 30"));
        Field31Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 31"));
        Field32Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 32"));
        Field33Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 33"));
        Field34Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 34"));
        Field35Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 35"));
        Field36Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 36"));
        Field37Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 37"));
        Field38Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 38"));
        Field39Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 39"));
        Field40Editable_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBuffer_GTT, Rec, Rec.FieldNo("Field 40"));
    end;

    [Scope('OnPrem')]
    procedure UpdateTotalsField(FieldNo_P: Integer)
    var
        TempMatrixBufferTemp_LTT: Record "BET FN Matrix Buffer" temporary;
    begin
        MatrixMgt_GC.CreateTotalsForField(Rec, Rec."Entry No. Size", xRec, FieldNo_P);

        //Lotsummen neu rechnen
        if Rec."Line Type" = Rec."Line Type"::"Quantity Lot Base" then begin
            TempMatrixBufferTemp_LTT.Copy(TempMatrixBuffer_GTT, true);
            TempMatrixBufferTemp_LTT.Reset();
            TempMatrixBufferTemp_LTT.SetRange("Item No.", Rec."Item No.");
            TempMatrixBufferTemp_LTT.SetRange("Lot Code", Rec."Lot Code");
            TempMatrixBufferTemp_LTT.SetRange(Colour, Rec.Colour);
            TempMatrixBufferTemp_LTT.SetRange("Line Type", TempMatrixBufferTemp_LTT."Line Type"::Quantity);
            if TempMatrixBufferTemp_LTT.FindFirst() then
                MatrixMgt_GC.UpdateLineFromLot(TempMatrixBuffer_GTT, TempMatrixBufferTemp_LTT, TempMatrixBufferTemp_LTT, Rec."Entry No. Size", true);
        end;

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure UpdateFromLotQty(var MatrixBufferTemp_PT: Record "BET FN Matrix Buffer"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; xMatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer)
    begin
        MatrixMgt_GC.UpdateLineFromLot(MatrixBufferTemp_PT, MatrixBuffer_PT, xMatrixBuffer_PT, EntryNoSize_P, false);
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CreateNewLine(HowCreate_P: Integer)
    var
        HowCreate_L: Integer;
        NextExtryNo_L: Integer;
        CreationLbl: Label 'Single Quantity,Used Lots,New Lot single colour,New Lot multi colour,New Lot per colour';
    begin
        // BEDAV THK 29.12.15 überarbeitet
        if not CurrPage.Editable() then
            exit;

        CurrPage.ColourBuffer_Ctrl.Page.GetColours(TempColourEntryBuffer_GTT);
        TempColourEntryBuffer_GTT.Reset();
        if TempColourEntryBuffer_GTT.IsEmpty() then
            exit;

        MatrixMgt_GC.SetColours(TempColourEntryBuffer_GTT);
        MatrixMgt_GC.SetPurchLine(PurchaseLine_GT);

        Clear(HowCreate_L);
        if HowCreate_P <> 0 then
            HowCreate_L := HowCreate_P
        else
            HowCreate_L := StrMenu(CreationLbl, 1);

        case HowCreate_L of
            1:
                MatrixMgt_GC.CreateMatrixFromPurchaseLineSize(PurchaseLine_GT, Rec, NextExtryNo_L);
            2:
                MatrixMgt_GC.GetLotHeader(PurchaseLine_GT, Rec);
            3, 4, 5:
                MatrixMgt_GC.CreateLotFromPurchaseMatrix(Rec, PurchaseLine_GT, HowCreate_L);
        end;

        TempMatrixBuffer_GTT.Reset();
        TempMatrixBuffer_GTT.SetRange("Line Type", TempMatrixBuffer_GTT."Line Type"::Quantity);
        DisplaySizes();
        SetupMatrixForm();
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure FillForAllColourCode(Rec_PT: Record "BET FN Matrix Buffer")
    var
        Colours_LT: Record "BET FN Colour";
        ColourDescription_L: Text[30];
    begin
        TempMatrixBuffer_GTT.Reset();
        TempMatrixBuffer_GTT.SetRange(Colour, Rec_PT.Colour);

        if Colours_LT.Get(Rec_PT.Colour) then  // BEDAV USC 16.10.15
            ColourDescription_L := Colours_LT.Description;

        if TempMatrixBuffer_GTT.Find('-') and (TempMatrixBuffer_GTT.Count() > 1) then begin
            repeat
                TempMatrixBuffer_GTT."Statistic Colour Code" := Rec_PT."Statistic Colour Code";  // BEDAV USC 16.10.15
                TempMatrixBuffer_GTT."Description 2" := ColourDescription_L;

                TempMatrixBuffer_GTT.Modify();
            until TempMatrixBuffer_GTT.Next() = 0;
            MatrixMgt_GC.CopyMatrixBufferTemp(TempMatrixBuffer_GTT, Rec);

            Rec.FilterGroup(2);
            Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size);
            Rec.FilterGroup(0);
            CurrPage.Update(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetColourDescription(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        if ColoursAssigned_LT.Get(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour) then
            MatrixBuffer_PT.Validate("Description 2", ColoursAssigned_LT."Colour Description");
    end;

    [Scope('OnPrem')]
    procedure GetItemColours(var PurchLine_PT: Record "Purchase Line")
    var
        PurchHeader_LT: Record "Purchase Header";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
    begin
        TempColourEntryBuffer_GTT.Reset();
        TempColourEntryBuffer_GTT.DeleteAll();

        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");
        if ColoursAssigned_LT.Find('-') then begin
            PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");

            repeat
                TempColourEntryBuffer_GTT.Init();
                TempColourEntryBuffer_GTT.TransferFields(ColoursAssigned_LT);

                TempColourEntryBuffer_GTT.Validate("Statistic Colour Code", ColoursAssigned_LT."Statistic Colour Code"); // BEDAV THK 29.12.15
                                                                                                                         //ColourEntryBuffer_GTT.Validate("Statistic Colour Code");  // BEDAV USC 16.10.15                   // BEDAV THK 29.12.15
                TempColourEntryBuffer_GTT."Colour Description" := ColoursAssigned_LT."Colour Description";

                // BEDAV THK 30.12.15...
                TempColourEntryBuffer_GTT."Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                VendorColoursAssigned_LT.Reset();
                VendorColoursAssigned_LT.SetRange("Item No.", ColoursAssigned_LT."Item No.");
                VendorColoursAssigned_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                VendorColoursAssigned_LT.SetRange("Vendor No.", PurchLine_PT."Buy-from Vendor No.");
                if VendorColoursAssigned_LT.FindFirst() then begin
                    TempColourEntryBuffer_GTT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                    TempColourEntryBuffer_GTT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                end;
                // ...BEDAV THK 30.12.15

                TempColourEntryBuffer_GTT.Insert();
            until ColoursAssigned_LT.Next() = 0;
        end;

        CurrPage.ColourBuffer_Ctrl.Page.SetItem(PurchLine_PT."No.");
        CurrPage.ColourBuffer_Ctrl.Page.SetColours(TempColourEntryBuffer_GTT);
        CurrPage.ColourBuffer_Ctrl.Page.SetOrderNo(PurchLine_PT."Document No.");
    end;

    [Scope('OnPrem')]
    procedure PurchLinesExist(): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchaseLine_GT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchaseLine_GT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", PurchaseLine_GT."No.");
        //PurchLine_LT.SetFilter("Variant Code",'<>%1',''); // BEDAV THK 22.01.16
        exit(not PurchLine_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaptions_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaptions_G[FieldNo_P]);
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

        MatrixMgt_LC.SetPurchaseHeader(PurchaseHeader_GT);
        MatrixMgt_LC.DisbandMatrixIntoPurchaseLine(Rec, PurchaseLine_GT);
    end;
}

