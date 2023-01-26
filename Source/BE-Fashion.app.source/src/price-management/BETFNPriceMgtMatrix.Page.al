/// <summary>
/// 
/// 
/// Modules: [price-management]
/// </summary>
page 5232625 "BET FN Price Mgt Matrix"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    UsageCategory = None;
    Caption = 'Price Management Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Matrix Buffer";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Caption = 'Item No.';
                    Editable = false;
                }
            }
            repeater(Control5079223)
            {
                Editable = Editable2_G;
                FreezeColumn = Price;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                    StyleExpr = StyleVar_G;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Caption = 'Size Run Code';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price.';
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.UpdateSizePricesFromColourPrice(Rec);
                        if xRec.Price <> Rec.Price then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = SizeCaption_G[1];
                    Editable = Field1Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 1", false);
                        if xRec."Field 1" <> Rec."Field 1" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = SizeCaption_G[2];
                    Editable = Field2Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 2", false);
                        if xRec."Field 2" <> Rec."Field 2" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = SizeCaption_G[3];
                    Editable = Field3Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 3", false);
                        if xRec."Field 3" <> Rec."Field 3" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = SizeCaption_G[4];
                    Editable = Field4Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 4", false);
                        if xRec."Field 4" <> Rec."Field 4" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = SizeCaption_G[5];
                    Editable = Field5Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 5", false);
                        if xRec."Field 5" <> Rec."Field 5" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = SizeCaption_G[6];
                    Editable = Field6Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 6", false);
                        if xRec."Field 6" <> Rec."Field 6" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = SizeCaption_G[7];
                    Editable = Field7Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 7", false);
                        if xRec."Field 7" <> Rec."Field 7" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = SizeCaption_G[8];
                    Editable = Field8Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 8", false);
                        if xRec."Field 8" <> Rec."Field 8" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = SizeCaption_G[9];
                    Editable = Field9Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 9", false);
                        if xRec."Field 9" <> Rec."Field 9" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = SizeCaption_G[10];
                    Editable = Field10Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 10", false);
                        if xRec."Field 10" <> Rec."Field 10" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = SizeCaption_G[11];
                    Editable = Field11Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 11", false);
                        if xRec."Field 11" <> Rec."Field 11" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = SizeCaption_G[12];
                    Editable = Field12Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 12", false);
                        if xRec."Field 12" <> Rec."Field 12" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = SizeCaption_G[13];
                    Editable = Field13Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 13", false);
                        if xRec."Field 13" <> Rec."Field 13" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = SizeCaption_G[14];
                    Editable = Field14Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 14", false);
                        if xRec."Field 14" <> Rec."Field 14" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = SizeCaption_G[15];
                    Editable = Field15Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 15", false);
                        if xRec."Field 15" <> Rec."Field 15" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = SizeCaption_G[16];
                    Editable = Field16Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 16", false);
                        if xRec."Field 16" <> Rec."Field 16" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = SizeCaption_G[17];
                    Editable = Field17Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 17", false);
                        if xRec."Field 17" <> Rec."Field 17" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = SizeCaption_G[18];
                    Editable = Field18Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 18", false);
                        if xRec."Field 18" <> Rec."Field 18" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = SizeCaption_G[19];
                    Editable = Field19Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 19", false);
                        if xRec."Field 19" <> Rec."Field 19" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = SizeCaption_G[20];
                    Editable = Field20Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 20", false);
                        if xRec."Field 20" <> Rec."Field 20" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = SizeCaption_G[21];
                    Editable = Field21Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 21", false);
                        if xRec."Field 21" <> Rec."Field 21" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = SizeCaption_G[22];
                    Editable = Field22Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 22", false);
                        if xRec."Field 22" <> Rec."Field 22" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = SizeCaption_G[23];
                    Editable = Field23Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 23", false);
                        if xRec."Field 23" <> Rec."Field 23" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = SizeCaption_G[24];
                    Editable = Field24Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 24", false);
                        if xRec."Field 24" <> Rec."Field 24" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = SizeCaption_G[25];
                    Editable = Field25Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 25", false);
                        if xRec."Field 25" <> Rec."Field 25" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = SizeCaption_G[26];
                    Editable = Field26Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 26", false);
                        if xRec."Field 26" <> Rec."Field 26" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 27"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = SizeCaption_G[27];
                    Editable = Field27Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 27", false);
                        if xRec."Field 27" <> Rec."Field 27" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = SizeCaption_G[28];
                    Editable = Field28Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 28", false);
                        if xRec."Field 28" <> Rec."Field 28" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = SizeCaption_G[29];
                    Editable = Field29Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 29", false);
                        if xRec."Field 29" <> Rec."Field 29" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = SizeCaption_G[30];
                    Editable = Field30Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 30", false);
                        if xRec."Field 30" <> Rec."Field 30" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = SizeCaption_G[31];
                    Editable = Field31Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 31", false);
                        if xRec."Field 31" <> Rec."Field 31" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = SizeCaption_G[32];
                    Editable = Field32Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 32", false);
                        if xRec."Field 32" <> Rec."Field 32" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = SizeCaption_G[33];
                    Editable = Field33Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 33", false);
                        if xRec."Field 33" <> Rec."Field 33" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = SizeCaption_G[34];
                    Editable = Field34Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 34", false);
                        if xRec."Field 34" <> Rec."Field 34" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = SizeCaption_G[35];
                    Editable = Field35Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 35", false);
                        if xRec."Field 35" <> Rec."Field 35" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = SizeCaption_G[36];
                    Editable = Field36Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 36", false);
                        if xRec."Field 36" <> Rec."Field 36" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = SizeCaption_G[37];
                    Editable = Field37Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 37", false);
                        if xRec."Field 37" <> Rec."Field 37" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = SizeCaption_G[38];
                    Editable = Field38Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 38", false);
                        if xRec."Field 38" <> Rec."Field 38" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = SizeCaption_G[39];
                    Editable = Field39Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 39", false);
                        if xRec."Field 39" <> Rec."Field 39" then
                            Rec."Line Modified" := true;
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = SizeCaption_G[40];
                    Editable = Field40Edtiable;
                    StyleExpr = PriceStyle_G;

                    trigger OnValidate()
                    begin
                        Clear(MatrixMgt_GC);
                        MatrixMgt_GC.FormatValue(Rec."Field 40", false);
                        if xRec."Field 40" <> Rec."Field 40" then
                            Rec."Line Modified" := true;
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
                    ApplicationArea = All;
                    Caption = 'Disband Matrix';
                    Tooltip = 'Disband the matrix and apply the changes to the source document';
                    Image = RefreshLines;
                    ShortCutKey = 'Ctrl+W';

                    trigger OnAction()
                    var
                        GrossSalesPriceRedMgt_LC: Codeunit "BET FN Price Mgt";
                    begin
                        Clear(GrossSalesPriceRedMgt_LC);
                        GrossSalesPriceRedMgt_LC.DisbandPriceMatrixIntoDetLine(Rec, PriceManagementLine_GT);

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

                actionref("Disband Price Matrix_Promoted"; "Disband Price Matrix")
                {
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
        Editable2_G := (Rec."Source Subtype" = 1) and (PriceManagement_GT.Status = PriceManagement_GT.Status::Open);

        SetStyleExpr();
    end;

    trigger OnOpenPage()
    begin
        ShowCaption();
    end;

    var
        PriceManagement_GT: Record "BET FN Price Mgt Header";
        PriceManagementLine_GT: Record "BET FN Price Mgt Line";
        MatrixMgt_GC: Codeunit "BET FN Matrix Mgt";
        PriceManagementMgt_GC: Codeunit "BET FN Price Mgt";
        SizeCaption_G: array[40] of Text;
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
        Field21Edtiable: Boolean;
        Field22Edtiable: Boolean;
        Field23Edtiable: Boolean;
        Field24Edtiable: Boolean;
        Field25Edtiable: Boolean;
        Field26Edtiable: Boolean;
        Field27Edtiable: Boolean;
        Field28Edtiable: Boolean;
        Field29Edtiable: Boolean;
        Field30Edtiable: Boolean;
        Field31Edtiable: Boolean;
        Field32Edtiable: Boolean;
        Field33Edtiable: Boolean;
        Field34Edtiable: Boolean;
        Field35Edtiable: Boolean;
        Field36Edtiable: Boolean;
        Field37Edtiable: Boolean;
        Field38Edtiable: Boolean;
        Field39Edtiable: Boolean;
        Field40Edtiable: Boolean;

    procedure CallCalcFunction(PriceMgtLine_PT: Record "BET FN Price Mgt Line")
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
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
            Rec.Reset();
            Rec.FindSet();
        end else
            Error(NoDetailLinesErr, PriceMgtLine_PT."Document No.", PriceMgtLine_PT."Line No.");
    end;

    procedure ShowCaption()
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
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
        SizesAssigned_LT.SetRange("Size Run", Rec."Size Run");
        if SizesAssigned_LT.FindSet() then begin
            Clear(RecRef_LTR);
            Clear(FieldRef_L);
            Clear(Counter_L);
            FieldNo_L := Rec.FieldNo("Field 1");
            Counter_L := 1;
            repeat
                SizeCaption_G[Counter_L] := '11,' + '' + ',' + '1' + ',' + SizesAssigned_LT.Size;
                if Rec."Source Subtype" = 1 then   // neue Preiszeile
                    SetEditable(Counter_L, PriceManagementMgt_GC.CheckIfOldPriceExist(Rec, FieldNo_L));
                Counter_L := Counter_L + 1;
                FieldNo_L := FieldNo_L + 1;
            until SizesAssigned_LT.Next() = 0;

            // beterna CLI 19.05.20 #1405...
            // statt: for FieldNo_L := (FieldNo("Field 1") + Counter_L) to (FieldNo("Field 20") + 1) do begin
            for FieldNo_L := (Rec.FieldNo("Field 1") + Counter_L) to (Rec.FieldNo("Field 40") + 1) do begin
                // ...beterna CLI 19.05.20
                SizeCaption_G[Counter_L] := '11,' + '' + ',' + '1' + ',' + ' ';
                SetEditable(Counter_L, false);
                Counter_L := Counter_L + 1;
            end;
        end;

        ColourCaption_G := '11,' + '' + ',' + '1' + ',' + ColourTxt;
    end;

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
            // beterna CLI 19.05.20 #1405...
            21:
                Field21Edtiable := SetEditable_P;
            22:
                Field22Edtiable := SetEditable_P;
            23:
                Field23Edtiable := SetEditable_P;
            24:
                Field24Edtiable := SetEditable_P;
            25:
                Field25Edtiable := SetEditable_P;
            26:
                Field26Edtiable := SetEditable_P;
            27:
                Field27Edtiable := SetEditable_P;
            28:
                Field28Edtiable := SetEditable_P;
            29:
                Field29Edtiable := SetEditable_P;
            30:
                Field30Edtiable := SetEditable_P;
            31:
                Field31Edtiable := SetEditable_P;
            32:
                Field32Edtiable := SetEditable_P;
            33:
                Field33Edtiable := SetEditable_P;
            34:
                Field34Edtiable := SetEditable_P;
            35:
                Field35Edtiable := SetEditable_P;
            36:
                Field36Edtiable := SetEditable_P;
            37:
                Field37Edtiable := SetEditable_P;
            38:
                Field38Edtiable := SetEditable_P;
            39:
                Field39Edtiable := SetEditable_P;
            40:
                Field40Edtiable := SetEditable_P;
        // ...beterna CLI 19.05.20
        end;
    end;

    procedure SetStyleExpr()
    begin
        case Rec."Source Subtype" of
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

