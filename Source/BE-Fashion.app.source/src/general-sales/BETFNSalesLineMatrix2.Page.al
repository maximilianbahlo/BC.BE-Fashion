/// <summary>
/// 
/// 
/// Modules: [general-sales]
/// </summary>
page 5079313 "BET FN Sales Line Matrix 2"
{
    // BEDAV   SF 18.03.16  neue Fkt. DisbandMatrix und Trigger OnClosePage() angefügt
    // BEDAV   DAN 13.02.17 PageType von Worksheet auf ListPlus geändert + Repeater in Gruppe (wg. Darstellung im Webbrowser)
    // BEDAV   DAN 13.02.17 Sichtbarkeit Gruppe Verfügbarkeitsinformation analog der Subform Verfügbarkeit
    // beterna DAN 05.05.17 #811 Umstellung auf echte temporäre Page + Optimierung
    // beterna THK 07.07.17 - #869: Lagerort aus markierter Zeile berücksichtigen
    // beterna ROP 11.06.18 - #1141: "Field 21".."Field 40",Anp. Fkt. CheckAvailability
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert
    //                                   - "Quantity TotalVisible" -> QuantityTotalVisible_G
    //                                   - "Quantity TotalEmphasize" -> QuantityTotalEmphasize_G
    //                                   - "Amount TotalEmphasize" -> AmountTotalEmphasize_G

    Caption = 'Sales Line Matrix';
    DataCaptionExpression = ShowCaption();
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Matrix Buffer";
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                ShowCaption = false;
                field(IgnoreAvail; SuspendAvailCheck_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the availability is ignored.';
                    Caption = 'Ignore availability';
                    Visible = SubFormVisible;
                }
            }
            group("Availability Information")
            {
                Caption = 'Availability Information';
                Visible = SubFormVisible;
                part(SubForm; "BET FN Availability Info")
                {
                    ApplicationArea = All;
                    SubPageView = SORTING("Source Type", "Source Document Type", "Source Document No.", "Item No.", "Size Run", Colour, "Line No.")
                                  WHERE("Line Type" = FILTER(<> Size));
                    Visible = SubFormVisible;
                }
            }
            group(Lines)
            {
                Caption = 'Lines';
                repeater(TableBox)
                {
                    Caption = 'Erfassung';
                    FreezeColumn = "Line Type";
                    field(ItemNo; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                        Visible = ItemNoVisible;
                    }
                    field(ItemDescription; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                        Editable = false;
                        Visible = ItemDescriptionVisible;
                    }
                    field(Colour; Rec.Colour)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Editable = false;
                        Width = 8;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            MatrixMgt_GC.LookupVendorColours(Rec);
                        end;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.CheckIfColourIsToCreate(Rec);
                        end;
                    }
                    field("Description 2"; Rec."Description 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Description.';
                        Caption = 'Colour Description';
                        Editable = false;
                        Width = 15;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Editable = false;
                    }
                    field("Location Code"; Rec."Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Code.';
                        Editable = false;
                    }
                    field("Delivery Date"; Rec."Delivery Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Delivery Date.';
                        Editable = false;
                    }
                    field(Price; Rec.Price)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Price.';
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
                    }
                    field("Field 1"; Rec."Field 1")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 1.';
                        CaptionClass = GetCaptionClassValue(1);
                        Editable = FieldEditable1_G;
                        Style = Strong;
                        StyleExpr = FieldsEmphasize;
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 1", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 1"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 2", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 2"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 3", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 3"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 4", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 4"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 5", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 5"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 6", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 6"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 7", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 7"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 8", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 8"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 9", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 9"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 10", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 10"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 11", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 11"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 12", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 12"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 13", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 13"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 14", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 14"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 15", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 15"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 16", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 16"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 17", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 17"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 18", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 18"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 19", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 19"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 20", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 20"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 21", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 21"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 22", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 22"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 23", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 23"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 24", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 24"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 25", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 25"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 26", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 26"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 27", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 27"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 28", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 28"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 29", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 29"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 30", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 30"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 31", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 31"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 32", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 32"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 33", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 33"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 34", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 34"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 35", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 35"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 36", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 36"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 37", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 37"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 38", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 38"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 39", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 39"));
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
                        Width = 5;

                        trigger OnValidate()
                        begin
                            MatrixMgt_GC.FormatValue(Rec."Field 40", Rec."Line Type" = Rec."Line Type"::Quantity);
                            FieldOnAfterValidate(Rec.FieldNo("Field 40"));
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
        area(factboxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = false;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = false;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'F&unctions';
                Visible = FnBtnVisible;
                action("Delete quantities for date")
                {
                    ApplicationArea = All;
                    Caption = 'Delete quantities for date';
                    Tooltip = 'Delete quantities for date';
                    Image = DeleteQtyToHandle;
                    Visible = FnBtnVisible;

                    trigger OnAction()
                    begin
                        CallDeleteQuantitiesForDate();
                    end;
                }
                action("Disband Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Disband Matrix';
                    Tooltip = 'Disband the matrix and apply the changes to the source document';
                    Image = RefreshLines;
                    ShortCutKey = 'Alt+M';
                    Visible = FnBtnVisible;

                    trigger OnAction()
                    begin
                        //BEDAV SF 18.03.16...
                        if DisbandMatrix(false) then begin
                            MatrixDisbandedFromActionMenu := true;
                            //...BEDAV SF 18.03.16
                            //STATT:
                            /*
                            MatrixMgt_LC.DisbandMatrixIntoSalesLine(MatrixBufferTemp_GTT,SalesLine_GT);
                            
                            MatrixBufferTemp_GTT.Reset();
                            MatrixBufferTemp_GTT.DeleteAll();
                            CurrPage.EDITABLE(false);
                            */
                            CurrPage.Close();
                        end;
                    end;
                }
            }
            action(AvailabilityBtn)
            {
                ApplicationArea = All;
                Caption = 'Availability';
                Tooltip = 'Availability';
                Image = ItemAvailbyLoc;
                Visible = AvailabilityBtnVisible;

                trigger OnAction()
                var
                    AvailabilityEditing_LP: Page "BET FN Availability Editing";
                begin
                    //TODO: Andere Page anpassen
                    if Rec."Line Type" = Rec."Line Type"::Quantity then begin
                        AvailabilityEditing_LP.SetFormParameters(SalesLine_GT, Rec, TempMatrixBufferForProcesses_GTT);
                        AvailabilityEditing_LP.SetSuspendAvailCheck(SuspendAvailCheck_G);
                        AvailabilityEditing_LP.RunModal();

                        if AvailabilityEditing_LP.GetHasChanged() then
                            AvailabilityEditing_LP.GetUpdatedMatrixBuffer(TempMatrixBufferForProcesses_GTT);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Delete quantities for date_Promoted"; "Delete quantities for date")
                {
                }
                actionref("Disband Matrix_Promoted"; "Disband Matrix")
                {
                }
                actionref(AvailabilityBtn_Promoted; AvailabilityBtn)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        //TODO: Optimierung prüfen, nur bei Wechsel des Größengangs notwendig (andere Entry No. Size)
        TempMatrixBufferForProcesses_GTT.Get(Rec."Entry No. Size");
        MatrixMgt_GC.UpdateSizeCaptions(SizeCaptions_G, TempMatrixBufferForProcesses_GTT);

        if Rec.GetPosition() <> MatrixBuffer_GT.GetPosition() then begin
            if ((Rec."Item No." <> MatrixBuffer_GT."Item No.") or (Rec.Colour <> MatrixBuffer_GT.Colour) or
                // beterna THK 07.07.17...
                (Rec."Location Code" <> MatrixBuffer_GT."Location Code") or
                // ...beterna THK 07.07.17
                (Rec."Size Run" <> MatrixBuffer_GT."Size Run")) and not IsWithoutAvailability() then
                CallAvailabilityInfo('', Rec, SalesLine_GT, false);
            MatrixBuffer_GT := Rec;
            MatrixBuffer_GT.SetPosition(Rec.GetPosition());
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        SetFieldsEditable();
        FieldsFormat();
        QuantityTotalOnFormat();
        AmountTotalOnFormat();
    end;

    trigger OnClosePage()
    begin
        //BEDAV SF 18.03.16...
        if not MatrixDisbandedFromActionMenu then
            if DisbandMatrix(true) then;
        //...BEDAV SF 18.03.16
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

        //FN ROP 11.06.18...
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
        // ...FN ROP 11.06.18

        QuantityTotalVisible_G := true;
        AvailabilityBtnVisible := true;
        FnBtnVisible := true;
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

        //FN ROP 11.06.18...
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
        // ...FN ROP 11.06.18

        ItemDescriptionVisible := true;
        ItemNoVisible := true;
        SubFormVisible := true;

        MatrixDisbandedFromActionMenu := false; //BEDAV SF 18.03.16
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //TODO: Prüfen wie das funktioniert: PurchMatrixLine beo SLS-Matrix
        if CurrPage.Editable() then
            // beterna DAN 05.05.2017 ActiveFieldNo_G nicht verwendbar
            //MatrixMgt_GC.SetUpNewPurchMatrixLine(Rec,xRec,MatrixBufferTemp_GTT,ActiveFieldNo_G);
            MatrixMgt_GC.SetUpNewPurchMatrixLine(Rec, xRec, TempMatrixBufferForProcesses_GTT, 0);
        // ..beterna DAN 05.05.2017
    end;

    trigger OnOpenPage()
    var
        IsHandled: Boolean;
    begin
        if IsCompleteDocument_G then
            MatrixMgt_GC.CreateMatrixCompleteDocument(Rec, Database::"Sales Line", SalesLine_GT."Document Type",
              SalesLine_GT."Document No.")
        else
            MatrixMgt_GC.CreateMatrixFromSalesLine(SalesLine_GT, Rec, IsCompleteDocument_G, ShowAllColours_G);

        Rec.Reset();  // beterna DAN 09.08.17
        TempMatrixBufferForProcesses_GTT.Copy(Rec, true);  //beterna DAN 05.05.17 temp. Tabelle für Prozesse/Prüfungen etc.
        SetupMatrixForm();
        DisplaySizes();

        IsHandled := false;
        OnBeforeSetSuspendAvailabilityCheck(SalesHeader_GT, SuspendAvailCheck_G, IsHandled);
        if not IsHandled then
            SuspendAvailCheck_G := IsWithoutAvailability();
    end;

    var
        TempMatrixBufferForProcesses_GTT: Record "BET FN Matrix Buffer" temporary;
        SalesHeader_GT: Record "Sales Header";
        SalesLine_GT: Record "Sales Line";
        MatrixBuffer_GT: Record "BET FN Matrix Buffer";
        TempAvailabilityMatrixLine_GTT: Record "BET FN Availability Matrix Ln" temporary;
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        SizeCaptions_G: array[40] of Code[30];
        IsCompleteDocument_G: Boolean;
        ShowAllColours_G: Boolean;
        IsAvailCheck_G: Boolean;
        IsCalledFromSalesLine_G: Boolean;
        SuspendAvailCheck_G: Boolean;
        [InDataSet]
        FieldsEmphasize: Boolean;
        [InDataSet]
        QuantityTotalEmphasize_G: Boolean;
        [InDataSet]
        AmountTotalEmphasize_G: Boolean;
        [InDataSet]
        SubFormVisible: Boolean;
        [InDataSet]
        ItemNoVisible: Boolean;
        [InDataSet]
        ItemDescriptionVisible: Boolean;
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
        FnBtnVisible: Boolean;
        [InDataSet]
        AvailabilityBtnVisible: Boolean;
        [InDataSet]
        QuantityTotalVisible_G: Boolean;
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
        [InDataSet]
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
        MatrixDisbandedFromActionMenu: Boolean;
        MaxSizes_G: Integer;

    procedure SetupMatrixForm()
    begin
        Rec.FilterGroup(2);
        Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size);
        Rec.FilterGroup(0);

        SalesHeader_GT.Get(SalesLine_GT."Document Type", SalesLine_GT."Document No.");
        CurrPage.Editable(SalesHeader_GT.Status = SalesHeader_GT.Status::Open);

        FnBtnVisible := SalesHeader_GT.Status = SalesHeader_GT.Status::Open;
        AvailabilityBtnVisible := (SalesHeader_GT.Status = SalesHeader_GT.Status::Open) and not IsWithoutAvailability();

        ItemNoVisible := IsCompleteDocument_G;
        ItemDescriptionVisible := IsCompleteDocument_G;

        SubFormVisible := not IsWithoutAvailability();
    end;

    procedure CheckIfLineTypeEditable(MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Boolean
    begin
        exit(MatrixBuffer_PT."Line Type" = MatrixBuffer_PT."Line Type"::Quantity);
    end;

    procedure CheckIfLineTypeBold(MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Boolean
    begin
        exit(MatrixBuffer_PT."Line Type" in [MatrixBuffer_PT."Line Type"::Size, MatrixBuffer_PT."Line Type"::Total]);
    end;

    procedure SetSalesLine(SalesLine_PT: Record "Sales Line"; IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean): Boolean
    begin
        SalesLine_GT := SalesLine_PT;
        IsCompleteDocument_G := IsCompleteDocument_P;
        ShowAllColours_G := ShowAllColours_P;
        exit(true);
    end;

    procedure UpdateTotals(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer)
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
    begin
        MatrixMgt_LC.CreateTotals(MatrixBuffer_PT, EntryNoSize_P);

        // beterna DAN 05.05.17 nur so funktioniert TAB und ENTER
        Rec.Get(Rec."Entry No.");
        //CurrPage.Update(false);
        // ..beterna DAN 05.05.17
    end;

    procedure DisplaySizes()
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        IntegerBuffer_L: Integer;
    begin
        //Todo: MaxSize global speichern, dann an anderer Stelle nutzbar um Prüfungen zu verhindern für alle 20 Felder
        IntegerBuffer_L := MatrixMgt_LC.GetMaxSizeRange(Rec);

        QuantityTotalVisible_G := IntegerBuffer_L > 1;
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

        //FN ROP 11.06.18...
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
        // ...FN ROP 11.06.18

        MaxSizes_G := IntegerBuffer_L; // beterna DAN 05.05.17 zur optimierten Verwendung an anderer Stelle
    end;

    procedure CallDeleteQuantitiesForDate()
    var
        TempInteger_LTT: Record "Integer" temporary;
    begin
        MatrixMgt_GC.DeleteQuantitiesForShpmtDate(TempMatrixBufferForProcesses_GTT, Rec."Delivery Date", Rec."Delivery Date 2", TempInteger_LTT);

        TempInteger_LTT.Reset();
        if TempInteger_LTT.Find('-') then
            repeat
                UpdateTotals(TempMatrixBufferForProcesses_GTT, TempInteger_LTT.Number);
            until TempInteger_LTT.Next() = 0;
    end;


    procedure IsWithoutAvailability(): Boolean
    var
        OrderType_LT: Record "BET FN Order Type";
        IsHandled: Boolean;
        NotShowAvailability_L: Boolean;
    begin
        IsHandled := false;
        OnShowAvailabilityInMatrix(NotShowAvailability_L, IsHandled);
        if IsHandled then
            exit(NotShowAvailability_L);

        exit(IsCompleteDocument_G or (not OrderType_LT.Get(OrderType_LT.Type::Sale, SalesHeader_GT."BET FN Order Type Variable") or not
          OrderType_LT."Check Availability"));
    end;

    procedure CallAvailabilityInfo(SizeCode_P: Code[10]; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var SalesLine_PT: Record "Sales Line"; CalledFromSalesLine_P: Boolean)
    var
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        AvailabilityInformation_LP: Page "BET FN Availability Info";
    begin
        if not Item_LT.Get(MatrixBuffer_PT."Item No.") then
            Clear(Item_LT);
        if (Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default) or
         ((Item_LT."BET FN Identification Nos Type" <> Item_LT."BET FN Identification Nos Type"::Default) and
          (MatrixBuffer_PT.Colour <> '') and (MatrixBuffer_PT."Size Run" <> ''))
        then begin
            SalesLine_LT := SalesLine_PT;
            SalesLine_LT."BET FN Colour" := MatrixBuffer_PT.Colour;
            SalesLine_LT."BET FN Size Run" := MatrixBuffer_PT."Size Run";
            SalesLine_LT."Shipment Date" := AvailabilityCalcMgt_LC.GetFirstShpmtDateFromSlsMatrix(MatrixBuffer_PT, TempMatrixBufferForProcesses_GTT);
            SalesLine_LT."Location Code" := MatrixBuffer_PT."Location Code";  // beterna THK 07.07.17
            SalesLine_PT."Shipment Date" := SalesLine_LT."Shipment Date";

            if not CalledFromSalesLine_P then
                CurrPage.SubForm.Page.CreateAvailabilityInfo(SalesLine_LT, TempAvailabilityMatrixLine_GTT, SizeCode_P, false, false)
            else
                AvailabilityInformation_LP.CreateAvailabilityInfo(SalesLine_LT, TempAvailabilityMatrixLine_GTT, SizeCode_P, true, false);

        end else begin
            CurrPage.SubForm.Page.ClearAvailabilityInfo();

            TempAvailabilityMatrixLine_GTT.Reset();
            TempAvailabilityMatrixLine_GTT.DeleteAll();
        end;
    end;

    procedure CheckAvailability(FieldNo_P: Integer; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; SalesLine_PT: Record "Sales Line"; CalledFromSalesLine_P: Boolean; CurrentMatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        TempAvailMatrixLineCheck_LTT: Record "BET FN Availability Matrix Ln" temporary;
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        CurrInputDec_L: Decimal;
        MaxInput_L: Decimal;
        BlockedAvail_L: Decimal;
        TempDec_L: Decimal;
        InputDec_L: Decimal;
        CurrentInputSave_L: Decimal;
        PrevShpmtDate_L: Date;
    begin
        MatrixBuffer_PT.Get(CurrentMatrixBuffer_PT."Entry No.");  //beterna DAN 05.05.17
        RecRef_LTR.GetTable(MatrixBuffer_PT);
        FieldRef_LFR := RecRef_LTR.Field(FieldNo_P);
        if not Evaluate(CurrInputDec_L, Format(FieldRef_LFR.Value())) then
            CurrInputDec_L := 0;
        if CurrInputDec_L < 0 then begin
            FieldRef_LFR.Value('0');
            RecRef_LTR.Modify();
            exit;
        end;

        if SuspendAvailCheck_G then
            exit;

        IsCalledFromSalesLine_G := CalledFromSalesLine_P;

        CurrentInputSave_L := CurrInputDec_L;

        if not CalledFromSalesLine_P then
            CallAvailabilityInfo(GetSizeFromFieldNo(FieldNo_P, MatrixBuffer_PT), CurrentMatrixBuffer_PT, SalesLine_PT, CalledFromSalesLine_P)
        else
            CallAvailabilityInfo(SalesLine_PT."BET FN Size", MatrixBuffer_PT, SalesLine_PT, CalledFromSalesLine_P);

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
        MatrixBuffer_PT.SetRange("Size Run", CurrentMatrixBuffer_PT."Size Run");
        MatrixBuffer_PT.SetRange(Colour, CurrentMatrixBuffer_PT.Colour);
        MatrixBuffer_PT.SetFilter("Entry No.", '<%1', CurrentMatrixBuffer_PT."Entry No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                TempAvailabilityMatrixLine_GTT.Reset();
                TempAvailabilityMatrixLine_GTT.SetRange("Line Type", TempAvailabilityMatrixLine_GTT."Line Type"::Available);
                TempAvailabilityMatrixLine_GTT.SetFilter(Date, '..%1', MatrixBuffer_PT."Delivery Date");
                if TempAvailabilityMatrixLine_GTT.FindLast() and
                   (not TempAvailMatrixLineCheck_LTT.Get(TempAvailabilityMatrixLine_GTT."Source Type",
                   TempAvailabilityMatrixLine_GTT."Source Document Type", TempAvailabilityMatrixLine_GTT."Source Document No.",
                   TempAvailabilityMatrixLine_GTT."Item No.", TempAvailabilityMatrixLine_GTT."Size Run",
                   TempAvailabilityMatrixLine_GTT.Colour, TempAvailabilityMatrixLine_GTT."Line No."))
                then begin
                    RecRef_LTR.GetTable(TempAvailabilityMatrixLine_GTT);
                    //FN ROP 11.06.18...
                    FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - (MatrixBuffer_PT.FieldNo("Field 1") - TempAvailabilityMatrixLine_GTT.FieldNo("Field 1")));
                    //statt:FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - 801);
                    // ...FN ROP 11.06.18
                    if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                        InputDec_L := 0;
                    MaxInput_L := MaxInput_L + InputDec_L;

                    TempAvailMatrixLineCheck_LTT.Init();
                    TempAvailMatrixLineCheck_LTT.TransferFields(TempAvailabilityMatrixLine_GTT);
                    TempAvailMatrixLineCheck_LTT.Insert();
                end;
                RecRef_LTR.GetTable(MatrixBuffer_PT);
                FieldRef_LFR := RecRef_LTR.Field(FieldNo_P);
                if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                    InputDec_L := 0;
                MaxInput_L := MaxInput_L - InputDec_L;

            until MatrixBuffer_PT.Next() = 0;

            PrevShpmtDate_L := MatrixBuffer_PT."Delivery Date";
        end;

        TempAvailabilityMatrixLine_GTT.Reset();
        TempAvailabilityMatrixLine_GTT.SetRange("Line Type", TempAvailabilityMatrixLine_GTT."Line Type"::Available);

        if PrevShpmtDate_L = 0D then
            TempAvailabilityMatrixLine_GTT.SetFilter(Date, '..%1', CurrentMatrixBuffer_PT."Delivery Date")
        else
            TempAvailabilityMatrixLine_GTT.SetFilter(Date, '>%1&<=%2', PrevShpmtDate_L, CurrentMatrixBuffer_PT."Delivery Date");

        if TempAvailabilityMatrixLine_GTT.FindLast() then begin
            RecRef_LTR.GetTable(TempAvailabilityMatrixLine_GTT);
            //FN ROP 11.06.18...
            FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - (MatrixBuffer_PT.FieldNo("Field 1") - TempAvailabilityMatrixLine_GTT.FieldNo("Field 1")));
            //statt:FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - 801);
            // ...FN ROP 11.06.18

            if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                InputDec_L := 0;
            MaxInput_L := MaxInput_L + InputDec_L;
        end;

        if CurrInputDec_L > MaxInput_L then
            CurrInputDec_L := MaxInput_L;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
        MatrixBuffer_PT.SetRange("Size Run", CurrentMatrixBuffer_PT."Size Run");
        MatrixBuffer_PT.SetRange(Colour, CurrentMatrixBuffer_PT.Colour);
        MatrixBuffer_PT.SetFilter("Entry No.", '>%1', CurrentMatrixBuffer_PT."Entry No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Location Code", CurrentMatrixBuffer_PT."Location Code");  // beterna THK 07.07.17
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                TempAvailabilityMatrixLine_GTT.Reset();
                TempAvailabilityMatrixLine_GTT.SetRange("Line Type", TempAvailabilityMatrixLine_GTT."Line Type"::Available);
                TempAvailabilityMatrixLine_GTT.SetFilter(Date, '..%1', MatrixBuffer_PT."Delivery Date");
                if TempAvailabilityMatrixLine_GTT.FindLast() then begin
                    RecRef_LTR.GetTable(TempAvailabilityMatrixLine_GTT);

                    //FN ROP 11.06.18...
                    FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - (MatrixBuffer_PT.FieldNo("Field 1") - TempAvailabilityMatrixLine_GTT.FieldNo("Field 1")));
                    //statt:FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - 801);
                    // ...FN ROP 11.06.18

                    if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                        InputDec_L := 0;
                    TempDec_L := InputDec_L;
                end;

                RecRef_LTR.GetTable(MatrixBuffer_PT);
                FieldRef_LFR := RecRef_LTR.Field(FieldNo_P);
                if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                    InputDec_L := 0;

                if InputDec_L > TempDec_L then
                    BlockedAvail_L := BlockedAvail_L - (InputDec_L - TempDec_L)
                else
                    if BlockedAvail_L >= 0 then
                        BlockedAvail_L := BlockedAvail_L + (TempDec_L - InputDec_L);
            until MatrixBuffer_PT.Next() = 0;

            TempAvailabilityMatrixLine_GTT.Reset();
            TempAvailabilityMatrixLine_GTT.SetRange("Line Type", TempAvailabilityMatrixLine_GTT."Line Type"::Available);
            TempAvailabilityMatrixLine_GTT.SetFilter(Date, '%1..', MatrixBuffer_PT."Delivery Date");
            if TempAvailabilityMatrixLine_GTT.Find('+') then
                repeat
                    RecRef_LTR.GetTable(TempAvailabilityMatrixLine_GTT);

                    //FN ROP 11.06.18...
                    FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - (MatrixBuffer_PT.FieldNo("Field 1") - TempAvailabilityMatrixLine_GTT.FieldNo("Field 1")));
                    //statt:FieldRef_LFR := RecRef_LTR.Field(FieldNo_P - 801);
                    // ...FN ROP 11.06.18

                    if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                        InputDec_L := 0;
                    if BlockedAvail_L >= 0 then
                        BlockedAvail_L := BlockedAvail_L + InputDec_L;

                until TempAvailabilityMatrixLine_GTT.Next() = 0;
        end;

        IsAvailCheck_G := true;

        if (CurrentInputSave_L > CurrInputDec_L) then
            if ShowAvailability(SalesLine_PT, CurrentMatrixBuffer_PT) then
                exit;

        if ((BlockedAvail_L < 0) and ((MaxInput_L - CurrInputDec_L) < Abs(BlockedAvail_L))) then
            if ShowAvailability(SalesLine_PT, CurrentMatrixBuffer_PT) then
                exit
            else
                CurrInputDec_L := CurrInputDec_L + (MaxInput_L - CurrInputDec_L - Abs(BlockedAvail_L));

        if CurrInputDec_L < 0 then
            CurrInputDec_L := 0;

        MatrixBuffer_PT.Get(CurrentMatrixBuffer_PT."Entry No.");

        case FieldNo_P of
            MatrixBuffer_PT.FieldNo("Field 1"):
                MatrixBuffer_PT."Field 1" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 2"):
                MatrixBuffer_PT."Field 2" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 3"):
                MatrixBuffer_PT."Field 3" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 4"):
                MatrixBuffer_PT."Field 4" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 5"):
                MatrixBuffer_PT."Field 5" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 6"):
                MatrixBuffer_PT."Field 6" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 7"):
                MatrixBuffer_PT."Field 7" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 8"):
                MatrixBuffer_PT."Field 8" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 9"):
                MatrixBuffer_PT."Field 9" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 10"):
                MatrixBuffer_PT."Field 10" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 11"):
                MatrixBuffer_PT."Field 11" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 12"):
                MatrixBuffer_PT."Field 12" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 13"):
                MatrixBuffer_PT."Field 13" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 14"):
                MatrixBuffer_PT."Field 14" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 15"):
                MatrixBuffer_PT."Field 15" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 16"):
                MatrixBuffer_PT."Field 16" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 17"):
                MatrixBuffer_PT."Field 17" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 18"):
                MatrixBuffer_PT."Field 18" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 19"):
                MatrixBuffer_PT."Field 19" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 20"):
                MatrixBuffer_PT."Field 20" := FormatDecValue(CurrInputDec_L);

            //FN ROP 11.06.18...
            MatrixBuffer_PT.FieldNo("Field 21"):
                MatrixBuffer_PT."Field 21" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 22"):
                MatrixBuffer_PT."Field 22" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 23"):
                MatrixBuffer_PT."Field 23" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 24"):
                MatrixBuffer_PT."Field 24" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 25"):
                MatrixBuffer_PT."Field 25" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 26"):
                MatrixBuffer_PT."Field 26" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 27"):
                MatrixBuffer_PT."Field 27" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 28"):
                MatrixBuffer_PT."Field 28" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 29"):
                MatrixBuffer_PT."Field 29" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 30"):
                MatrixBuffer_PT."Field 30" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 31"):
                MatrixBuffer_PT."Field 31" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 32"):
                MatrixBuffer_PT."Field 32" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 33"):
                MatrixBuffer_PT."Field 33" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 34"):
                MatrixBuffer_PT."Field 34" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 35"):
                MatrixBuffer_PT."Field 35" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 36"):
                MatrixBuffer_PT."Field 36" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 37"):
                MatrixBuffer_PT."Field 37" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 38"):
                MatrixBuffer_PT."Field 38" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 39"):
                MatrixBuffer_PT."Field 39" := FormatDecValue(CurrInputDec_L);
            MatrixBuffer_PT.FieldNo("Field 40"):
                MatrixBuffer_PT."Field 40" := FormatDecValue(CurrInputDec_L);
        // ...FN ROP 11.06.18

        end;
        MatrixBuffer_PT.Modify();

        IsAvailCheck_G := false;
    end;

    procedure GetSizeFromFieldNo(FieldNo_P: Integer; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Code[10]
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        MatrixBuffer_PT.Get(MatrixBuffer_PT."Entry No. Size");

        RecRef_LTR.GetTable(MatrixBuffer_PT);
        FieldRef_LFR := RecRef_LTR.Field(FieldNo_P);

        exit(Format(FieldRef_LFR.Value()));
    end;

    procedure ShowAvailability(var SalesLine_PT: Record "Sales Line"; MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Boolean
    var
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        AvailabilityEditing_LP: Page "BET FN Availability Editing";
        OpenDeliveryDistributionQst: Label 'Not enough availability. Open delivery distribution?';
        NotEnoughAvailabilityForErr: Label 'Not enough availability for %1=''%2'', %3=''%4'', %5=''%6'', %7=''%8 at %9.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8 %9';
    begin
        //TODO Page Verfügbarkeit anpassen und Funktionen kontrollieren
        if IsAvailCheck_G and IsCalledFromSalesLine_G then
            Error(NotEnoughAvailabilityForErr, SalesLine_PT.FieldCaption("No."), SalesLine_PT."No.", SalesLine_PT.FieldCaption("BET FN Colour"), SalesLine_PT."BET FN Colour",
              SalesLine_PT.FieldCaption("BET FN Size Run"), SalesLine_PT."BET FN Size Run", SalesLine_PT.FieldCaption("BET FN Size"), SalesLine_PT."BET FN Size",
              SalesLine_PT."Shipment Date");

        if IsAvailCheck_G then begin
            IsAvailCheck_G := false;
            if not Confirm(OpenDeliveryDistributionQst, true) then
                exit(false);
        end;

        SalesLine_PT."Shipment Date" := AvailabilityCalcMgt_LC.GetFirstShpmtDateFromSlsMatrix(MatrixBuffer_PT, TempMatrixBufferForProcesses_GTT);

        AvailabilityEditing_LP.SetSuspendAvailCheck(SuspendAvailCheck_G);
        AvailabilityEditing_LP.SetFormParameters(SalesLine_PT, MatrixBuffer_PT, TempMatrixBufferForProcesses_GTT);
        AvailabilityEditing_LP.RunModal();

        if AvailabilityEditing_LP.GetHasChanged() then
            AvailabilityEditing_LP.GetUpdatedMatrixBuffer(TempMatrixBufferForProcesses_GTT);

        exit(AvailabilityEditing_LP.GetHasChanged());
    end;

    procedure FormatDecValue(DecimalValue_P: Integer): Code[10]
    begin
        if DecimalValue_P = 0 then
            exit('')
        else
            exit(Format(DecimalValue_P))
    end;

    procedure SetMatrixBuffer(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    begin
        Rec.Copy(MatrixBuffer_PT, true);
        TempMatrixBufferForProcesses_GTT.Copy(MatrixBuffer_PT, true);
        //Todo: Prüfen Funktionalität über CU311 - nur dort wird diese Funktion verwendet
        // MatrixBuffer_PT.Reset();
        // if MatrixBuffer_PT.Find('-') then begin
        //  repeat
        //    MatrixBufferTemp_GTT.Init();
        //    MatrixBufferTemp_GTT.TRANSFERFIELDS(MatrixBuffer_PT);
        //    MatrixBufferTemp_GTT.Insert();
        //  until MatrixBuffer_PT.Next() = 0;
        // end;
    end;

    local procedure SetFieldsEditable()
    var
        LineEditable_L: Boolean;
    begin
        //TODO: Prüfen, ob Optimierbar (max. Anzahl der Größen ist bekannt + Varianten ggf. bei Aufbau gleich mit speichern
        FieldEditable1_G := false;
        FieldEditable2_G := false;
        FieldEditable3_G := false;
        FieldEditable4_G := false;
        FieldEditable5_G := false;
        FieldEditable6_G := false;
        FieldEditable7_G := false;
        FieldEditable8_G := false;
        FieldEditable9_G := false;
        FieldEditable10_G := false;
        FieldEditable11_G := false;
        FieldEditable12_G := false;
        FieldEditable13_G := false;
        FieldEditable14_G := false;
        FieldEditable15_G := false;
        FieldEditable16_G := false;
        FieldEditable17_G := false;
        FieldEditable18_G := false;
        FieldEditable19_G := false;
        FieldEditable20_G := false;

        //FN ROP 11.06.18...
        FieldEditable21_G := false;
        FieldEditable22_G := false;
        FieldEditable23_G := false;
        FieldEditable24_G := false;
        FieldEditable25_G := false;
        FieldEditable26_G := false;
        FieldEditable27_G := false;
        FieldEditable28_G := false;
        FieldEditable29_G := false;
        FieldEditable30_G := false;
        FieldEditable31_G := false;
        FieldEditable32_G := false;
        FieldEditable33_G := false;
        FieldEditable34_G := false;
        FieldEditable35_G := false;
        FieldEditable36_G := false;
        FieldEditable37_G := false;
        FieldEditable38_G := false;
        FieldEditable39_G := false;
        FieldEditable40_G := false;
        // ...FN ROP 11.06.18

        LineEditable_L := CheckIfLineTypeEditable(Rec);
        if LineEditable_L then begin
            FieldEditable1_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 1"));
            if MaxSizes_G > 1 then
                FieldEditable2_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 2"));
            if MaxSizes_G > 2 then
                FieldEditable3_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 3"));
            if MaxSizes_G > 3 then
                FieldEditable4_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 4"));
            if MaxSizes_G > 4 then
                FieldEditable5_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 5"));
            if MaxSizes_G > 5 then
                FieldEditable6_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 6"));
            if MaxSizes_G > 6 then
                FieldEditable7_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 7"));
            if MaxSizes_G > 7 then
                FieldEditable8_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 8"));
            if MaxSizes_G > 8 then
                FieldEditable9_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 9"));
            if MaxSizes_G > 9 then
                FieldEditable10_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 10"));
            if MaxSizes_G > 10 then
                FieldEditable11_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 11"));
            if MaxSizes_G > 11 then
                FieldEditable12_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 12"));
            if MaxSizes_G > 12 then
                FieldEditable13_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 13"));
            if MaxSizes_G > 13 then
                FieldEditable14_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 14"));
            if MaxSizes_G > 14 then
                FieldEditable15_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 15"));
            if MaxSizes_G > 15 then
                FieldEditable16_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 16"));
            if MaxSizes_G > 16 then
                FieldEditable17_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 17"));
            if MaxSizes_G > 17 then
                FieldEditable18_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 18"));
            if MaxSizes_G > 18 then
                FieldEditable19_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 19"));
            if MaxSizes_G > 19 then
                FieldEditable20_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 20"));

            //FN ROP 11.06.18...
            if MaxSizes_G > 20 then
                FieldEditable21_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 21"));
            if MaxSizes_G > 21 then
                FieldEditable22_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 22"));
            if MaxSizes_G > 22 then
                FieldEditable23_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 23"));
            if MaxSizes_G > 23 then
                FieldEditable24_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 24"));
            if MaxSizes_G > 24 then
                FieldEditable25_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 25"));
            if MaxSizes_G > 25 then
                FieldEditable26_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 26"));
            if MaxSizes_G > 26 then
                FieldEditable27_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 27"));
            if MaxSizes_G > 27 then
                FieldEditable28_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 28"));
            if MaxSizes_G > 28 then
                FieldEditable29_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 29"));
            if MaxSizes_G > 29 then
                FieldEditable30_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 30"));
            if MaxSizes_G > 30 then
                FieldEditable31_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 31"));
            if MaxSizes_G > 31 then
                FieldEditable32_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 32"));
            if MaxSizes_G > 32 then
                FieldEditable33_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 33"));
            if MaxSizes_G > 33 then
                FieldEditable34_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 34"));
            if MaxSizes_G > 34 then
                FieldEditable35_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 35"));
            if MaxSizes_G > 35 then
                FieldEditable36_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 36"));
            if MaxSizes_G > 36 then
                FieldEditable37_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 37"));
            if MaxSizes_G > 37 then
                FieldEditable38_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 38"));
            if MaxSizes_G > 38 then
                FieldEditable39_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 39"));
            if MaxSizes_G > 39 then
                FieldEditable40_G := MatrixMgt_GC.CheckIfVariantExists(TempMatrixBufferForProcesses_GTT, Rec, Rec.FieldNo("Field 40"));
            // ...FN ROP 11.06.18
        end;
    end;

    local procedure FieldOnAfterValidate(FieldNo_P: Integer)
    begin
        // beterna DAN 05.05.17 notwendig, damit Process temp. Tabelle die Änderung kennt
        Rec."Line Modified" := true;
        Rec.Modify();
        // ..beterna DAN 05.05.17
        CheckAvailability(FieldNo_P, TempMatrixBufferForProcesses_GTT, SalesLine_GT, false, Rec);
        UpdateTotals(TempMatrixBufferForProcesses_GTT, Rec."Entry No. Size");
    end;

    local procedure FieldsFormat()
    begin
        FieldsEmphasize := CheckIfLineTypeBold(Rec);
    end;

    local procedure QuantityTotalOnFormat()
    begin
        QuantityTotalEmphasize_G := CheckIfLineTypeBold(Rec);
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        if SizeCaptions_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaptions_G[FieldNo_P]);
    end;

    procedure AmountTotalOnFormat()
    begin
        AmountTotalEmphasize_G := CheckIfLineTypeBold(Rec);
    end;

    local procedure DisbandMatrix(AskConfirm_P: Boolean): Boolean
    var
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        DisbandMatrixQst: Label 'Would you like to disband the Matrix?';
    begin
        //BEDAV SF 18.03.16
        if AskConfirm_P then
            if not Confirm(DisbandMatrixQst) then
                exit(false);

        if MatrixMgt_LC.DisbandMatrixIntoSalesLine(TempMatrixBufferForProcesses_GTT, SalesLine_GT) then begin
            TempMatrixBufferForProcesses_GTT.Reset();
            TempMatrixBufferForProcesses_GTT.DeleteAll();
            CurrPage.Editable(false);
        end;
        exit(true);
    end;

    local procedure ShowCaption(): Text
    var
        Customer: Record Customer;
        CustomerName: Text;
    begin
        if Customer.Get(SalesLine_GT."Sell-to Customer No.") then begin
            if StrLen(Customer.Name) > 30 then
                CustomerName := Copystr(Customer.Name, 1, 30) + '...'
            else
                CustomerName := Customer.Name;
            exit(Format(SalesLine_GT."Document Type") + ' ' + SalesLine_GT."Document No." + ' ∙ ' + Customer."No." + ' ' + CustomerName)
        end else
            exit('');
    end;

    [IntegrationEvent(false, false)]
    local procedure OnShowAvailabilityInMatrix(var NotShowAvailability_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetSuspendAvailabilityCheck(SalesHeader: Record "Sales Header"; var SuspendAvailabilityCheck: Boolean; var IsHandled: Boolean)
    begin
    end;

}

