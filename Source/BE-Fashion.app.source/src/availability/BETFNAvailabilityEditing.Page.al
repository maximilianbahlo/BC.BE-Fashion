/// <summary>
/// 
/// 
/// Modules: [availability]
/// </summary>
page 5079457 "BET FN Availability Editing"
{
    // beterna DAN 11.05.17 #811 Umstellung auf echte temporäre Page + Optimierung
    // beterna TK 11.06.19 Size Caption auf 40 gestellt

    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Availability Editing';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Availability Matrix Ln";
    SourceTableTemporary = true;
    SourceTableView = SORTING("Source Type", "Source Document Type", "Source Document No.", "Item No.", "Size Run", Colour, "Line No.")
                      WHERE("Line Type" = FILTER(<> Size & <> Remaining));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                group(Control50001)
                {
                    ShowCaption = false;
                    field("Order No."; SalesHeader_GT."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order No.';
                        Caption = 'Order No.';
                    }
                    field("Order Type Text"; OrderTypeText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Type Text.';
                        Caption = 'Order Type (variable)';
                    }
                    field("Sell-to Customer No."; SalesHeader_GT."Sell-to Customer No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sell-to Customer No.';
                        Caption = 'Sell-to Customer';
                    }
                    field("Sell-to Customer Name"; SalesHeader_GT."Sell-to Customer Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sell-to Customer Name.';
                        Caption = 'Sell-to Name';
                    }
                }
                group(Control50002)
                {
                    ShowCaption = false;
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Caption = 'Description';
                        Editable = false;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Caption = 'Size Run Code';
                        Editable = false;
                    }
                    field(Colour; Rec.Colour)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Caption = 'Colour Code';
                        Editable = false;
                    }
                    field("Description 2"; Rec."Description 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description 2.';
                        Caption = 'Description 2';
                        Editable = false;
                    }
                    field("Description 3"; Rec."Description 3")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description 3.';
                        Caption = 'Description 3';
                        Editable = false;
                    }
                    field(Price; Price_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Price.';
                        Caption = 'Price';
                        Editable = false;
                    }
                    field("Price 2"; Price2_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Price 2.';
                        Caption = 'Price 2';
                        Editable = false;
                    }
                }
            }
            repeater(TableBox)
            {
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = DateEmphasize;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Editable = false;
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Editable = false;
                    Visible = false;
                }
                field(CWText; CWText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CWText.';
                    Caption = 'Week';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = CWTextEmphasize;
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
                    CaptionClass = SizeCaptions_G[1];
                    Editable = "Field 1Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 1", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 1" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 1"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 1"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 1"), Rec."Field 1");
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = SizeCaptions_G[2];
                    Editable = "Field 2Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 2Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 2", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 2" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 2"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 2"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 2"), Rec."Field 2");
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = SizeCaptions_G[3];
                    Editable = "Field 3Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 3Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 3", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 3" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 3"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 3"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 3"), Rec."Field 3");
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = SizeCaptions_G[4];
                    Editable = "Field 4Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 4Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 4", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 4" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 4"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 4"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 4"), Rec."Field 4");
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = SizeCaptions_G[5];
                    Editable = "Field 5Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 5Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 5", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 5" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 5"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 5"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 5"), Rec."Field 5");
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = SizeCaptions_G[6];
                    Editable = "Field 6Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 6Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 6", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 6" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 6"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 6"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 6"), Rec."Field 6");
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = SizeCaptions_G[7];
                    Editable = "Field 7Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 7Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 7", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 7" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 7"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 7"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 7"), Rec."Field 7");
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = SizeCaptions_G[8];
                    Editable = "Field 8Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 8Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 8", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 8" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 8"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 8"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 8"), Rec."Field 8");
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = SizeCaptions_G[9];
                    Editable = "Field 9Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 9Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 9", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 9" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 9"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 9"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 9"), Rec."Field 9");
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = SizeCaptions_G[10];
                    Editable = "Field 10Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 10Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 10", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 10" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 10"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 10"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 10"), Rec."Field 10");
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = SizeCaptions_G[11];
                    Editable = "Field 11Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 11Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 11", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 11" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 11"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 11"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 11"), Rec."Field 11");
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = SizeCaptions_G[12];
                    Editable = "Field 12Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 12Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 12", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 12" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 12"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 12"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 12"), Rec."Field 12");
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = SizeCaptions_G[13];
                    Editable = "Field 13Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 13Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 13", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 13" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 13"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 13"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 13"), Rec."Field 13");
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = SizeCaptions_G[14];
                    Editable = "Field 14Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 14Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 14", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 14" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 14"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 14"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 14"), Rec."Field 14");
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = SizeCaptions_G[15];
                    Editable = "Field 15Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 15Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 15", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 15" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 15"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 15"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 15"), Rec."Field 15");
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = SizeCaptions_G[16];
                    Editable = "Field 16Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 16Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 16", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 16" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 16"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 16"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 16"), Rec."Field 16");
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = SizeCaptions_G[17];
                    Editable = "Field 17Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 17Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 17", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 17" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 17"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 17"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 17"), Rec."Field 17");
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = SizeCaptions_G[18];
                    Editable = "Field 18Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 18Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 18", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 18" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 18"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 18"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 18"), Rec."Field 18");
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = SizeCaptions_G[19];
                    Editable = "Field 19Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 19Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 19", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 19" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 19"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 19"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 19"), Rec."Field 19");
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = SizeCaptions_G[20];
                    Editable = "Field 20Editable";
                    Style = Strong;
                    StyleExpr = SizeFieldFormat_G;
                    Visible = "Field 20Visible";

                    trigger OnValidate()
                    begin
                        MatrixMgt_GC.FormatValue(Rec."Field 20", true);

                        if Rec."Line Type" = Rec."Line Type"::"To ship" then begin
                            Rec."Field 20" := CheckAvailability(Rec, TempAvailabilityMatrixLine_GTT, Rec.FieldNo("Field 20"));
                            UpdateRemQuantity(xRec, Rec, TempAvailMatrixLineShow_GTT, Rec.FieldNo("Field 20"));
                        end;

                        ModifyTempRecord();
                        FieldOnAfterValidate(Rec.FieldNo("Field 20"), Rec."Field 20");
                    end;
                }
                field("Total Quantity Text"; TotalQuantityText)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity Text.';
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    CaptionClass = Rec.FieldCaption("Total Quantity");
                    Caption = 'Total';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = "Total QuantityEmphasize";
                }
                field("Amount Total"; Rec."Amount Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Total.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = "Amount TotalEmphasize";
                }
            }
            field(IgnoreAvail; SuspendAvailCheck_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the IgnoreAvail.';
                Caption = 'Ignore availability';
                Visible = IgnoreAvailVisible;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(FnBtn)
            {
                Caption = 'F&unctions';
                Visible = FnBtnVisible;
                action("Set complete shipment date")
                {
                    ApplicationArea = All;
                    Caption = 'Set complete shipment date';
                    Tooltip = 'Set complete shipment date';
                    Image = "Event";
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        SetCompleteShipmentDate(TempAvailabilityMatrixLine_GTT, TempAvailMatrixLineShow_GTT);
                    end;
                }
                action(Transfer)
                {
                    ApplicationArea = All;
                    Caption = 'Transfer';
                    Tooltip = 'Transfer';
                    Image = ChangeToLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Alt+F7';

                    trigger OnAction()
                    begin
                        CallDisband();

                        CurrPage.Editable(false);
                        CurrPage.Close();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        AvailabilityInformation_LP: Page "BET FN Availability Info";
    begin
        TempAvailMatrixLineShow_GTT.Reset();
        TempAvailMatrixLineShow_GTT.SetRange("Line Type", TempAvailabilityMatrixLine_GTT."Line Type"::Size);
        if TempAvailMatrixLineShow_GTT.FindFirst() then
            AvailabilityInformation_LP.UpdateSizeCaptions(SizeCaptions_G, TempAvailMatrixLineShow_GTT);
    end;

    trigger OnAfterGetRecord()
    begin
        SetCWText();

        SetFieldsEditable();
        DateOnFormat();
        CWTextGOnFormat();
        SizeFieldFormat_G := GetSizeFieldFormat();
        TotalQuantityText := Format(Rec."Total Quantity");
        TotalQuantityTextOnFormat(TotalQuantityText);
        AmountTotalOnFormat();
    end;

    trigger OnInit()
    begin
        "Field 20Visible" := true;
        "Field 19Visible" := true;
        "Field 18Visible" := true;
        "Field 17Visible" := true;
        "Field 16Visible" := true;
        "Field 15Visible" := true;
        "Field 14Visible" := true;
        "Field 13Visible" := true;
        "Field 12Visible" := true;
        "Field 11Visible" := true;
        "Field 10Visible" := true;
        "Field 9Visible" := true;
        "Field 8Visible" := true;
        "Field 7Visible" := true;
        "Field 6Visible" := true;
        "Field 5Visible" := true;
        "Field 4Visible" := true;
        "Field 3Visible" := true;
        "Field 2Visible" := true;
        "Field 20Editable" := true;
        "Field 19Editable" := true;
        "Field 18Editable" := true;
        "Field 17Editable" := true;
        "Field 16Editable" := true;
        "Field 15Editable" := true;
        "Field 14Editable" := true;
        "Field 13Editable" := true;
        "Field 12Editable" := true;
        "Field 11Editable" := true;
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
        IgnoreAvailVisible := true;
    end;

    trigger OnOpenPage()
    var
        OrderType_LT: Record "BET FN Order Type";
        UserSetup_LT: Record "User Setup";
    begin
        TempAvailMatrixLineShow_GTT.Copy(Rec, true);  //beterna DAN 11.05.17

        UpdateAvailability();
        DisplaySizes();

        UserSetup_LT.Get(UserId());
        FashionSetup_GT.Get();

        TempMatrixBuffer_GTT.TestField("Source Type", Database::"Sales Line");

        SalesHeader_GT.Get(SalesLine_GT."Document Type", SalesLine_GT."Document No.");
        if OrderType_LT.Get(OrderType_LT.Type::Sale, SalesHeader_GT."BET FN Order Type Variable") then
            OrderTypeText_G := OrderType_LT.Description;

        CurrPage.Editable(SalesHeader_GT.Status = SalesHeader_GT.Status::Open);
        FnBtnVisible := SalesHeader_GT.Status = SalesHeader_GT.Status::Open;
        IgnoreAvailVisible := SalesHeader_GT.Status = SalesHeader_GT.Status::Open;
        ShowAdditionalDateLines_G := true;
        FilterAdditionalDateLines();
    end;

    var
        TempAvailabilityMatrixLine_GTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAvailMatrixLineShow_GTT: Record "BET FN Availability Matrix Ln" temporary;
        SalesLine_GT: Record "Sales Line";
        TempMatrixBuffer_GTT: Record "BET FN Matrix Buffer" temporary;
        FashionSetup_GT: Record "BET FN Fashion Setup";
        SalesHeader_GT: Record "Sales Header";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        AvailabilityCalcMgt_GC: Codeunit "BET FN Availability Calc Mgt";
        CWText_G: Text[30];
        SizeCaptions_G: array[40] of Code[30];
        HasChanged_G: Boolean;
        OrderTypeText_G: Text[30];
        ShowAdditionalDateLines_G: Boolean;
        SuspendAvailCheck_G: Boolean;
        Price_G: Decimal;
        Price2_G: Decimal;
        Discount_G: Decimal;
        [InDataSet]
        FnBtnVisible: Boolean;
        [InDataSet]
        IgnoreAvailVisible: Boolean;
        [InDataSet]
        DateEmphasize: Boolean;
        [InDataSet]
        CWTextEmphasize: Boolean;
        [InDataSet]
        "Total QuantityAttention": Boolean;
        [InDataSet]
        "Total QuantityEmphasize": Boolean;
        [InDataSet]
        TotalQuantityText: Text[1024];
        [InDataSet]
        "Amount TotalAttention": Boolean;
        [InDataSet]
        "Amount TotalEmphasize": Boolean;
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
        [InDataSet]
        "Field 11Editable": Boolean;
        [InDataSet]
        "Field 12Editable": Boolean;
        [InDataSet]
        "Field 13Editable": Boolean;
        [InDataSet]
        "Field 14Editable": Boolean;
        [InDataSet]
        "Field 15Editable": Boolean;
        [InDataSet]
        "Field 16Editable": Boolean;
        [InDataSet]
        "Field 17Editable": Boolean;
        [InDataSet]
        "Field 18Editable": Boolean;
        [InDataSet]
        "Field 19Editable": Boolean;
        [InDataSet]
        "Field 20Editable": Boolean;
        [InDataSet]
        "Total QuantityVisible": Boolean;
        [InDataSet]
        "Field 2Visible": Boolean;
        [InDataSet]
        "Field 3Visible": Boolean;
        [InDataSet]
        "Field 4Visible": Boolean;
        [InDataSet]
        "Field 5Visible": Boolean;
        [InDataSet]
        "Field 6Visible": Boolean;
        [InDataSet]
        "Field 7Visible": Boolean;
        [InDataSet]
        "Field 8Visible": Boolean;
        [InDataSet]
        "Field 9Visible": Boolean;
        [InDataSet]
        "Field 10Visible": Boolean;
        [InDataSet]
        "Field 11Visible": Boolean;
        [InDataSet]
        "Field 12Visible": Boolean;
        [InDataSet]
        "Field 13Visible": Boolean;
        [InDataSet]
        "Field 14Visible": Boolean;
        [InDataSet]
        "Field 15Visible": Boolean;
        [InDataSet]
        "Field 16Visible": Boolean;
        [InDataSet]
        "Field 17Visible": Boolean;
        [InDataSet]
        "Field 18Visible": Boolean;
        [InDataSet]
        "Field 19Visible": Boolean;
        [InDataSet]
        "Field 20Visible": Boolean;
        SizeFieldFormat_G: Text;

    [Scope('OnPrem')]
    procedure SetCWText()
    var
        CWTxt: Label 'CW %1.', Comment = '%1';
    begin
        if Rec.Date = 0D then
            CWText_G := ''
        else
            CWText_G := StrSubstNo(CWTxt, Date2DWY(Rec.Date, 2));
    end;

    [Scope('OnPrem')]
    procedure SetFormParameters(SalesLine_PT: Record "Sales Line"; CurrentMatrixBuffer_PT: Record "BET FN Matrix Buffer"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    begin
        SalesLine_GT := SalesLine_PT;

        SalesLine_GT."No." := CurrentMatrixBuffer_PT."Item No.";
        SalesLine_GT."BET FN Colour" := CurrentMatrixBuffer_PT.Colour;
        SalesLine_GT."BET FN Size Run" := CurrentMatrixBuffer_PT."Size Run";

        MatrixBuffer_PT.Reset();
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                TempMatrixBuffer_GTT.Init();
                TempMatrixBuffer_GTT.TransferFields(MatrixBuffer_PT);
                TempMatrixBuffer_GTT.Insert();
            until MatrixBuffer_PT.Next() = 0;
        end;
    end;

    local procedure ModifyTempRecord()
    begin
        // AvailMatrixLineShowTemp_GTT := Rec;
        // AvailMatrixLineShowTemp_GTT."Line Modified" := TRUE;
        // AvailMatrixLineShowTemp_GTT.Modify();
        Rec."Line Modified" := true;
        Rec.Modify();

        TempAvailabilityMatrixLine_GTT.Get(Rec."Source Type", Rec."Source Document Type", Rec."Source Document No.", Rec."Item No.", Rec."Size Run",
          Rec.Colour, Rec."Line No.");
        TempAvailabilityMatrixLine_GTT := Rec;
        TempAvailabilityMatrixLine_GTT."Line Modified" := true;
        TempAvailabilityMatrixLine_GTT.Modify();
    end;

    [Scope('OnPrem')]
    procedure IsBold(AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit((AvailabilityMatrixLine_PT."Line Type" in [AvailabilityMatrixLine_PT."Line Type"::Order,
          AvailabilityMatrixLine_PT."Line Type"::"To ship", AvailabilityMatrixLine_PT."Line Type"::Remaining]) or
          ((AvailabilityMatrixLine_PT."Line Type" = AvailabilityMatrixLine_PT."Line Type"::Available) and
          (AvailabilityMatrixLine_PT."Start Date" = 0D)));
    end;

    [Scope('OnPrem')]
    procedure IsEditable(AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit(AvailabilityMatrixLine_PT."Line Type" in [AvailabilityMatrixLine_PT."Line Type"::"To ship",
          AvailabilityMatrixLine_PT."Line Type"::Order]);
    end;

    [Scope('OnPrem')]
    procedure IsGreen(AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit(AvailabilityMatrixLine_PT."Line Type" = AvailabilityMatrixLine_PT."Line Type"::Order);
    end;

    [Scope('OnPrem')]
    procedure IsBlue(AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit(AvailabilityMatrixLine_PT."Line Type" = AvailabilityMatrixLine_PT."Line Type"::"To ship");
    end;

    [Scope('OnPrem')]
    procedure IsRed(AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit(AvailabilityMatrixLine_PT."Line Type" = AvailabilityMatrixLine_PT."Line Type"::Remaining);
    end;

    [Scope('OnPrem')]
    procedure DistributeOrderQuantity(CurrentAvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailMatrixLineShow_PT: Record "BET FN Availability Matrix Ln"; FieldNo_P: Integer; OrderQuantityCode_P: Code[10])
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RecRefCurrent_LTR: RecordRef;
        RecRefAvail_LTR: RecordRef;
        RecRefToShip_LTR: RecordRef;
        RecRefRemaining_LTR: RecordRef;
        FieldRefToShip_LFR: FieldRef;
        FieldRefRemaining_LFR: FieldRef;
        OrderQuantity_L: Decimal;
        AvailQuantity_L: Decimal;
        ToShipQuantity_L: Decimal;
    begin
        FashionSetup_LT.Get();

        if not Evaluate(OrderQuantity_L, OrderQuantityCode_P) then
            OrderQuantity_L := 0;

        RecRefCurrent_LTR.GetTable(CurrentAvailMatrixLine_PT);

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::"To ship");
        if AvailMatrixLineShow_PT.Find('-') then begin
            repeat
                RecRefToShip_LTR.GetTable(AvailMatrixLineShow_PT);
                FieldRefToShip_LFR := RecRefToShip_LTR.Field(FieldNo_P);
                FieldRefToShip_LFR.Value('');
                FieldRefToShip_LFR := RecRefToShip_LTR.Field(AvailMatrixLineShow_PT.FieldNo("Line Modified"));
                FieldRefToShip_LFR.Value(true);

                RecRefToShip_LTR.Modify();
            until AvailMatrixLineShow_PT.Next() = 0;
        end;

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Remaining);
        AvailMatrixLineShow_PT.FindFirst();
        RecRefRemaining_LTR.GetTable(AvailMatrixLineShow_PT);
        FieldRefRemaining_LFR := RecRefRemaining_LTR.Field(FieldNo_P);

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Available);
        if AvailabilityMatrixLine_PT.Find('-') then begin
            repeat
                RecRefAvail_LTR.GetTable(AvailabilityMatrixLine_PT);

                AvailMatrixLineShow_PT.Reset();
                AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::"To ship");
                AvailMatrixLineShow_PT.SetRange("Start Date", AvailabilityMatrixLine_PT."Start Date");
                AvailMatrixLineShow_PT.SetRange("End Date", AvailabilityMatrixLine_PT."End Date");
                AvailMatrixLineShow_PT.FindFirst();
                RecRefToShip_LTR.GetTable(AvailMatrixLineShow_PT);
                FieldRefToShip_LFR := RecRefToShip_LTR.Field(FieldNo_P);

                if OrderQuantity_L <> 0 then begin
                    if not Evaluate(AvailQuantity_L, Format(RecRefAvail_LTR.Field(FieldNo_P))) then
                        AvailQuantity_L := 0;

                    // beterna CLI 20.05.20 #1395...
                    if AvailQuantity_L < 0 then
                        AvailQuantity_L := 0;
                    // ...beterna CLI 20.05.20

                    if AvailQuantity_L >= OrderQuantity_L then begin
                        ToShipQuantity_L := OrderQuantity_L;
                        OrderQuantity_L := 0;
                    end else begin
                        ToShipQuantity_L := AvailQuantity_L;
                        OrderQuantity_L := OrderQuantity_L - ToShipQuantity_L;
                    end;

                    if ToShipQuantity_L <> 0 then
                        FieldRefToShip_LFR.Value(Format(ToShipQuantity_L))
                    else
                        FieldRefToShip_LFR.Value('');

                    if OrderQuantity_L <> 0 then
                        FieldRefRemaining_LFR.Value(Format(OrderQuantity_L))
                    else
                        FieldRefRemaining_LFR.Value('');
                end else begin
                    FieldRefToShip_LFR.Value('');
                    FieldRefRemaining_LFR.Value('');
                end;

                FieldRefToShip_LFR := RecRefToShip_LTR.Field(AvailMatrixLineShow_PT.FieldNo("Line Modified"));
                FieldRefToShip_LFR.Value(true);

                RecRefToShip_LTR.Modify();
            until AvailabilityMatrixLine_PT.Next() = 0
        end else begin
            if OrderQuantity_L <> 0 then
                FieldRefRemaining_LFR.Value(Format(OrderQuantity_L))
            else
                FieldRefRemaining_LFR.Value('');
        end;

        RecRefRemaining_LTR.Modify();

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetFilter("Line Type", '%1|%2', AvailMatrixLineShow_PT."Line Type"::"To ship",
          AvailMatrixLineShow_PT."Line Type"::Remaining);
        if AvailMatrixLineShow_PT.Find('-') then begin
            repeat
                UpdateTotals(AvailMatrixLineShow_PT, AvailMatrixLineShow_PT);
                AvailabilityMatrixLine_PT.Get(CurrentAvailMatrixLine_PT."Source Type", CurrentAvailMatrixLine_PT."Source Document Type",
                  CurrentAvailMatrixLine_PT."Source Document No.", CurrentAvailMatrixLine_PT."Item No.", CurrentAvailMatrixLine_PT."Size Run",
                  CurrentAvailMatrixLine_PT.Colour, CurrentAvailMatrixLine_PT."Line No.");
                AvailabilityMatrixLine_PT.TransferFields(AvailMatrixLineShow_PT);
                AvailabilityMatrixLine_PT.Modify();
            until AvailMatrixLineShow_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckAvailability(CurrentAvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; CalledByFieldNo_P: Integer): Code[10]
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        InputDec_L: Decimal;
        CurrInputDec_L: Decimal;
        MaxInput_L: Decimal;
        BlockedAvail_L: Decimal;
        TempDec_L: Decimal;
    begin
        RecRef_LTR.GetTable(CurrentAvailMatrixLine_PT);
        FieldRef_LFR := RecRef_LTR.Field(CalledByFieldNo_P);
        if not Evaluate(CurrInputDec_L, Format(FieldRef_LFR.Value())) then
            CurrInputDec_L := 0;

        if SuspendAvailCheck_G then
            exit(Format(CurrInputDec_L));

        Clear(MaxInput_L);
        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetFilter("Line No.", '<%1', CurrentAvailMatrixLine_PT."Line No.");
        AvailabilityMatrixLine_PT.SetFilter("Line Type", '%1|%2', AvailabilityMatrixLine_PT."Line Type"::"To ship",
          AvailabilityMatrixLine_PT."Line Type"::Available);
        if AvailabilityMatrixLine_PT.Find('-') then begin
            repeat
                if (AvailabilityMatrixLine_PT."Start Date" = CurrentAvailMatrixLine_PT."Start Date") and
                   (AvailabilityMatrixLine_PT."End Date" = CurrentAvailMatrixLine_PT."End Date") and
                   (AvailabilityMatrixLine_PT."Line Type" = CurrentAvailMatrixLine_PT."Line Type")
                then
                    RecRef_LTR.GetTable(CurrentAvailMatrixLine_PT)
                else
                    RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);

                FieldRef_LFR := RecRef_LTR.Field(CalledByFieldNo_P);
                if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                    InputDec_L := 0;

                case AvailabilityMatrixLine_PT."Line Type" of
                    AvailabilityMatrixLine_PT."Line Type"::Available:
                        MaxInput_L := MaxInput_L + InputDec_L;
                    AvailabilityMatrixLine_PT."Line Type"::"To ship":
                        MaxInput_L := MaxInput_L - InputDec_L;
                end;
            until AvailabilityMatrixLine_PT.Next() = 0;
        end;

        if CurrInputDec_L > MaxInput_L then
            CurrInputDec_L := MaxInput_L;

        Clear(BlockedAvail_L);
        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetFilter("Line No.", '>%1', CurrentAvailMatrixLine_PT."Line No.");
        AvailabilityMatrixLine_PT.SetFilter("Line Type", '%1|%2', AvailabilityMatrixLine_PT."Line Type"::"To ship",
          AvailabilityMatrixLine_PT."Line Type"::Available);
        if AvailabilityMatrixLine_PT.Find('-') then begin
            repeat
                if (AvailabilityMatrixLine_PT."Start Date" = CurrentAvailMatrixLine_PT."Start Date") and
                   (AvailabilityMatrixLine_PT."End Date" = CurrentAvailMatrixLine_PT."End Date") and
                   (AvailabilityMatrixLine_PT."Line Type" = CurrentAvailMatrixLine_PT."Line Type")
                then
                    RecRef_LTR.GetTable(CurrentAvailMatrixLine_PT)
                else
                    RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);

                FieldRef_LFR := RecRef_LTR.Field(CalledByFieldNo_P);
                if not Evaluate(InputDec_L, Format(FieldRef_LFR.Value())) then
                    InputDec_L := 0;

                case AvailabilityMatrixLine_PT."Line Type" of
                    AvailabilityMatrixLine_PT."Line Type"::Available:
                        TempDec_L := InputDec_L;
                    AvailabilityMatrixLine_PT."Line Type"::"To ship":
                        begin
                            if InputDec_L > TempDec_L then
                                BlockedAvail_L := BlockedAvail_L - (InputDec_L - TempDec_L)
                            else begin
                                if BlockedAvail_L >= 0 then
                                    BlockedAvail_L := BlockedAvail_L + (TempDec_L - InputDec_L);
                            end;
                        end;
                end;
            until AvailabilityMatrixLine_PT.Next() = 0;
        end;

        if (BlockedAvail_L < 0) and ((MaxInput_L - CurrInputDec_L) < Abs(BlockedAvail_L)) then
            CurrInputDec_L := CurrInputDec_L + (MaxInput_L - CurrInputDec_L - Abs(BlockedAvail_L));

        if CurrInputDec_L <= 0 then
            exit('')
        else
            exit(Format(CurrInputDec_L));
    end;

    [Scope('OnPrem')]
    procedure DisplaySizes()
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        IntegerBuffer_L: Integer;
    begin
        TempAvailabilityMatrixLine_GTT.Reset();
        TempAvailabilityMatrixLine_GTT.SetRange("Line Type", TempAvailabilityMatrixLine_GTT."Line Type"::Size);
        if TempAvailabilityMatrixLine_GTT.Find('-') then begin
            repeat
                TempMatrixBuffer_LTT.Init();
                TempMatrixBuffer_LTT."Entry No." := TempAvailabilityMatrixLine_GTT."Line No.";
                TempMatrixBuffer_LTT."Item No." := TempAvailabilityMatrixLine_GTT."Item No.";
                TempMatrixBuffer_LTT."Size Run" := TempAvailabilityMatrixLine_GTT."Size Run";
                TempMatrixBuffer_LTT.Insert();
            until TempAvailabilityMatrixLine_GTT.Next() = 0;
        end;
        TempAvailabilityMatrixLine_GTT.Reset();

        IntegerBuffer_L := MatrixMgt_LC.GetMaxSizeRange(TempMatrixBuffer_LTT);

        "Total QuantityVisible" := IntegerBuffer_L > 1;
        "Field 2Visible" := IntegerBuffer_L > 1;
        "Field 3Visible" := IntegerBuffer_L > 2;
        "Field 4Visible" := IntegerBuffer_L > 3;
        "Field 5Visible" := IntegerBuffer_L > 4;
        "Field 6Visible" := IntegerBuffer_L > 5;
        "Field 7Visible" := IntegerBuffer_L > 6;
        "Field 8Visible" := IntegerBuffer_L > 7;
        "Field 9Visible" := IntegerBuffer_L > 8;
        "Field 10Visible" := IntegerBuffer_L > 9;
        "Field 11Visible" := IntegerBuffer_L > 10;
        "Field 12Visible" := IntegerBuffer_L > 11;
        "Field 13Visible" := IntegerBuffer_L > 12;
        "Field 14Visible" := IntegerBuffer_L > 13;
        "Field 15Visible" := IntegerBuffer_L > 14;
        "Field 16Visible" := IntegerBuffer_L > 15;
        "Field 17Visible" := IntegerBuffer_L > 16;
        "Field 18Visible" := IntegerBuffer_L > 17;
        "Field 19Visible" := IntegerBuffer_L > 18;
        "Field 20Visible" := IntegerBuffer_L > 19;
    end;

    [Scope('OnPrem')]
    procedure UpdateTotals(CurrentAvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln")
    var
        RecRef_LTR: RecordRef;
        DecimalBuffer_L: Decimal;
        Index_L: Integer;
        DecimalBufferColsTotal_L: Decimal;
        LineDiscountAmount_L: Decimal;
    begin
        AvailabilityMatrixLine_PT.Get(CurrentAvailMatrixLine_PT."Source Type", CurrentAvailMatrixLine_PT."Source Document Type",
          CurrentAvailMatrixLine_PT."Source Document No.", CurrentAvailMatrixLine_PT."Item No.", CurrentAvailMatrixLine_PT."Size Run",
          CurrentAvailMatrixLine_PT.Colour, CurrentAvailMatrixLine_PT."Line No.");

        RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);

        for Index_L := AvailabilityMatrixLine_PT.FieldNo("Field 1") to AvailabilityMatrixLine_PT.FieldNo("Field 20") do begin
            if RecRef_LTR.FieldExist(Index_L) then begin
                if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then
                    DecimalBuffer_L := 0;
                DecimalBufferColsTotal_L := DecimalBufferColsTotal_L + DecimalBuffer_L;
            end;
        end;

        AvailabilityMatrixLine_PT."Total Quantity" := DecimalBufferColsTotal_L;

        LineDiscountAmount_L := Round(Round(AvailabilityMatrixLine_PT."Total Quantity" * Price_G, 0.01) *
          Discount_G / 100, 0.01);
        AvailabilityMatrixLine_PT."Amount Total" := Round(AvailabilityMatrixLine_PT."Total Quantity" * Price_G, 0.01) -
          LineDiscountAmount_L;
        AvailabilityMatrixLine_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetHasChanged(): Boolean
    begin
        exit(HasChanged_G);
    end;

    [Scope('OnPrem')]
    procedure SetOrderQuantities(SalesLine_PT: Record "Sales Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailabilityMatrixLine2_PT: Record "BET FN Availability Matrix Ln")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RecRefSales_LTR: RecordRef;
        RecRefAvail_LTR: RecordRef;
        RecRefSum_LTR: RecordRef;
        RecRefToShip_LTR: RecordRef;
        FieldRefSales_LFR: FieldRef;
        FieldRefToShip_LFR: FieldRef;
        FieldRefAvail_LFR: FieldRef;
        FieldRefSum_LFR: FieldRef;
        Index_L: Integer;
        NextLineNo_L: Integer;
        SalesDec_L: Decimal;
        SumDec_L: Decimal;
        LineFound_L: Boolean;
        ModifyMatrixBuffer_L: Boolean;
        ShippedTxt: Label 'May be shipped.';
    begin
        FashionSetup_LT.Get();

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetCurrentKey("Item No.", Colour, "Size Run", "Delivery Date");
        MatrixBuffer_PT.SetRange("Item No.", SalesLine_PT."No.");
        MatrixBuffer_PT.SetRange("Size Run", SalesLine_PT."BET FN Size Run");
        MatrixBuffer_PT.SetRange(Colour, SalesLine_PT."BET FN Colour");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        if MatrixBuffer_PT.Find('-') then begin
            RecRefSum_LTR.Open(Database::"BET FN Matrix Buffer");

            Price_G := MatrixBuffer_PT.Price;
            Price2_G := MatrixBuffer_PT."Price 2";
            Discount_G := MatrixBuffer_PT."Discount %";

            NextLineNo_L := 10001;

            repeat
                ModifyMatrixBuffer_L := false;

                AvailabilityMatrixLine_PT.Reset();
                AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
                AvailabilityMatrixLine_PT.SetRange(Date, MatrixBuffer_PT."Delivery Date");
                LineFound_L := AvailabilityMatrixLine_PT.FindFirst();

                if not LineFound_L then begin
                    AvailabilityMatrixLine_PT.Reset();
                    AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
                    AvailabilityMatrixLine_PT.SetFilter(Date, '<%1', MatrixBuffer_PT."Delivery Date");
                    if AvailabilityMatrixLine_PT.FindLast() then
                        NextLineNo_L := AvailabilityMatrixLine_PT."Line No." + 1
                    else
                        NextLineNo_L := 10001;

                    AvailabilityMatrixLine_PT.Init();
                    AvailabilityMatrixLine_PT."Line Type" := AvailabilityMatrixLine_PT."Line Type"::"To ship";
                    AvailabilityMatrixLine_PT.Date := MatrixBuffer_PT."Delivery Date";
                    AvailabilityMatrixLine_PT.Text := ShippedTxt;
                    AvailabilityMatrixLine_PT."Item No." := MatrixBuffer_PT."Item No.";
                    AvailabilityMatrixLine_PT."Size Run" := MatrixBuffer_PT."Size Run";
                    AvailabilityMatrixLine_PT.Colour := MatrixBuffer_PT.Colour;
                    AvailabilityMatrixLine_PT.Description := MatrixBuffer_PT.Description;
                    AvailabilityMatrixLine_PT."Description 2" := MatrixBuffer_PT."Description 2";
                    AvailabilityMatrixLine_PT."Description 3" := MatrixBuffer_PT."Description 3";
                    AvailabilityMatrixLine_PT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 1;

                    AvailabilityMatrixLine_PT."Source Type" := AvailabilityMatrixLine_PT."Source Type"::"Sales Order";
                    AvailabilityMatrixLine_PT."Source Document Type" := "Sales Document Type".FromInteger(MatrixBuffer_PT."Source Subtype");
                    AvailabilityMatrixLine_PT."Source Document No." := MatrixBuffer_PT."Source No.";
                    AvailabilityMatrixLine_PT.Insert();

                    AvailabilityMatrixLine2_PT.Init();
                    AvailabilityMatrixLine2_PT.TransferFields(AvailabilityMatrixLine_PT);
                    AvailabilityMatrixLine2_PT.Insert();

                    LineFound_L := true;
                end;

                if LineFound_L then
                    RecRefToShip_LTR.GetTable(AvailabilityMatrixLine_PT);

                RecRefSales_LTR.GetTable(MatrixBuffer_PT);
                for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 20") do begin
                    FieldRefSum_LFR := RecRefSum_LTR.Field(Index_L);
                    FieldRefSales_LFR := RecRefSales_LTR.Field(Index_L);

                    if LineFound_L then begin
                        FieldRefToShip_LFR := RecRefToShip_LTR.Field(Index_L - 801);
                        FieldRefToShip_LFR.Value(FieldRefSales_LFR.Value());
                    end;

                    if not Evaluate(SalesDec_L, Format(FieldRefSales_LFR.Value())) then
                        SalesDec_L := 0;
                    if not Evaluate(SumDec_L, Format(FieldRefSum_LFR.Value())) then
                        SumDec_L := 0;
                    if SalesDec_L + SumDec_L > 0 then
                        FieldRefSum_LFR.Value(Format(SalesDec_L + SumDec_L));
                end;

                if LineFound_L then
                    RecRefToShip_LTR.Modify();

                if ModifyMatrixBuffer_L then
                    RecRefSales_LTR.Modify();

            until MatrixBuffer_PT.Next() = 0;
        end;

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Order);
        if AvailabilityMatrixLine_PT.FindFirst() then begin
            RecRefAvail_LTR.GetTable(AvailabilityMatrixLine_PT);
            for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 20") do begin
                FieldRefSum_LFR := RecRefSum_LTR.Field(Index_L);
                FieldRefAvail_LFR := RecRefAvail_LTR.Field(Index_L - 801);
                if Format(FieldRefSum_LFR.Value()) <> '' then
                    FieldRefAvail_LFR.Value(Format(FieldRefSum_LFR.Value()));
            end;
            RecRefAvail_LTR.Modify();

            for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 20") do begin
                FieldRefAvail_LFR := RecRefAvail_LTR.Field(Index_L - 801);
                DistributeOrderQuantity(AvailabilityMatrixLine_PT, TempAvailabilityMatrixLine_GTT, TempAvailMatrixLineShow_GTT,
                  Index_L - 801, Format(FieldRefAvail_LFR.Value()));
            end;
        end;

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Order);
        if AvailabilityMatrixLine_PT.FindFirst() then
            UpdateTotals(AvailabilityMatrixLine_PT, TempAvailMatrixLineShow_GTT);

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
        if AvailabilityMatrixLine_PT.Find('-') then begin
            repeat
                UpdateTotals(AvailabilityMatrixLine_PT, TempAvailMatrixLineShow_GTT);
            until AvailabilityMatrixLine_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure DisbandIntoMatrixBuffer(SalesLine_PT: Record "Sales Line"; var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        SalesHeader_LT: Record "Sales Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        RecRefAvail_LTR: RecordRef;
        RecRefSales_LTR: RecordRef;
        FieldRefAvail_LFR: FieldRef;
        FieldRefSales_LFR: FieldRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        LineInserted_L: Boolean;
        LineModified_L: Boolean;
    begin
        FashionSetup_LT.Get();

        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", SalesLine_PT."No.");
        MatrixBuffer_PT.SetRange("Size Run", SalesLine_PT."BET FN Size Run");
        MatrixBuffer_PT.SetRange(Colour, SalesLine_PT."BET FN Colour");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                AvailabilityMatrixLine_PT.Reset();
                AvailabilityMatrixLine_PT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                AvailabilityMatrixLine_PT.SetRange("Size Run", MatrixBuffer_PT."Size Run");
                AvailabilityMatrixLine_PT.SetRange(Colour, MatrixBuffer_PT.Colour);
                AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
                AvailabilityMatrixLine_PT.SetRange(Date, MatrixBuffer_PT."Delivery Date");
                AvailabilityMatrixLine_PT.SetRange("Line Modified", true);
                if not AvailabilityMatrixLine_PT.IsEmpty() then begin
                    RecRefSales_LTR.GetTable(MatrixBuffer_PT);
                    for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 20") do begin
                        FieldRefSales_LFR := RecRefSales_LTR.Field(Index_L);
                        FieldRefSales_LFR.Value('');
                    end;
                    RecRefSales_LTR.Modify();
                end;
            until MatrixBuffer_PT.Next() = 0;
        end;

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Item No.", SalesLine_PT."No.");
        AvailabilityMatrixLine_PT.SetRange("Size Run", SalesLine_PT."BET FN Size Run");
        AvailabilityMatrixLine_PT.SetRange(Colour, SalesLine_PT."BET FN Colour");
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
        AvailabilityMatrixLine_PT.SetRange("Line Modified", true);
        if AvailabilityMatrixLine_PT.FindSet(true, false) then begin
            repeat
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", SalesLine_PT."No.");
                MatrixBuffer_PT.SetRange("Size Run", SalesLine_PT."BET FN Size Run");
                MatrixBuffer_PT.SetRange(Colour, SalesLine_PT."BET FN Colour");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);

                if MatrixBuffer_PT.Find('-') then begin
                    LineModified_L := false;
                    repeat
                        RecRefAvail_LTR.GetTable(AvailabilityMatrixLine_PT);

                        if MatrixBuffer_PT."Delivery Date" = AvailabilityMatrixLine_PT.Date then begin
                            RecRefSales_LTR.GetTable(MatrixBuffer_PT);
                            for Index_L := AvailabilityMatrixLine_PT.FieldNo("Field 1") to AvailabilityMatrixLine_PT.FieldNo("Field 20") do begin
                                FieldRefAvail_LFR := RecRefAvail_LTR.Field(Index_L);
                                FieldRefSales_LFR := RecRefSales_LTR.Field(Index_L + 801);
                                FieldRefSales_LFR.Value(FieldRefAvail_LFR.Value());
                            end;

                            FieldRefSales_LFR := RecRefSales_LTR.Field(MatrixBuffer_PT.FieldNo("Line Modified"));
                            FieldRefSales_LFR.Value(true);

                            RecRefSales_LTR.Modify();
                            LineModified_L := true;
                        end;
                    until MatrixBuffer_PT.Next() = 0;

                    if not LineModified_L then begin
                        MatrixBuffer_PT."Entry No." := MatrixBuffer_PT."Entry No." + 10;
                        MatrixBuffer_PT."Delivery Date" := AvailabilityMatrixLine_PT.Date;
                        MatrixBuffer_PT."Delivery Date 2" := 0D;

                        RecRefSales_LTR.GetTable(MatrixBuffer_PT);
                        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 20") do begin
                            FieldRefSales_LFR := RecRefSales_LTR.Field(Index_L);
                            FieldRefSales_LFR.Value('');
                        end;

                        LineInserted_L := false;
                        for Index_L := AvailabilityMatrixLine_PT.FieldNo("Field 1") to AvailabilityMatrixLine_PT.FieldNo("Field 20") do begin
                            FieldRefAvail_LFR := RecRefAvail_LTR.Field(Index_L);

                            if not Evaluate(DecimalBuffer_L, Format(FieldRefAvail_LFR.Value())) then
                                DecimalBuffer_L := 0;

                            if (DecimalBuffer_L <> 0) and not LineInserted_L then begin
                                FieldRefSales_LFR := RecRefSales_LTR.Field(MatrixBuffer_PT.FieldNo("Line Modified"));
                                FieldRefSales_LFR.Value(true);

                                RecRefSales_LTR.Insert();
                                LineInserted_L := true;
                            end;

                            if LineInserted_L then begin
                                FieldRefSales_LFR := RecRefSales_LTR.Field(Index_L + 801);
                                FieldRefSales_LFR.Value(FieldRefAvail_LFR.Value());
                            end;
                        end;
                        if LineInserted_L then
                            RecRefSales_LTR.Modify();
                    end;
                end;

                AvailabilityMatrixLine_PT."Line Modified" := false;
                AvailabilityMatrixLine_PT.Modify();
            until AvailabilityMatrixLine_PT.Next() = 0;
        end;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                TempMatrixBuffer_LTT.Init();
                TempMatrixBuffer_LTT.TransferFields(MatrixBuffer_PT);
                TempMatrixBuffer_LTT.Insert();
            until MatrixBuffer_PT.Next() = 0;
        end;
        MatrixBuffer_PT.Reset();

        TempMatrixBuffer_LTT.Reset();
        if TempMatrixBuffer_LTT.Find('-') then begin
            repeat
                MatrixMgt_GC.CreateTotals(MatrixBuffer_PT, TempMatrixBuffer_LTT."Entry No.");
            until TempMatrixBuffer_LTT.Next() = 0;
        end;

        HasChanged_G := true;
    end;

    [Scope('OnPrem')]
    procedure GetUpdatedMatrixBuffer(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    begin
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.DeleteAll();

        TempMatrixBuffer_GTT.Reset();
        if TempMatrixBuffer_GTT.Find('-') then begin
            repeat
                MatrixBuffer_PT.Init();
                MatrixBuffer_PT.TransferFields(TempMatrixBuffer_GTT);
                MatrixBuffer_PT.Insert();
            until TempMatrixBuffer_GTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateRemQuantity(OldAvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; CurrentAvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; FieldNo_P: Integer)
    var
        RecRefOld_LTR: RecordRef;
        RecRefCurrent_LTR: RecordRef;
        RecRefOrder_LTR: RecordRef;
        RecRefRemaining_LTR: RecordRef;
        RecRefToShip_LTR: RecordRef;
        FieldRefOrder_LFR: FieldRef;
        FieldRefRemaining_LFR: FieldRef;
        FieldRefToShip_LFR: FieldRef;
        DecimalBufferOld_L: Decimal;
        DecimalBufferCurrent_L: Decimal;
        DecimalBufferTotal_L: Decimal;
        LineDiscountAmount_L: Decimal;
        TotalQuantity_L: Decimal;
        TotalAmount_L: Decimal;
        DecimalBufferToShip_L: Decimal;
        DecimalBufferToShipTotal_L: Decimal;
    begin
        RecRefOld_LTR.GetTable(OldAvailMatrixLine_PT);
        RecRefCurrent_LTR.GetTable(CurrentAvailMatrixLine_PT);

        if not Evaluate(DecimalBufferOld_L, Format(RecRefOld_LTR.Field(FieldNo_P))) then
            DecimalBufferOld_L := 0;

        if not Evaluate(DecimalBufferCurrent_L, Format(RecRefCurrent_LTR.Field(FieldNo_P))) then
            DecimalBufferCurrent_L := 0;

        AvailMatrixLine_PT.Reset();
        AvailMatrixLine_PT.SetRange("Line Type", AvailMatrixLine_PT."Line Type"::Remaining);
        AvailMatrixLine_PT.FindFirst();
        RecRefRemaining_LTR.GetTable(AvailMatrixLine_PT);
        FieldRefRemaining_LFR := RecRefRemaining_LTR.Field(FieldNo_P);

        AvailMatrixLine_PT.Reset();
        AvailMatrixLine_PT.SetRange("Line Type", AvailMatrixLine_PT."Line Type"::Order);
        AvailMatrixLine_PT.FindFirst();
        RecRefOrder_LTR.GetTable(AvailMatrixLine_PT);
        FieldRefOrder_LFR := RecRefOrder_LTR.Field(FieldNo_P);

        AvailMatrixLine_PT.Reset();
        AvailMatrixLine_PT.SetRange("Line Type", AvailMatrixLine_PT."Line Type"::"To ship");
        if AvailMatrixLine_PT.Find('-') then begin
            repeat
                RecRefToShip_LTR.GetTable(AvailMatrixLine_PT);
                FieldRefToShip_LFR := RecRefToShip_LTR.Field(FieldNo_P);
                if not Evaluate(DecimalBufferToShip_L, Format(FieldRefToShip_LFR.Value())) then
                    DecimalBufferToShip_L := 0;

                DecimalBufferToShipTotal_L := DecimalBufferToShipTotal_L + DecimalBufferToShip_L;
            until AvailMatrixLine_PT.Next() = 0;
        end;

        FieldRefOrder_LFR.Value(Format(DecimalBufferToShipTotal_L - DecimalBufferOld_L + DecimalBufferCurrent_L));

        FieldRefOrder_LFR := RecRefOrder_LTR.Field(AvailMatrixLine_PT.FieldNo("Total Quantity"));
        if not Evaluate(DecimalBufferTotal_L, Format(FieldRefOrder_LFR.Value())) then
            DecimalBufferTotal_L := 0;
        FieldRefOrder_LFR.Value(DecimalBufferTotal_L - DecimalBufferOld_L + DecimalBufferCurrent_L);

        TotalQuantity_L := DecimalBufferTotal_L - DecimalBufferOld_L + DecimalBufferCurrent_L;
        LineDiscountAmount_L := Round(Round(TotalQuantity_L * Price_G, 0.01) * Discount_G / 100, 0.01);
        TotalAmount_L := Round(TotalQuantity_L * Price_G, 0.01) - LineDiscountAmount_L;

        FieldRefOrder_LFR := RecRefOrder_LTR.Field(AvailMatrixLine_PT.FieldNo("Amount Total"));
        FieldRefOrder_LFR.Value(TotalAmount_L);

        RecRefOrder_LTR.Modify();

        FieldRefRemaining_LFR.Value(Format(''));
        FieldRefRemaining_LFR := RecRefRemaining_LTR.Field(AvailMatrixLine_PT.FieldNo("Total Quantity"));
        FieldRefRemaining_LFR.Value(0);
        FieldRefRemaining_LFR := RecRefRemaining_LTR.Field(AvailMatrixLine_PT.FieldNo("Amount Total"));
        FieldRefRemaining_LFR.Value(0);
        RecRefRemaining_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure DeleteQuantitiesToShip(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailMatrixLineShow_PT: Record "BET FN Availability Matrix Ln")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RecRef_LTR: RecordRef;
        RecRefOrder_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
    begin
        FashionSetup_LT.Get();

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
        if AvailabilityMatrixLine_PT.Find('-') then begin
            repeat
                RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);
                for Index_L := TempAvailabilityMatrixLine_GTT.FieldNo("Field 1") to TempAvailabilityMatrixLine_GTT.FieldNo("Field 20") do begin
                    FieldRef_LFR := RecRef_LTR.Field(Index_L);
                    FieldRef_LFR.Value('');
                end;
                RecRef_LTR.Modify();
                UpdateTotals(AvailabilityMatrixLine_PT, AvailabilityMatrixLine_PT);
            until AvailabilityMatrixLine_PT.Next() = 0;
        end;

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Order);
        AvailabilityMatrixLine_PT.FindFirst();
        RecRefOrder_LTR.GetTable(AvailabilityMatrixLine_PT);

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Remaining);
        AvailabilityMatrixLine_PT.FindFirst();
        RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);
        for Index_L := TempAvailabilityMatrixLine_GTT.FieldNo("Field 1") to TempAvailabilityMatrixLine_GTT.FieldNo("Field 20") do begin
            FieldRef_LFR := RecRef_LTR.Field(Index_L);
            FieldRef_LFR.Value(Format(RecRefOrder_LTR.Field(Index_L)));
        end;
        RecRef_LTR.Modify();
        UpdateTotals(AvailabilityMatrixLine_PT, AvailabilityMatrixLine_PT);

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::"To ship");
        if AvailMatrixLineShow_PT.Find('-') then begin
            repeat
                RecRef_LTR.GetTable(AvailMatrixLineShow_PT);
                for Index_L := TempAvailabilityMatrixLine_GTT.FieldNo("Field 1") to TempAvailabilityMatrixLine_GTT.FieldNo("Field 20") do begin
                    FieldRef_LFR := RecRef_LTR.Field(Index_L);
                    FieldRef_LFR.Value('');
                end;
                RecRef_LTR.Modify();
                UpdateTotals(AvailMatrixLineShow_PT, AvailMatrixLineShow_PT);
            until AvailMatrixLineShow_PT.Next() = 0;
        end;

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Order);
        AvailMatrixLineShow_PT.FindFirst();
        RecRefOrder_LTR.GetTable(AvailMatrixLineShow_PT);

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Remaining);
        AvailMatrixLineShow_PT.FindFirst();
        RecRef_LTR.GetTable(AvailMatrixLineShow_PT);
        for Index_L := TempAvailabilityMatrixLine_GTT.FieldNo("Field 1") to TempAvailabilityMatrixLine_GTT.FieldNo("Field 20") do begin
            FieldRef_LFR := RecRef_LTR.Field(Index_L);
            FieldRef_LFR.Value(Format(RecRefOrder_LTR.Field(Index_L)));
        end;
        RecRef_LTR.Modify();
        UpdateTotals(AvailMatrixLineShow_PT, AvailMatrixLineShow_PT);
    end;

    [Scope('OnPrem')]
    procedure SetCompleteShipmentDate(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var AvailMatrixLineShow_PT: Record "BET FN Availability Matrix Ln")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RecRefOrder_LTR: RecordRef;
        RecRefAvail_LTR: RecordRef;
        RecRefToShip_LTR: RecordRef;
        RecRefRemaining_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        CompletShipmentDateFound_L: Boolean;
        DecimalBufferOrder_L: Decimal;
        DecimalBufferAvail_L: Decimal;
        DateBuffer_L: Date;
        CompleteShipmentNotFoundErr: Label 'Complete shipment date not found.';
    begin
        FashionSetup_LT.Get();

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Order);
        AvailMatrixLineShow_PT.FindFirst();
        RecRefOrder_LTR.GetTable(AvailMatrixLineShow_PT);

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Available);
        if AvailMatrixLineShow_PT.Find('-') then begin
            repeat
                RecRefAvail_LTR.GetTable(AvailMatrixLineShow_PT);
                for Index_L := TempAvailMatrixLineShow_GTT.FieldNo("Field 1") to TempAvailMatrixLineShow_GTT.FieldNo("Field 20") do begin
                    if not Evaluate(DecimalBufferOrder_L, Format(RecRefOrder_LTR.Field(Index_L))) then
                        DecimalBufferOrder_L := 0;

                    if not Evaluate(DecimalBufferAvail_L, Format(RecRefAvail_LTR.Field(Index_L))) then
                        DecimalBufferAvail_L := 0;

                    if DecimalBufferAvail_L < DecimalBufferOrder_L then
                        Index_L := TempAvailMatrixLineShow_GTT.FieldNo("Field 20")
                    else
                        if Index_L = TempAvailMatrixLineShow_GTT.FieldNo("Field 20") then
                            CompletShipmentDateFound_L := true;
                end;
            until (AvailMatrixLineShow_PT.Next() = 0) or CompletShipmentDateFound_L;
        end;

        if not CompletShipmentDateFound_L then
            Error(CompleteShipmentNotFoundErr);

        DeleteQuantitiesToShip(AvailabilityMatrixLine_PT, AvailMatrixLineShow_PT);

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::"To ship");

        if not Evaluate(DateBuffer_L, Format(RecRefAvail_LTR.Field(TempAvailMatrixLineShow_GTT.FieldNo(Date)))) then
            DateBuffer_L := 0D;

        AvailMatrixLineShow_PT.SetRange(Date, DateBuffer_L);
        if AvailMatrixLineShow_PT.FindFirst() then begin
            RecRefToShip_LTR.GetTable(AvailMatrixLineShow_PT);
            for Index_L := TempAvailMatrixLineShow_GTT.FieldNo("Field 1") to TempAvailMatrixLineShow_GTT.FieldNo("Field 20") do begin
                FieldRef_LFR := RecRefToShip_LTR.Field(Index_L);
                FieldRef_LFR.Value(Format(RecRefOrder_LTR.Field(Index_L)));
            end;
            RecRefToShip_LTR.Modify();

            UpdateTotals(AvailMatrixLineShow_PT, AvailMatrixLineShow_PT);
        end;

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::"To ship");

        if not Evaluate(DateBuffer_L, Format(RecRefAvail_LTR.Field(TempAvailMatrixLineShow_GTT.FieldNo(Date)))) then
            DateBuffer_L := 0D;

        AvailMatrixLineShow_PT.SetRange(Date, DateBuffer_L);
        if AvailMatrixLineShow_PT.FindFirst() then begin
            AvailabilityMatrixLine_PT.Get(AvailMatrixLineShow_PT."Source Type", AvailMatrixLineShow_PT."Source Document Type",
              AvailMatrixLineShow_PT."Source Document No.", AvailMatrixLineShow_PT."Item No.", AvailMatrixLineShow_PT."Size Run",
              AvailMatrixLineShow_PT.Colour, AvailMatrixLineShow_PT."Line No.");

            AvailabilityMatrixLine_PT := AvailMatrixLineShow_PT;
            AvailabilityMatrixLine_PT.Modify();
        end;

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Remaining);
        if AvailMatrixLineShow_PT.FindFirst() then begin
            RecRefRemaining_LTR.GetTable(AvailMatrixLineShow_PT);
            for Index_L := TempAvailMatrixLineShow_GTT.FieldNo("Field 1") to TempAvailMatrixLineShow_GTT.FieldNo("Field 20") do begin
                FieldRef_LFR := RecRefRemaining_LTR.Field(Index_L);
                FieldRef_LFR.Value('');
            end;

            FieldRef_LFR := RecRefRemaining_LTR.Field(TempAvailMatrixLineShow_GTT.FieldNo("Total Quantity"));
            FieldRef_LFR.Value(0);

            RecRefRemaining_LTR.Modify();
        end;

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.SetRange("Line Type", AvailMatrixLineShow_PT."Line Type"::Remaining);
        if AvailMatrixLineShow_PT.FindFirst() then begin
            AvailabilityMatrixLine_PT.Get(AvailMatrixLineShow_PT."Source Type", AvailMatrixLineShow_PT."Source Document Type",
              AvailMatrixLineShow_PT."Source Document No.", AvailMatrixLineShow_PT."Item No.", AvailMatrixLineShow_PT."Size Run",
              AvailMatrixLineShow_PT.Colour, AvailMatrixLineShow_PT."Line No.");

            AvailabilityMatrixLine_PT := AvailMatrixLineShow_PT;
            AvailabilityMatrixLine_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure FilterAdditionalDateLines()
    begin
        if ShowAdditionalDateLines_G then
            Rec.SetRange("Additional Date Line")
        else
            Rec.SetRange("Additional Date Line", false);
    end;

    [Scope('OnPrem')]
    procedure SetSuspendAvailCheck(SetSuspendAvailCheck_P: Boolean)
    begin
        SuspendAvailCheck_G := SetSuspendAvailCheck_P;
    end;

    [Scope('OnPrem')]
    procedure CallDisband()
    begin
        DisbandIntoMatrixBuffer(SalesLine_GT, TempAvailMatrixLineShow_GTT, TempMatrixBuffer_GTT);
    end;

    [Scope('OnPrem')]
    procedure UpdateAvailability()
    var
        TempAvailMatrixLineParam_LTT: Record "BET FN Availability Matrix Ln" temporary;
        AvailabilityInformation_LP: Page "BET FN Availability Info";
    begin
        AvailabilityInformation_LP.CreateAvailabilityInfo(SalesLine_GT, TempAvailMatrixLineParam_LTT, '', true, true);
        AvailabilityInformation_LP.GetGlobalRecords(TempAvailabilityMatrixLine_GTT, TempAvailMatrixLineShow_GTT);
        SetOrderQuantities(SalesLine_GT, TempMatrixBuffer_GTT, TempAvailMatrixLineShow_GTT, TempAvailabilityMatrixLine_GTT);
    end;

    local procedure SetFieldsEditable()
    var
        Editable_L: Boolean;
        LineEditable_L: Boolean;
    begin
        LineEditable_L := IsEditable(Rec);

        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 1"));
        "Field 1Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 2"));
        "Field 2Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 3"));
        "Field 3Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 4"));
        "Field 4Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 5"));
        "Field 5Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 6"));
        "Field 6Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 7"));
        "Field 7Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 8"));
        "Field 8Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 9"));
        "Field 9Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 10"));
        "Field 10Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 11"));
        "Field 11Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 12"));
        "Field 12Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 13"));
        "Field 13Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 14"));
        "Field 14Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 15"));
        "Field 15Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 16"));
        "Field 16Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 17"));
        "Field 17Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 18"));
        "Field 18Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 19"));
        "Field 19Editable" := Editable_L;
        Editable_L := LineEditable_L and AvailabilityCalcMgt_GC.CheckIfVariantExists(TempAvailMatrixLineShow_GTT, Rec, Rec.FieldNo("Field 20"));
        "Field 20Editable" := Editable_L;
    end;

    local procedure FieldOnAfterValidate(FieldNo_P: Integer; FieldValue_P: Code[10])
    begin
        if Rec."Line Type" = Rec."Line Type"::Order then
            DistributeOrderQuantity(Rec, TempAvailabilityMatrixLine_GTT, TempAvailMatrixLineShow_GTT, FieldNo_P, FieldValue_P);

        UpdateTotals(Rec, TempAvailMatrixLineShow_GTT);
        Rec.Get(Rec."Source Type", Rec."Source Document Type", Rec."Source Document No.", Rec."Item No.", Rec."Size Run", Rec.Colour, Rec."Line No.");
        CurrPage.Update(false);
    end;

    local procedure DateOnFormat()
    begin
        DateEmphasize := IsBold(Rec);

        if Rec."Additional Date Line" then;
    end;

    local procedure CWTextGOnFormat()
    begin
        CWTextEmphasize := IsBold(Rec);
    end;

    local procedure GetSizeFieldFormat(): Text
    begin
        // if "Start Date" = 0D then begin
        //     // BOLD
        // end;

        case Rec."Line Type" of
            Rec."Line Type"::"To ship":
                exit('StandardAccent');
            Rec."Line Type"::Order:
                exit('Ambiguous');
            Rec."Line Type"::Remaining:
                exit('Subordinate');
        end;
    end;

    local procedure TotalQuantityTextOnFormat(var Text: Text[1024])
    begin
        "Total QuantityEmphasize" := IsBold(Rec);

        if IsGreen(Rec) then;

        if IsBlue(Rec) then;

        if IsRed(Rec) then
            "Total QuantityAttention" := true;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure AmountTotalOnFormat()
    begin
        "Amount TotalEmphasize" := IsBold(Rec);

        if IsGreen(Rec) then;

        if IsBlue(Rec) then;

        if IsRed(Rec) then
            "Amount TotalAttention" := true;
    end;
}

