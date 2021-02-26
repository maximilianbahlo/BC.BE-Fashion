/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
page 5138669 "BET FN Planning View OTB"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning View OTB';
    CardPageID = "BET FN Planning View Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Planning View";
    SourceTableView = SORTING("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);

    layout
    {
        area(content)
        {
            group(Control5079200)
            {
                ShowCaption = false;
                field("Level Text"; LevelText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level Text.';
                    Caption = 'Level:';
                }
                field("Filter Text"; FilterText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter Text.';
                    Caption = 'Filters:';
                    Editable = false;
                    Width = 5000;

                    trigger OnAssistEdit()
                    begin
                        EditFilters();
                    end;
                }
                field("Fixed Block"; FixedBlock_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fixed Block.';
                    Caption = 'Calculate';

                    trigger OnValidate()
                    begin
                        SetFixed();
                    end;
                }
                field(LastUpdateControlDoc; PlanDoc_GT."Last Update Control Doc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the LastUpdateControlDoc.';
                    Caption = 'Last Update Control Doc';
                    Editable = false;
                }
            }
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                    Visible = ShowDate_G;
                }
                field("Date Description"; DateDescription_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Description.';
                    Caption = 'Month';
                    Editable = false;
                    Visible = ShowDateDescription_G;
                }
                field(I1; DescrArray_G[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I1.';
                    CaptionClass = IndexCaption_G[1];
                    Editable = false;
                    Visible = I1Visible_G;
                }
                field(I2; DescrArray_G[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I2.';
                    CaptionClass = IndexCaption_G[2];
                    Editable = false;
                    Visible = I2Visible_G;
                }
                field(I3; DescrArray_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I3.';
                    CaptionClass = IndexCaption_G[3];
                    Editable = false;
                    Visible = I3Visible_G;
                }
                field(I4; DescrArray_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I4.';
                    CaptionClass = IndexCaption_G[4];
                    Editable = false;
                    Visible = I4Visible_G;
                }
                field(I5; DescrArray_G[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I5.';
                    CaptionClass = IndexCaption_G[5];
                    Editable = false;
                    Visible = I5Visible_G;
                }
                field(I6; DescrArray_G[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I6.';
                    CaptionClass = IndexCaption_G[6];
                    Editable = false;
                    Visible = I6Visible_G;
                }
                field("Fixed"; Rec.Fixed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fixed.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        SetLineFixed();
                    end;
                }
                field("---------VORJAHR--------"; '---------VORJAHR--------')
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ---------VORJAHR--------.';
                    Caption = '---------VORJAHR--------';
                    Visible = false;
                }
                field("Ref. Sales Amount"; Rec."Ref. Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Amount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible001_G;
                }
                field("Ref. Sal. Am. incl. Discount"; Rec."Ref. Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sal. Am. incl. Discount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible002_G;
                }
                field("Ref. Cost of Sales"; Rec."Ref. Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible003_G;
                }
                field("Ref. Sales Discount"; Rec."Ref. Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Discount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible004_G;
                }
                field("Ref. Sales Discount %"; Rec."Ref. Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Discount %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible005_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Ref. Sales Init. Inv."; Rec."Ref. Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible006_G;
                }
                field("Ref. Sales Closing Inv."; Rec."Ref. Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible007_G;
                }
                field("Ref. Sales Inv. Change"; Rec."Ref. Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible008_G;
                }
                field("Ref. Gross Sales Pr. Reduction"; Rec."Ref. Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Gross Sales Pr. Reduction.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible009_G;
                }
                field("Ref. Sales Am. Purchase"; Rec."Ref. Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible010_G;
                }
                field("Ref. Sales Avg. Inv."; Rec."Ref. Sales Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible011_G;
                }
                field("Ref. Qty. Sale"; Rec."Ref. Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Sale.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible012_G;
                }
                field("Ref. Qty. Init. Inv."; Rec."Ref. Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible013_G;
                }
                field("Ref. Qty. Closing Inv."; Rec."Ref. Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible014_G;
                }
                field("Ref. Qty. Inv. Change"; Rec."Ref. Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible015_G;
                }
                field("Ref. Qty. Closing Inv. %"; Rec."Ref. Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible016_G;
                }
                field("Ref. Qty. Purchase"; Rec."Ref. Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible017_G;
                }
                field("Ref. Qty. Avg. Inv."; Rec."Ref. Qty. Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible018_G;
                }
                field("Ref. Cost Init. Inv."; Rec."Ref. Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible019_G;
                }
                field("Ref. Cost Closing Inv."; Rec."Ref. Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible020_G;
                }
                field("Ref. Cost Inv. Change"; Rec."Ref. Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible021_G;
                }
                field("Ref. Cost Avg. Inv."; Rec."Ref. Cost Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible022_G;
                }
                field("Ref. Cost Am. Purchase"; Rec."Ref. Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible023_G;
                }
                field("Ref. S.Price Sales"; Rec."Ref. S.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Sales.';
                    DecimalPlaces = 2 : 2;
                    Editable = false;
                    Visible = Visible024_G;
                }
                field("Ref. S.Price incl. Discount"; Rec."Ref. S.Price incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price incl. Discount.';
                    Editable = false;
                    Visible = Visible025_G;
                }
                field("Ref. S.Price Purchase"; Rec."Ref. S.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Purchase.';
                    Editable = false;
                    Visible = Visible026_G;
                }
                field("Ref. S.Price Init. Inv."; Rec."Ref. S.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Init. Inv.';
                    Editable = false;
                    Visible = Visible027_G;
                }
                field("Ref. S.Price Closing Inv."; Rec."Ref. S.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Closing Inv.';
                    Editable = false;
                    Visible = Visible028_G;
                }
                field("Ref. P.Price Sales"; Rec."Ref. P.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Sales.';
                    Editable = false;
                    Visible = Visible029_G;
                }
                field("Ref. P.Price Purchase"; Rec."Ref. P.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Purchase.';
                    Editable = false;
                    Visible = Visible030_G;
                }
                field("Ref. P.Price Init. Inv."; Rec."Ref. P.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Init. Inv.';
                    Editable = false;
                    Visible = Visible031_G;
                }
                field("Ref. P.Price Closing Inv."; Rec."Ref. P.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Closing Inv.';
                    Editable = false;
                    Visible = Visible032_G;
                }
                field("Ref. Inv. Turnover"; Rec."Ref. Inv. Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Inv. Turnover.';
                    Editable = false;
                    Visible = Visible033_G;
                }
                field("Ref. Calc. Sales %"; Rec."Ref. Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Sales %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible034_G;
                }
                field("Ref. Calc. Sales incl. Disc. %"; Rec."Ref. Calc. Sales incl. Disc. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Sales incl. Disc. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible035_G;
                }
                field("Ref. Calc. Purchase %"; Rec."Ref. Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Purchase %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible036_G;
                }
                field("Ref. Calc. Init. Inv. %"; Rec."Ref. Calc. Init. Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Init. Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible037_G;
                }
                field("Ref. Calc. Closing Inv. %"; Rec."Ref. Calc. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible038_G;
                }
                field("------PLANVORGABEN--------"; '------PLANVORGABEN--------')
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ------PLANVORGABEN--------.';
                    Caption = '------PLANVORGABEN--------';
                    Visible = false;
                }
                field("Plan Target Sales Amount"; Rec."Plan Target Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Sales Amount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible101_G;
                }
                field("Plan Target Discount"; Rec."Plan Target Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Discount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible102_G;
                }
                field("Plan Target G.S.P. Reduction"; Rec."Plan Target G.S.P. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target G.S.P. Reduction.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible103_G;
                }
                field("Plan Target Sal. Am. Purch."; Rec."Plan Target Sal. Am. Purch.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Sal. Am. Purch.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible104_G;
                }
                field("Plan Target Sales Init. Inv."; Rec."Plan Target Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Sales Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible105_G;
                }
                field("Plan Target Sales Closing Inv."; Rec."Plan Target Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible106_G;
                }
                field("Plan Target Qty. Sale"; Rec."Plan Target Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Qty. Sale.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible107_G;
                }
                field("Plan Target Qty. Purchase"; Rec."Plan Target Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Qty. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible108_G;
                }
                field("Plan Target Qty. Init. Inv."; Rec."Plan Target Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Qty. Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible109_G;
                }
                field("Plan Target Qty. Closing Inv."; Rec."Plan Target Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Qty. Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible110_G;
                }
                field("Plan Target Cost of Sales"; Rec."Plan Target Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible111_G;
                }
                field("Plan Target Cost Am. Purch."; Rec."Plan Target Cost Am. Purch.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Cost Am. Purch.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible112_G;
                }
                field("Plan Target Cost Init. Inv."; Rec."Plan Target Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Cost Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible113_G;
                }
                field("Plan Target Cost Closing Inv."; Rec."Plan Target Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Target Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible114_G;
                }
                field("----------PLANWERTE----------"; '----------PLANWERTE----------')
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ----------PLANWERTE----------.';
                    Caption = '----------PLANWERTE----------';
                    Visible = false;
                }
                field("Plan Sales Amount"; Rec."Plan Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible201_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Plan Sal. Am. Difference %"; Rec."Plan Sal. Am. Difference %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. Difference %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible202_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Discount"; Rec."Plan Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible203_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Discount %"; Rec."Plan Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible204_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Init. Inv."; Rec."Plan Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible205_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sal. Am. incl. Discount"; Rec."Plan Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. incl. Discount.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible206_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Closing Inv."; Rec."Plan Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible207_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Inv. Change"; Rec."Plan Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible208_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Gross Sales Pr. Reduction"; Rec."Plan Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible209_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Am. Purchase"; Rec."Plan Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible210_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Avg. Inv."; Rec."Plan Sales Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible211_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Sale"; Rec."Plan Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible212_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Sale Diff. %"; Rec."Plan Qty. Sale Diff. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale Diff. %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible213_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Init. Inv."; Rec."Plan Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible214_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Closing Inv."; Rec."Plan Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible215_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Inv. Change"; Rec."Plan Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible216_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Closing Inv. %"; Rec."Plan Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible217_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Purchase"; Rec."Plan Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible218_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Avg. Inv."; Rec."Plan Qty. Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible219_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost of Sales"; Rec."Plan Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible220_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost of Sales %"; Rec."Plan Cost of Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible221_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Init. Inv."; Rec."Plan Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible222_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Closing Inv."; Rec."Plan Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible223_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Inv. Change"; Rec."Plan Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible224_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Avg. Inv."; Rec."Plan Cost Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible225_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Am. Purchase"; Rec."Plan Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible226_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Purch. Limit 1"; Rec."Plan Purch. Limit 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Purch. Limit 1.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible242_G;
                }
                field("Plan Purch. Limit 2"; Rec."Plan Purch. Limit 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Purch. Limit 2.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible242_G;
                }
                field("Plan Purch. Limit 3"; Rec."Plan Purch. Limit 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Purch. Limit 3.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible242_G;
                }
                field("Plan Purch. Limit 4"; Rec."Plan Purch. Limit 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Purch. Limit 4.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible242_G;
                }
                field("Plan Purch. Limit 5"; Rec."Plan Purch. Limit 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Purch. Limit 5.';
                    DecimalPlaces = 0 : 0;
                    Visible = Visible242_G;
                }
                field("Plan S.Price Sales"; Rec."Plan S.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Sales.';
                    Visible = Visible227_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price incl. Discount"; Rec."Plan S.Price incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price incl. Discount.';
                    Visible = Visible228_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price Purchase"; Rec."Plan S.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Purchase.';
                    Visible = Visible229_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price Init. Inv."; Rec."Plan S.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Init. Inv.';
                    Visible = Visible230_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price Closing Inv."; Rec."Plan S.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Closing Inv.';
                    Visible = Visible231_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Sales"; Rec."Plan P.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Sales.';
                    Visible = Visible232_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Purchase"; Rec."Plan P.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Purchase.';
                    Visible = Visible233_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Init. Inv."; Rec."Plan P.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Init. Inv.';
                    Visible = Visible234_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Closing Inv."; Rec."Plan P.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Closing Inv.';
                    Visible = Visible235_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Inv. Turnover"; Rec."Plan Inv. Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Inv. Turnover.';
                    Visible = Visible236_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Sales %"; Rec."Plan Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible237_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Sales incl. Disc. %"; Rec."Plan Calc. Sales incl. Disc. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales incl. Disc. %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible238_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Purchase %"; Rec."Plan Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Purchase %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible239_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Init. Inv. %"; Rec."Plan Calc. Init. Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Init. Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible240_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Closing Inv. %"; Rec."Plan Calc. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Visible = Visible241_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("-----------ISTWERTE----------"; '-----------ISTWERTE----------')
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the -----------ISTWERTE----------.';
                    Caption = '-----------ISTWERTE----------';
                    Visible = false;
                }
                field("Purch. Order Outst. Amt."; Rec."Purch. Order Outst. Amt.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Outst. Amt.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible301_G;
                }
                field("Purch. Order Outst. Amt. Net."; Rec."Purch. Order Outst. Amt. Net.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Outst. Amt. Net.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible302_G;
                }
                field("Purch. Order Outst. Qty."; Rec."Purch. Order Outst. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Outst. Qty.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible303_G;
                }
                field("Actual Sales Amount"; Rec."Actual Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Sales Amount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible304_G;
                }
                field("Actual Sal. Am. Discount"; Rec."Actual Sal. Am. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Sal. Am. Discount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible305_G;
                }
                field("Actual Gross Sales Pr. Red."; Rec."Actual Gross Sales Pr. Red.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Gross Sales Pr. Red.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible306_G;
                }
                field("Actual Sales Am. Purchase"; Rec."Actual Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Sales Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible307_G;
                }
                field("Actual Sales Init. Inv."; Rec."Actual Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Sales Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible308_G;
                }
                field("Actual Sales Closing Inv."; Rec."Actual Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible309_G;
                }
                field("Actual Sales Amount Net"; Rec."Actual Sales Amount Net")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Sales Amount Net.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible310_G;
                }
                field("Actual Cost of Sales"; Rec."Actual Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible311_G;
                }
                field("Actual Cost Am. Purchase"; Rec."Actual Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Cost Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible312_G;
                }
                field("Actual Cost Init. Inv."; Rec."Actual Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Cost Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible313_G;
                }
                field("Actual Cost Closing Inv."; Rec."Actual Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible314_G;
                }
                field("Actual Qty. Sale"; Rec."Actual Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Qty. Sale.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible315_G;
                }
                field("Actual Qty. Purchase"; Rec."Actual Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Qty. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible316_G;
                }
                field("Actual Qty. Init. Inv."; Rec."Actual Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Qty. Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible317_G;
                }
                field("Actual Qty. Closing Inv."; Rec."Actual Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Qty. Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible318_G;
                }
                field(LimitEK_Control; Rec."Free Purchase Limit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the LimitEK_Control.';
                    Caption = 'Free Limit (Purch.)';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible319_G;
                }
                field("Proj. Cost Closing Inv."; Rec."Proj. Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Proj. Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Proj. Sales Amount"; Rec."Proj. Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Proj. Sales Amount.';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
            }
            group(Total)
            {
                Caption = 'Total';
                part(TotalSubform; "BET FN Planning View OTB Subp")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
            action(LevelUp)
            {
                ApplicationArea = All;
                Caption = 'Level up';
                Ellipsis = false;
                Enabled = LevelUpEnable_G;
                Image = MoveUp;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Level Up';

                trigger OnAction()
                begin
                    ChangeLevel(1);
                end;
            }
            action(LevelDown)
            {
                ApplicationArea = All;
                Caption = 'Level down';
                Enabled = LevelDownEnable_G;
                Image = MoveDown;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Level Down';

                trigger OnAction()
                begin
                    ChangeLevel(-1);
                end;
            }
            action(ShowDateLevel)
            {
                ApplicationArea = All;
                Caption = 'Show Date Level';
                Tooltip = 'Show Date Level';
                Enabled = DocHasDateLevel_G;
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+D';

                trigger OnAction()
                begin
                    ChangeDateLevel();
                end;
            }
            action(ChangeFilters)
            {
                ApplicationArea = All;
                Caption = 'Edit Filters';
                Tooltip = 'Edit Filters';
                Enabled = PrevNextEnabled_G;
                Image = EditFilter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    EditFilters();
                end;
            }
            action(Previous)
            {
                ApplicationArea = All;
                Caption = '&Previous';
                Tooltip = '&Previous';
                Enabled = PrevNextEnabled_G;
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    QuickAccessFilter(-1);
                end;
            }
            action(Next)
            {
                ApplicationArea = All;
                Caption = '&Next';
                Tooltip = '&Next';
                Enabled = PrevNextEnabled_G;
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    QuickAccessFilter(1);
                end;
            }
            group(FunctionMenu)
            {
                Caption = 'F&unctions';
                action(TopDown)
                {
                    ApplicationArea = All;
                    Caption = 'Top Down';
                    Tooltip = 'Top Down';
                    Image = ExplodeBOM;
                    Promoted = true;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+T';

                    trigger OnAction()
                    begin
                        CalcTopDown();
                    end;
                }
                action("Layout")
                {
                    ApplicationArea = All;
                    Caption = 'Layout';
                    Tooltip = 'Layout';
                    Image = SetupColumns;

                    trigger OnAction()
                    begin
                        ChangeLayout();
                    end;
                }
                // action(Print)
                // {
                //    ApplicationArea = All;
                //     Caption = 'Print Planning Data';
                // Tooltip = 'Print Planning Data';
                //     Enabled = false;
                //     Image = PrintDocument;

                //     trigger OnAction()
                //     begin
                //         //Umsatzplanung_LR.SetDocNo("Planning Document No.");
                //         //Umsatzplanung_LR.RunModal();
                //         //Clear(Umsatzplanung_LR);
                //     end;
                // }
                action(CalcReferenceValues)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Reference Values';
                    Tooltip = 'Calculate Reference Values';
                    Image = Statistics;
                    ShortCutKey = 'Ctrl+G';

                    trigger OnAction()
                    begin
                        GetReferenceValues();
                    end;
                }
                action(CalculatePlanningValues)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Planning Values';
                    Tooltip = 'Calculate Planning Values';
                    Image = Import;
                    ShortCutKey = 'Ctrl+I';

                    trigger OnAction()
                    begin
                        CalcPlanningValues();
                    end;
                }
                action(UpdateDocument)
                {
                    ApplicationArea = All;
                    Caption = 'Update Document';
                    Tooltip = 'Update Document';
                    Image = RefreshLines;
                    ShortCutKey = 'Ctrl+B';

                    trigger OnAction()
                    begin
                        UpdateOTB();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        xRec := Rec;

        SetRefCaptions();   //### Vgl.-Captions anpassen
        ShowDim();
        CalculateSummary(Rec);
        GetFixed();
    end;

    trigger OnAfterGetRecord()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //PlanFunctions_LC.GetDescriptionArray(Rec, DescrArray_G, DescrOptions_G);
        PlanFunctions_LC.GetDescriptionArray(Rec, PlanDoc_GT, DescrArray_G, DescrOptions_G, LineInformation_G);


        //### Datumsbeschreibung:
        if PlanDoc_GT."Show Date Description" then
            if TempDate_GTT.Get(PlanDoc_GT."Date Unit", Rec.Date) then
                DateDescription_G := TempDate_GTT."Period Name"
            else
                DateDescription_G := '';

        UpdateLineColour();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UndoEnable_G := true;
        RedoEnable_G := false;
        Rec.Changed := true;
    end;

    trigger OnOpenPage()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        time1_L: DateTime;
        time2_L: DateTime;
        // msg_L: Text[250];
        UpdateDocumentQst: Label 'Document still not updated.\Update document now?';
    begin

        PlanFunctions_LC.InitPlanningStatistic();
        LockFilters();  // ### die übergebenen Filter auf Filterebene 2 heben


        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);
        PlanDoc_GT := PlanDoc_LT;

        //### temp. Datumstabelle aufbauen mit Datum und Monatsbeschreibungen (für optionale Angabe der Monatsnamen):
        PlanFunctions_LC.CreateDateDescriptions(TempDate_GTT, PlanDoc_LT);

        //### Caption anpassen:
        CurrPage.Caption(PlanDoc_LT."No." + ' - ' + Format(PlanDoc_LT."Document Type"));

        //### Caption des Fensters um Belegbeschreibung erweitern
        if PlanDoc_LT.Description <> '' then
            CurrPage.Caption(CurrPage.Caption() + ' - ' + PlanDoc_LT.Description);

        //### Geschäftsjahr:
        if PlanDoc_LT."Financial Year" <> '' then
            CurrPage.Caption(CurrPage.Caption() + ' - ' + PlanDoc_LT."Financial Year");

        //### Caption des Fensters um Einkäufer erweitern
        if PlanDoc_LT."Purchaser Code" <> '' then begin
            PlanDoc_LT.CalcFields("Purchaser Name");
            CurrPage.Caption(CurrPage.Caption() + ' - ' + PlanDoc_LT."Purchaser Name");
        end;


        time1_L := CurrentDateTime();

        //### beim Öffnen fragen, ob der Beleg komplett aktualisiert werden soll
        //### wenn ja: alles durchlaufen...
        //###   - Vorjahreszahlen holen
        //###   - Markiere vergangene Monate als IST, folgende als Plan
        //###   - Kopiere Plan nach Plan/IST für folgende Monate
        //###   - Kopiere Vgl. nach Plan/IST für vergangene Monate
        //###   - berechne offene Bestellungen
        //###   - aktualisiere freies Limit

        /*
        IF PlanDoc_LT."Last Update Control Doc." = 0DT THEN
          msg_L := Text001_L
        ELSE
          msg_L := StrSubstNo(Text002_L, Format(PlanDoc_LT."Last Update Control Doc."));
        IF Confirm(msg_L, false, PlanDoc_LT."Last Update Control Doc.") then begin
          UpdateOTB();
        end;
        */
        if PlanDoc_LT."Last Update Control Doc." = 0DT then
            if Confirm(UpdateDocumentQst, false, PlanDoc_LT."Last Update Control Doc.") then
                UpdateOTB();

        time2_L := CurrentDateTime();

        //Message('Dauer Aktualisierung Kontrollbeleg: %1', time2_L - time1_L);    // TEST

        ChangeLevel(0);

        //### Einstellungen der Matrix prüfen und entsprechende Spalten fixieren
        GetFixed();

        PlanFunctions_LC.InitDescriptionOptions(PlanDoc_LT, DescrOptions_G);

        //### bei automatischer Filterung die Standardfiterung und Schnellzugriff deaktivieren:
        PrevNextEnabled_G := (not PlanDoc_LT."Auto Filter On Level Changing");

        //### Datumsfunktionen deaktivieren, wenn kein Datum verwendet wird:
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", PlanDoc_LT."No.");
        PlanDocLevel_LT.SetRange("Activate Date Level", true);
        DocHasDateLevel_G := not PlanDocLevel_LT.IsEmpty();

    end;

    var
        PlanDoc_GT: Record "BET FN Planning Document";
        TempDate_GTT: Record Date temporary;
        PlanDocFilterMgmt_GC: Codeunit "BET FN Planning Doc Fltr Mgt";
        IndexCaption_G: array[6] of Text[50];
        CaptionArray_G: array[50] of Text[50];
        IndexLevel_G: Integer;
        FilterText_G: Text;
        LevelText_G: Text;
        IndexTextArray_G: array[10] of Text;
        IndexFilterArray_G: array[10] of Text;
        DateFilterActivated_G: Boolean;
        DateFilter_G: Text;
        QuickAccess_G: Option " ",Date,Index1,Index2,Index3,Index4,Index5,Index6;
        FixedBlock_G: Option "Wertplanung (VK fix)","Wertplanung (EK fix)","Wertplanung (Kalk. fix)","Mengenplanung (Werte fix)","Mengenplanung (Preise fix)";
        DescrArray_G: array[6] of Text;
        DescrOptions_G: array[6] of Option "Code",Description,Both;
        PrevNextEnabled_G: Boolean;
        DocHasDateLevel_G: Boolean;
        ShowDate_G: Boolean;
        ShowDateDescription_G: Boolean;
        DateDescription_G: Text;
        LineChangedStyle_G: Text;
        FixedEditable_G: Boolean;
        [InDataSet]
        UndoEnable_G: Boolean;
        [InDataSet]
        RedoEnable_G: Boolean;
        [InDataSet]
        LevelUpEnable_G: Boolean;
        [InDataSet]
        LevelDownEnable_G: Boolean;
        [InDataSet]
        Visible001_G: Boolean;
        [InDataSet]
        Visible002_G: Boolean;
        [InDataSet]
        Visible003_G: Boolean;
        [InDataSet]
        Visible004_G: Boolean;
        [InDataSet]
        Visible005_G: Boolean;
        [InDataSet]
        Visible006_G: Boolean;
        [InDataSet]
        Visible007_G: Boolean;
        [InDataSet]
        Visible008_G: Boolean;
        [InDataSet]
        Visible009_G: Boolean;
        [InDataSet]
        Visible010_G: Boolean;
        [InDataSet]
        Visible011_G: Boolean;
        [InDataSet]
        Visible012_G: Boolean;
        [InDataSet]
        Visible013_G: Boolean;
        [InDataSet]
        Visible014_G: Boolean;
        [InDataSet]
        Visible015_G: Boolean;
        [InDataSet]
        Visible016_G: Boolean;
        [InDataSet]
        Visible017_G: Boolean;
        [InDataSet]
        Visible018_G: Boolean;
        [InDataSet]
        Visible019_G: Boolean;
        [InDataSet]
        Visible020_G: Boolean;
        [InDataSet]
        Visible021_G: Boolean;
        [InDataSet]
        Visible022_G: Boolean;
        [InDataSet]
        Visible023_G: Boolean;
        [InDataSet]
        Visible024_G: Boolean;
        [InDataSet]
        Visible025_G: Boolean;
        [InDataSet]
        Visible026_G: Boolean;
        [InDataSet]
        Visible027_G: Boolean;
        [InDataSet]
        Visible028_G: Boolean;
        [InDataSet]
        Visible029_G: Boolean;
        [InDataSet]
        Visible030_G: Boolean;
        [InDataSet]
        Visible031_G: Boolean;
        [InDataSet]
        Visible032_G: Boolean;
        [InDataSet]
        Visible033_G: Boolean;
        [InDataSet]
        Visible034_G: Boolean;
        [InDataSet]
        Visible035_G: Boolean;
        [InDataSet]
        Visible036_G: Boolean;
        [InDataSet]
        Visible037_G: Boolean;
        [InDataSet]
        Visible038_G: Boolean;
        // [InDataSet]
        // Visible039_G: Boolean;
        // [InDataSet]
        // Visible040_G: Boolean;
        Visible101_G: Boolean;
        Visible102_G: Boolean;
        Visible103_G: Boolean;
        Visible104_G: Boolean;
        Visible105_G: Boolean;
        Visible106_G: Boolean;
        Visible107_G: Boolean;
        Visible108_G: Boolean;
        Visible109_G: Boolean;
        Visible110_G: Boolean;
        Visible111_G: Boolean;
        Visible112_G: Boolean;
        Visible113_G: Boolean;
        Visible114_G: Boolean;
        // Visible115_G: Boolean;
        Visible201_G: Boolean;
        Visible202_G: Boolean;
        Visible203_G: Boolean;
        Visible204_G: Boolean;
        Visible205_G: Boolean;
        Visible206_G: Boolean;
        Visible207_G: Boolean;
        Visible208_G: Boolean;
        Visible209_G: Boolean;
        Visible210_G: Boolean;
        Visible211_G: Boolean;
        Visible212_G: Boolean;
        Visible213_G: Boolean;
        Visible214_G: Boolean;
        Visible215_G: Boolean;
        Visible216_G: Boolean;
        Visible217_G: Boolean;
        Visible218_G: Boolean;
        Visible219_G: Boolean;
        Visible220_G: Boolean;
        Visible221_G: Boolean;
        Visible222_G: Boolean;
        Visible223_G: Boolean;
        Visible224_G: Boolean;
        Visible225_G: Boolean;
        Visible226_G: Boolean;
        Visible227_G: Boolean;
        Visible228_G: Boolean;
        Visible229_G: Boolean;
        Visible230_G: Boolean;
        Visible231_G: Boolean;
        Visible232_G: Boolean;
        Visible233_G: Boolean;
        Visible234_G: Boolean;
        Visible235_G: Boolean;
        Visible236_G: Boolean;
        Visible237_G: Boolean;
        Visible238_G: Boolean;
        Visible239_G: Boolean;
        Visible240_G: Boolean;
        Visible241_G: Boolean;
        Visible242_G: Boolean;
        Visible301_G: Boolean;
        Visible302_G: Boolean;
        Visible303_G: Boolean;
        Visible304_G: Boolean;
        Visible305_G: Boolean;
        Visible306_G: Boolean;
        Visible307_G: Boolean;
        Visible308_G: Boolean;
        Visible309_G: Boolean;
        Visible310_G: Boolean;
        Visible311_G: Boolean;
        Visible312_G: Boolean;
        Visible313_G: Boolean;
        Visible314_G: Boolean;
        Visible315_G: Boolean;
        Visible316_G: Boolean;
        Visible317_G: Boolean;
        Visible318_G: Boolean;
        Visible319_G: Boolean;
        // Visible320_G: Boolean;
        [InDataSet]
        I1Visible_G: Boolean;
        [InDataSet]
        I2Visible_G: Boolean;
        [InDataSet]
        I3Visible_G: Boolean;
        [InDataSet]
        I4Visible_G: Boolean;
        [InDataSet]
        I5Visible_G: Boolean;
        [InDataSet]
        I6Visible_G: Boolean;
        [InDataSet]
        Editable001_G: Boolean;
        [InDataSet]
        Editable002_G: Boolean;
        [InDataSet]
        Editable003_G: Boolean;
        [InDataSet]
        Editable004_G: Boolean;
        [InDataSet]
        Editable005_G: Boolean;
        [InDataSet]
        Editable006_G: Boolean;
        [InDataSet]
        Editable007_G: Boolean;
        [InDataSet]
        Editable008_G: Boolean;
        [InDataSet]
        Editable009_G: Boolean;
        [InDataSet]
        Editable010_G: Boolean;
        [InDataSet]
        Editable011_G: Boolean;
        [InDataSet]
        Editable012_G: Boolean;
        [InDataSet]
        Editable013_G: Boolean;
        [InDataSet]
        Editable014_G: Boolean;
        [InDataSet]
        Editable015_G: Boolean;
        [InDataSet]
        Editable016_G: Boolean;
        [InDataSet]
        Editable017_G: Boolean;
        [InDataSet]
        Editable018_G: Boolean;
        [InDataSet]
        Editable019_G: Boolean;
        [InDataSet]
        Editable020_G: Boolean;
        [InDataSet]
        Editable021_G: Boolean;
        [InDataSet]
        Editable022_G: Boolean;
        [InDataSet]
        Editable023_G: Boolean;
        [InDataSet]
        Editable024_G: Boolean;
        [InDataSet]
        Editable025_G: Boolean;
        [InDataSet]
        Editable026_G: Boolean;
        [InDataSet]
        Editable027_G: Boolean;
        [InDataSet]
        Editable028_G: Boolean;
        [InDataSet]
        Editable029_G: Boolean;
        [InDataSet]
        Editable030_G: Boolean;
        [InDataSet]
        Editable031_G: Boolean;
        [InDataSet]
        Editable032_G: Boolean;
        [InDataSet]
        Editable033_G: Boolean;
        [InDataSet]
        Editable034_G: Boolean;
        [InDataSet]
        Editable035_G: Boolean;
        [InDataSet]
        Editable036_G: Boolean;
        [InDataSet]
        Editable037_G: Boolean;
        [InDataSet]
        Editable038_G: Boolean;
        [InDataSet]
        Editable039_G: Boolean;
        [InDataSet]
        Editable040_G: Boolean;
        [InDataSet]
        Editable041_G: Boolean;
        [InDataSet]
        Editable042_G: Boolean;
        LineInformation_G: Text;

    [Scope('OnPrem')]
    procedure UpdateLayout(PlanDocLevel_PT: Record "BET FN Planning Document Level")
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);

        I1Visible_G := PlanDocLevel_PT."Index Code 1" <> '';
        I2Visible_G := PlanDocLevel_PT."Index Code 2" <> '';
        I3Visible_G := PlanDocLevel_PT."Index Code 3" <> '';
        I4Visible_G := PlanDocLevel_PT."Index Code 4" <> '';
        I5Visible_G := PlanDocLevel_PT."Index Code 5" <> '';
        I6Visible_G := PlanDocLevel_PT."Index Code 6" <> '';

        if not PlanDoc_LT."Use Global Layout" then begin
            //### VORJAHR:
            Visible001_G := PlanDocLevel_PT."Ref. Sales Amount";
            Visible002_G := PlanDocLevel_PT."Ref. Sal. Am. incl. Discount";
            Visible003_G := PlanDocLevel_PT."Ref. Cost of Sales";
            Visible004_G := PlanDocLevel_PT."Ref. Sales Discount";
            Visible005_G := PlanDocLevel_PT."Ref. Sales Discount %";

            Visible006_G := PlanDocLevel_PT."Ref. Sales Init. Inv.";
            Visible007_G := PlanDocLevel_PT."Ref. Sales Closing Inv.";
            Visible008_G := PlanDocLevel_PT."Ref. Sales Inv. Change";
            Visible009_G := PlanDocLevel_PT."Ref. Gross Sales Pr. Reduction";
            Visible010_G := PlanDocLevel_PT."Ref. Sales Am. Purchase";

            Visible011_G := PlanDocLevel_PT."Ref. Sales Avg. Inv.";
            Visible012_G := PlanDocLevel_PT."Ref. Qty. Sale";
            Visible013_G := PlanDocLevel_PT."Ref. Qty. Init. Inv.";
            Visible014_G := PlanDocLevel_PT."Ref. Qty. Closing Inv.";
            Visible015_G := PlanDocLevel_PT."Ref. Qty. Inv. Change";

            Visible016_G := PlanDocLevel_PT."Ref. Qty. Closing Inv. %";
            Visible017_G := PlanDocLevel_PT."Ref. Qty. Purchase";
            Visible018_G := PlanDocLevel_PT."Ref. Qty. Avg. Inv.";
            Visible019_G := PlanDocLevel_PT."Ref. Cost Init. Inv.";
            Visible020_G := PlanDocLevel_PT."Ref. Cost Closing Inv.";

            Visible021_G := PlanDocLevel_PT."Ref. Cost Inv. Change";
            Visible022_G := PlanDocLevel_PT."Ref. Cost Avg. Inv.";
            Visible023_G := PlanDocLevel_PT."Ref. Cost Val. Purchase";
            Visible024_G := PlanDocLevel_PT."Ref. S.Price Sales";
            Visible025_G := PlanDocLevel_PT."Ref. S.Price incl. Discount";

            Visible026_G := PlanDocLevel_PT."Ref. S.Price Purchase";
            Visible027_G := PlanDocLevel_PT."Ref. S.Price Init. Inv.";
            Visible028_G := PlanDocLevel_PT."Ref. S.Price Closing Inv.";
            Visible029_G := PlanDocLevel_PT."Ref. P.Price Sales";
            Visible030_G := PlanDocLevel_PT."Ref. P.Price Purchase";

            Visible031_G := PlanDocLevel_PT."Ref. P.Price Init. Inv.";
            Visible032_G := PlanDocLevel_PT."Ref. P.Price Closing Inv.";
            Visible033_G := PlanDocLevel_PT."Ref. Inv. Turnover";
            Visible034_G := PlanDocLevel_PT."Ref. Calc. Sales %";
            Visible035_G := PlanDocLevel_PT."Ref. Calc. Sales incl. Disc. %";

            Visible036_G := PlanDocLevel_PT."Ref. Calc. Purchase %";
            Visible037_G := PlanDocLevel_PT."Ref. Calc. Init. Inv. %";
            Visible038_G := PlanDocLevel_PT."Ref. Calc. Closing Inv. %";
            //Visible039_G := PlanDocLevel_PT."";
            //Visible040_G := PlanDocLevel_PT."";


            //### PLANVORGABEN:
            Visible101_G := PlanDocLevel_PT."Plan Target Sales Amount";
            Visible102_G := PlanDocLevel_PT."Plan Target Sales Discount";
            Visible103_G := PlanDocLevel_PT."Plan Target G.S.P. Reduction";
            Visible104_G := PlanDocLevel_PT."Plan Target Sal. Am. Purch.";
            Visible105_G := PlanDocLevel_PT."Plan Target Sales Init. Inv.";

            Visible106_G := PlanDocLevel_PT."Plan Target Sales Closing Inv.";
            Visible107_G := PlanDocLevel_PT."Plan Target Qty. Sale";
            Visible108_G := PlanDocLevel_PT."Plan Target Qty. Purchase";
            Visible109_G := PlanDocLevel_PT."Plan Target Qty. Init. Inv.";
            Visible110_G := PlanDocLevel_PT."Plan Target Qty. Closing Inv.";

            Visible111_G := PlanDocLevel_PT."Plan Target Cost of Sales";
            Visible112_G := PlanDocLevel_PT."Plan Target Cost Am. Purch.";
            Visible113_G := PlanDocLevel_PT."Plan Target Cost Init. Inv.";
            Visible114_G := PlanDocLevel_PT."Plan Target Cost Closing Inv.";
            //Visible115_G := PlanDocLevel_PT."";


            //### PLANWERTE:
            Visible201_G := PlanDocLevel_PT."Plan Sales Amount";
            Visible202_G := PlanDocLevel_PT."Plan Sal. Am. Difference %";
            Visible203_G := PlanDocLevel_PT."Plan Sales Discount";
            Visible204_G := PlanDocLevel_PT."Plan Sales Discount %";
            Visible205_G := PlanDocLevel_PT."Plan Sales Init. Inv.";

            Visible206_G := PlanDocLevel_PT."Plan Sal. Am. incl. Discount";
            Visible207_G := PlanDocLevel_PT."Plan Sales Closing Inv.";
            Visible208_G := PlanDocLevel_PT."Plan Sales Inv. Change";
            Visible209_G := PlanDocLevel_PT."Plan Gross Sales Pr. Reduction";
            Visible210_G := PlanDocLevel_PT."Plan Sales Am. Purchase";

            Visible211_G := PlanDocLevel_PT."Plan Sales Avg. Inv.";
            Visible212_G := PlanDocLevel_PT."Plan Qty. Sale";
            Visible213_G := PlanDocLevel_PT."Plan Qty. Sale Diff. %";
            Visible214_G := PlanDocLevel_PT."Plan Qty. Init. Inv.";
            Visible215_G := PlanDocLevel_PT."Plan Qty. Closing Inv.";

            Visible216_G := PlanDocLevel_PT."Plan Qty. Inv. Change";
            Visible217_G := PlanDocLevel_PT."Plan Qty. Closing Inv. %";
            Visible218_G := PlanDocLevel_PT."Plan Qty. Purchase";
            Visible219_G := PlanDocLevel_PT."Plan Qty. Avg. Inv.";
            Visible220_G := PlanDocLevel_PT."Plan Cost of Sales";

            Visible221_G := PlanDocLevel_PT."Plan Cost of Sales %";
            Visible222_G := PlanDocLevel_PT."Plan Cost Init. Inv.";
            Visible223_G := PlanDocLevel_PT."Plan Cost Closing Inv.";
            Visible224_G := PlanDocLevel_PT."Plan Cost Inv. Change";
            Visible225_G := PlanDocLevel_PT."Plan Cost Avg. Inv.";

            Visible226_G := PlanDocLevel_PT."Plan Cost Am. Purchase";
            Visible227_G := PlanDocLevel_PT."Plan S.Price Sales";
            Visible228_G := PlanDocLevel_PT."Plan S.Price incl. Discount";
            Visible229_G := PlanDocLevel_PT."Plan S.Price Purchase";
            Visible230_G := PlanDocLevel_PT."Plan S.Price Init. Inv.";

            Visible231_G := PlanDocLevel_PT."Plan S.Price Closing Inv.";
            Visible232_G := PlanDocLevel_PT."Plan P.Price Sales";
            Visible233_G := PlanDocLevel_PT."Plan P.Price Purchase";
            Visible234_G := PlanDocLevel_PT."Plan P.Price Init. Inv.";
            Visible235_G := PlanDocLevel_PT."Plan P.Price Closing Inv.";

            Visible236_G := PlanDocLevel_PT."Plan Inv. Turnover";
            Visible237_G := PlanDocLevel_PT."Plan Calc. Sales %";
            Visible238_G := PlanDocLevel_PT."Plan Calc. Sales incl. Disc. %";
            Visible239_G := PlanDocLevel_PT."Plan Calc. Purchase %";
            Visible240_G := PlanDocLevel_PT."Plan Calc. Init. Inv. %";

            Visible241_G := PlanDocLevel_PT."Plan Calc. Closing Inv. %";
            Visible242_G := PlanDocLevel_PT."Plan Cost Am. Purch. 1-5";
            //Visible243_G := PlanDocLevel_PT."";
            //Visible244_G := PlanDocLevel_PT."";
            //Visible245_G := PlanDocLevel_PT."";


            //### ISTWERTE:
            Visible301_G := PlanDocLevel_PT."Purch. Order Outst. Amt.";
            Visible302_G := PlanDocLevel_PT."Purch. Order Outst. Amt. Net.";
            Visible303_G := PlanDocLevel_PT."Purch. Order Outst. Qty.";
            Visible304_G := PlanDocLevel_PT."Actual Sales Amount";
            Visible305_G := PlanDocLevel_PT."Actual Sales Discount";

            Visible306_G := PlanDocLevel_PT."Actual Gross Sales Pr. Red.";
            Visible307_G := PlanDocLevel_PT."Actual Sales Am. Purchase";
            Visible308_G := PlanDocLevel_PT."Actual Sales Init. Inv.";
            Visible309_G := PlanDocLevel_PT."Actual Sales Closing Inv.";
            Visible310_G := PlanDocLevel_PT."Actual Sales Amount Net.";

            Visible311_G := PlanDocLevel_PT."Actual Cost of Sales";
            Visible312_G := PlanDocLevel_PT."Actual Cost Am. Purchase";
            Visible313_G := PlanDocLevel_PT."Actual Cost Init. Inv.";
            Visible314_G := PlanDocLevel_PT."Actual Cost Closing Inv.";
            Visible315_G := PlanDocLevel_PT."Actual Qty. Sale";

            Visible316_G := PlanDocLevel_PT."Actual Qty. Purchase";
            Visible317_G := PlanDocLevel_PT."Actual Qty. Init. Inv.";
            Visible318_G := PlanDocLevel_PT."Actual Qty. Closing Inv.";
            Visible319_G := PlanDocLevel_PT."Free Purchase Limit";
            //Visible320_G := PlanDocLevel_PT."";
        end else begin
            //### Layout für kompletten Beleg auf jeder Ebene gleich:

            //### VORJAHR:
            Visible001_G := PlanDoc_LT."Ref. Sales Amount";
            Visible002_G := PlanDoc_LT."Ref. Sal. Am. incl. Discount";
            Visible003_G := PlanDoc_LT."Ref. Cost of Sales";
            Visible004_G := PlanDoc_LT."Ref. Sal. Am. Discount";
            Visible005_G := PlanDoc_LT."Ref. Sal. Am. Discount %";

            Visible006_G := PlanDoc_LT."Ref. Sales Init. Inv.";
            Visible007_G := PlanDoc_LT."Ref. Sales Closing Inv.";
            Visible008_G := PlanDoc_LT."Ref. Sales Inv. Change";
            Visible009_G := PlanDoc_LT."Ref. Gross Sales Pr. Reduction";
            Visible010_G := PlanDoc_LT."Ref. Sales Am. Purchase";

            Visible011_G := PlanDoc_LT."Ref. Sales Avg. Inv.";
            Visible012_G := PlanDoc_LT."Ref. Qty. Sale";
            Visible013_G := PlanDoc_LT."Ref. Qty. Init. Inv.";
            Visible014_G := PlanDoc_LT."Ref. Qty. Closing Inv.";
            Visible015_G := PlanDoc_LT."Ref. Qty. Inv. Change";

            Visible016_G := PlanDoc_LT."Ref. Qty. Closing Inv. %";
            Visible017_G := PlanDoc_LT."Ref. Qty. Purchase";
            Visible018_G := PlanDoc_LT."Ref. Qty. Avg. Inv.";
            Visible019_G := PlanDoc_LT."Ref. Cost Init. Inv.";
            Visible020_G := PlanDoc_LT."Ref. Cost Closing Inv.";

            Visible021_G := PlanDoc_LT."Ref. Cost Inv. Change";
            Visible022_G := PlanDoc_LT."Ref. Cost Avg. Inv.";
            Visible023_G := PlanDoc_LT."Ref. Cost Am. Purchase";
            Visible024_G := PlanDoc_LT."Ref. S.Price Sales";
            Visible025_G := PlanDoc_LT."Ref. S.Price incl. Discount";

            Visible026_G := PlanDoc_LT."Ref. S.Price Purchase";
            Visible027_G := PlanDoc_LT."Ref. S.Price Init. Inv.";
            Visible028_G := PlanDoc_LT."Ref. S.Price Closing Inv.";
            Visible029_G := PlanDoc_LT."Ref. P.Price Sales";
            Visible030_G := PlanDoc_LT."Ref. P.Price Purchase";

            Visible031_G := PlanDoc_LT."Ref. P.Price Init. Inv.";
            Visible032_G := PlanDoc_LT."Ref. P.Price Closing Inv.";
            Visible033_G := PlanDoc_LT."Ref. Inv. Turnover";
            Visible034_G := PlanDoc_LT."Ref. Calc. Sales %";
            Visible035_G := PlanDoc_LT."Ref. Calc. Sales incl. Disc. %";

            Visible031_G := PlanDoc_LT."Ref. Calc. Purchase %";
            Visible032_G := PlanDoc_LT."Ref. Calc. Init. Inv. %";
            Visible033_G := PlanDoc_LT."Ref. Calc. Init. Inv. %";
            Visible034_G := PlanDoc_LT."Ref. Calc. Closing Inv. %";


            //### PLANVORGABEN:
            Visible101_G := PlanDoc_LT."Plan Target Sales Amount";
            Visible102_G := PlanDoc_LT."Plan Target Discount";
            Visible103_G := PlanDoc_LT."Plan Target G.S.P. Reduction";
            Visible104_G := PlanDoc_LT."Plan Target Sal. Am. Purch.";
            Visible105_G := PlanDoc_LT."Plan Target Sales Init. Inv.";

            Visible106_G := PlanDoc_LT."Plan Target Sales Inv.";
            Visible107_G := PlanDoc_LT."Plan Target Qty. Sale";
            Visible108_G := PlanDoc_LT."Plan Target Qty. Purchase";
            Visible109_G := PlanDoc_LT."Plan Target Qty. Init. Inv.";
            Visible110_G := PlanDoc_LT."Plan Target Qty. Closing Inv.";

            Visible111_G := PlanDoc_LT."Plan Target Cost of Sales";
            Visible112_G := PlanDoc_LT."Plan Target Cost Am. Purch.";
            Visible113_G := PlanDoc_LT."Plan Target Cost Init. Inv.";
            Visible114_G := PlanDoc_LT."Plan Target Cost Inv.";
            //Visible115_G := PlanDoc_LT."";


            //### PLANWERTE:
            Visible201_G := PlanDoc_LT."Plan Sales Amount";
            Visible202_G := PlanDoc_LT."Plan Sal. Am. Difference %";
            Visible203_G := PlanDoc_LT."Plan Sales Discount";
            Visible204_G := PlanDoc_LT."Plan Sales Discount %";
            Visible205_G := PlanDoc_LT."Plan Sales Init. Inv.";

            Visible206_G := PlanDoc_LT."Plan Sal. Am. incl. Discount";
            Visible207_G := PlanDoc_LT."Plan Sales Closing Inv.";
            Visible208_G := PlanDoc_LT."Plan Sales Inv. Change";
            Visible209_G := PlanDoc_LT."Plan Gross Sales Pr. Reduction";
            Visible210_G := PlanDoc_LT."Plan Sales Am. Purchase";

            Visible211_G := PlanDoc_LT."Plan Sales Avg. Inv.";
            Visible212_G := PlanDoc_LT."Plan Qty. Sale";
            Visible213_G := PlanDoc_LT."Plan Qty. Sale Diff. %";
            Visible214_G := PlanDoc_LT."Plan Qty. Init. Inv.";
            Visible215_G := PlanDoc_LT."Plan Qty. Closing Inv.";

            Visible216_G := PlanDoc_LT."Plan Qty. Inv. Change";
            Visible217_G := PlanDoc_LT."Plan Qty. Closing Inv. %";
            Visible218_G := PlanDoc_LT."Plan Qty. Purchase";
            Visible219_G := PlanDoc_LT."Plan Qty. Avg. Inv.";
            Visible220_G := PlanDoc_LT."Plan Cost of Sales";

            Visible221_G := PlanDoc_LT."Plan Cost of Sales %";
            Visible222_G := PlanDoc_LT."Plan Cost Init. Inv.";
            Visible223_G := PlanDoc_LT."Plan Cost Closing Inv.";
            Visible224_G := PlanDoc_LT."Plan Cost Inv. Change";
            Visible225_G := PlanDoc_LT."Plan Cost Avg. Inv.";

            Visible226_G := PlanDoc_LT."Plan Cost Am. Purchase";
            Visible227_G := PlanDoc_LT."Plan S.Price Sales";
            Visible228_G := PlanDoc_LT."Plan S.Price incl. Discount";
            Visible229_G := PlanDoc_LT."Plan S.Price Purchase";
            Visible230_G := PlanDoc_LT."Plan S.Price Init. Inv.";

            Visible231_G := PlanDoc_LT."Plan S.Price Closing Inv.";
            Visible232_G := PlanDoc_LT."Plan P.Price Sales";
            Visible233_G := PlanDoc_LT."Plan P.Price Purchase";
            Visible234_G := PlanDoc_LT."Plan P.Price Init. Inv.";
            Visible235_G := PlanDoc_LT."Plan P.Price Closing Inv.";

            Visible236_G := PlanDoc_LT."Plan Inv. Turnover";
            Visible237_G := PlanDoc_LT."Plan Calc. Sales %";
            Visible238_G := PlanDoc_LT."Plan Calc. Sales incl. Disc. %";
            Visible239_G := PlanDoc_LT."Plan Calc. Purchase %";
            Visible240_G := PlanDoc_LT."Plan Calc. Init. Inv. %";

            Visible241_G := PlanDoc_LT."Plan Calc. Closing Inv. %";
            Visible242_G := PlanDoc_LT."Plan Cost Am. Purch. 1-5";
            //Visible243_G := PlanDoc_LT."";
            //Visible244_G := PlanDoc_LT."";
            //Visible245_G := PlanDoc_LT."";


            //### ISTWERTE:
            Visible301_G := PlanDoc_LT."Purch. Order Outst. Amt.";
            Visible302_G := PlanDoc_LT."Purch. Order Outst. Amt. Net.";
            Visible303_G := PlanDoc_LT."Purch. Order Outst. Qty.";
            Visible304_G := PlanDoc_LT."Actual Sales Amount";
            Visible305_G := PlanDoc_LT."Actual Sal. Am. Discount";

            Visible306_G := PlanDoc_LT."Actual Gross Sales Pr. Red.";
            Visible307_G := PlanDoc_LT."Actual Sales Am. Purchase";
            Visible308_G := PlanDoc_LT."Actual Sales Init. Inv.";
            Visible309_G := PlanDoc_LT."Actual Sales Closing Inv.";
            Visible310_G := PlanDoc_LT."Actual Sales Amount Net.";

            Visible311_G := PlanDoc_LT."Actual Cost of Sales";
            Visible312_G := PlanDoc_LT."Actual Cost Am. Purchase";
            Visible313_G := PlanDoc_LT."Actual Cost Init. Inv.";
            Visible314_G := PlanDoc_LT."Actual Cost Closing Inv.";
            Visible315_G := PlanDoc_LT."Actual Qty. Sale";

            Visible316_G := PlanDoc_LT."Actual Qty. Purchase";
            Visible317_G := PlanDoc_LT."Actual Qty. Init. Inv.";
            Visible318_G := PlanDoc_LT."Actual Qty. Closing Inv.";
            Visible319_G := PlanDoc_LT."Free Purchase Limit";
            //Visible320_G := PlanDoc_LT."";
        end;

        //### Layout auf Summen-Subpage übertragen:
        CurrPage.TotalSubform.Page.SetLayout(PlanDocLevel_PT, PlanDoc_LT);
    end;

    [Scope('OnPrem')]
    procedure ShowDim()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.ShowDim(Rec."Planning Document No.", Rec."Planning Document Level", IndexCaption_G);
    end;

    [Scope('OnPrem')]
    procedure UpdateFiltertext()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.UpdateFilterText(FilterText_G, IndexTextArray_G, IndexFilterArray_G, Rec.FieldCaption(Date), DateFilter_G, DateFilterActivated_G);
    end;

    [Scope('OnPrem')]
    procedure UpdateLeveltext()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.UpdateLevelText(LevelText_G, IndexTextArray_G, DateFilterActivated_G, QuickAccess_G, Rec.FieldCaption(Date));
    end;

    [Scope('OnPrem')]
    procedure GetIndexText()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        Level_L: Integer;
    begin
        Rec.FilterGroup(2);
        Evaluate(Level_L, Rec.GetFilter("Planning Document Level"));
        PlanDocLevel_LT.Get(Rec.GetFilter("Planning Document No."), Level_L);
        Rec.FilterGroup(0);

        IndexTextArray_G[1] := PlanDocLevel_LT."Index Code 1";
        IndexTextArray_G[2] := PlanDocLevel_LT."Index Code 2";
        IndexTextArray_G[3] := PlanDocLevel_LT."Index Code 3";
        IndexTextArray_G[4] := PlanDocLevel_LT."Index Code 4";
        IndexTextArray_G[5] := PlanDocLevel_LT."Index Code 5";
        IndexTextArray_G[6] := PlanDocLevel_LT."Index Code 6";
        IndexLevel_G := PlanDocLevel_LT."Planning Document Level Index";
    end;

    [Scope('OnPrem')]
    procedure ChangeLevel(Direction_P: Integer)
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanView_LT: Record "BET FN Planning View";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### Wechseln der Ebene
        if PlanFunctions_LC.ChangeLevel(Direction_P, Rec, PlanView_LT, PlanDoc_GT,
                                        IndexFilterArray_G[1], IndexFilterArray_G[2], IndexFilterArray_G[3],
                                        IndexFilterArray_G[4], IndexFilterArray_G[5], IndexFilterArray_G[6],
                                        DateFilterActivated_G, DateFilter_G, QuickAccess_G) then begin
            PlanDocLevel_LT.Get(PlanView_LT."Planning Document No.", PlanView_LT."Planning Document Level");
            UpdateLayout(PlanDocLevel_LT);
            GetIndexText();
            SetfilterValues();
            UpdateFiltertext();
            UpdateLeveltext();
            ShowDateColumns();
            SetLevelButtons();

            //### autom. Aktualisieren der veralteten Datensätze
            UpdateLines();
        end;
    end;

    [Scope('OnPrem')]
    procedure LockFilters()
    var
        Text_L: Text[30];
        Int_L: Integer;
    begin
        Evaluate(Text_L, Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(2);
        Rec.SetRange("Planning Document No.", Text_L);
        Rec.FilterGroup(0);
        Rec.SetRange("Planning Document No.");

        Evaluate(Int_L, Rec.GetFilter("Planning Document Level"));
        Rec.FilterGroup(2);
        Rec.SetRange("Planning Document Level", Int_L);
        Rec.FilterGroup(0);
        Rec.SetRange("Planning Document Level");
    end;

    [Scope('OnPrem')]
    procedure CheckLevelExist(Direction_P: Integer): Boolean
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        exit(PlanDocMgt_LC.CheckLevelExist(Rec, Direction_P));
    end;

    [Scope('OnPrem')]
    procedure SetfilterValues()
    begin
        PlanDocFilterMgmt_GC.SetFilterValues(IndexFilterArray_G,
                                             DateFilterActivated_G,
                                             DateFilter_G,
                                             QuickAccess_G);
    end;

    [Scope('OnPrem')]
    procedure GetfilterValues()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### globale Filter ermitteln und anwenden:
        PlanDocFilterMgmt_GC.GetFilterValues(IndexFilterArray_G,
                                             DateFilterActivated_G,
                                             DateFilter_G,
                                             QuickAccess_G);

        PlanFunctions_LC.SetCurrentFiltersToRec(Rec, IndexFilterArray_G, DateFilterActivated_G, DateFilter_G);
    end;

    [Scope('OnPrem')]
    procedure EditFilters()
    begin
        Rec.FilterGroup(2);
        SetfilterValues();
        if Page.RunModal(Page::"BET FN Planning View Filters", Rec) = Action::LookupOK then begin
            GetfilterValues();
            GetIndexText();
            UpdateFiltertext();
            UpdateLeveltext();
            UpdateLines();
            CurrPage.Update(false);
        end;
        Rec.FilterGroup(0);

        // ### noch Buttons aktualisieren, wenn Datumsebene aktiviert ist: auch auf Datum prüfen!!
        SetLevelButtons();
    end;

    [Scope('OnPrem')]
    procedure QuickAccessFilter(Direction_P: Integer)
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        if PlanFunctions_LC.SetQuickAccessFilter(Rec, QuickAccess_G, Direction_P, IndexFilterArray_G, DateFilter_G) then begin
            Rec.FilterGroup(2);
            SetfilterValues();
            GetfilterValues();
            GetIndexText();
            UpdateFiltertext();
            UpdateLeveltext();
            UpdateLines();
            Rec.FindFirst();
            CurrPage.Update(false);
            Rec.FilterGroup(0);
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcTopDown()
    var
        PlanView_LT: Record "BET FN Planning View";
        CalcTopDown_LC: Codeunit "BET FN Calculate Top Down";
        CalcTopDownQst: Label 'Calculate top-down?';
    begin
        if Confirm(CalcTopDownQst, true) then begin
            PlanView_LT.Reset();
            PlanView_LT.SetRange("Planning Document No.", Rec."Planning Document No.");
            PlanView_LT.SetRange("Planning Document Level", Rec."Planning Document Level");
            PlanView_LT.SetFilter("Index 1", IndexFilterArray_G[1]);
            PlanView_LT.SetFilter("Index 2", IndexFilterArray_G[2]);
            PlanView_LT.SetFilter("Index 3", IndexFilterArray_G[3]);
            PlanView_LT.SetFilter("Index 4", IndexFilterArray_G[4]);
            PlanView_LT.SetFilter("Index 5", IndexFilterArray_G[5]);
            PlanView_LT.SetFilter("Index 6", IndexFilterArray_G[6]);
            if DateFilterActivated_G then
                PlanView_LT.SetFilter(Date, '<>%1', 0D)
            else
                PlanView_LT.SetRange(Date, 0D);
            CalcTopDown_LC.CalcTopDown(PlanView_LT);
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateSummary(PlanView_PT: Record "BET FN Planning View")
    var
        TempPlanView_LTT: Record "BET FN Planning View" temporary;
        RefValueMgt_LC: Codeunit "BET FN Reference Value Mgt";
    begin
        //### Summenzeilen berechnen und in temp. Tabelle speichern:
        RefValueMgt_LC.CalculateTotalView(PlanDoc_GT, TempPlanView_LTT, PlanView_PT, IndexFilterArray_G[1], IndexFilterArray_G[2], IndexFilterArray_G[3],
                                          IndexFilterArray_G[4], IndexFilterArray_G[5], IndexFilterArray_G[6], DateFilter_G, DateFilterActivated_G);

        //### temp. Tab. an Subform übertragen:
        CurrPage.TotalSubform.Page.SetTempTable(TempPlanView_LTT);
    end;

    [Scope('OnPrem')]
    procedure UpdateLines()
    var
        PlanView_LT: Record "BET FN Planning View";
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanView_LT.Reset();
        Rec.FilterGroup(2);
        PlanView_LT.CopyFilters(Rec);
        Rec.FilterGroup(0);
        PlanDocMgmt_LC.CheckViewDataValidity(PlanView_LT);
        PlanDocMgmt_LC.UpdateViewData(PlanView_LT);
    end;

    [Scope('OnPrem')]
    procedure SetLevelButtons()
    begin
        //### Ebenen-Buttons aktualisieren
        if not CheckLevelExist(-1) then     //### gibt es eine Ebene weiter unten
            LevelDownEnable_G := false
        else
            LevelDownEnable_G := true;

        if not CheckLevelExist(1) then      //### gibt es eine Ebene weiter oben
            LevelUpEnable_G := false
        else
            LevelUpEnable_G := true;
    end;

    [Scope('OnPrem')]
    procedure GetReferenceValues()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        CalcRefValue_LC: Codeunit "BET FN Reference Value Mgt";
        CalcRefValueQst: Label 'Calculate reference values?';
        DocumentReleasedErr: Label 'Document is already released';
    begin
        if PlanDoc_LT.Get(Rec."Planning Document No.") then
            if PlanDoc_LT.Status <> PlanDoc_LT.Status::Open then
                Error(DocumentReleasedErr)
            else
                if Confirm(CalcRefValueQst, false) then
                    CalcRefValue_LC.CalcReferenceValueCube(PlanDoc_LT);
    end;

    [Scope('OnPrem')]
    procedure SetFixed()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### Controls:
        SetQuantityEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetUnitPriceEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetSalesPriceEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetSalesValueEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetCostValueEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetMarginEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));

        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);

        case FixedBlock_G of
            0: //FixedBlock::"Menge und VK" :
                begin
                    SetQuantityEditable(false);
                    SetSalesValueEditable(false);
                    SetSalesPriceEditable(false);
                    SetUnitPriceEditable(false);
                    PlanDoc_LT.Margin := PlanDoc_LT.Margin::"Cost Value";
                    PlanDoc_LT."Cost Value" := PlanDoc_LT."Cost Value"::"Unit Price";
                    PlanDoc_LT."Unit Price" := PlanDoc_LT."Unit Price"::"Cost Value";
                    PlanDoc_LT."Cost Value (Margin)" := PlanDoc_LT."Cost Value (Margin)"::Margin;
                end;
            1: // FixedBlock::"Menge und EK" :
                begin
                    SetQuantityEditable(false);
                    SetCostValueEditable(false);
                    SetUnitPriceEditable(false);
                    SetSalesPriceEditable(false);
                    PlanDoc_LT.Margin := PlanDoc_LT.Margin::"Sales Value";
                    PlanDoc_LT."Sales Value" := PlanDoc_LT."Sales Value"::"Sales Price";
                    PlanDoc_LT."Sales Price" := PlanDoc_LT."Sales Price"::"Sales Value";
                    PlanDoc_LT."Sales Value (Margin)" := PlanDoc_LT."Sales Value (Margin)"::Margin;
                end;
            2: // FixedBlock::"Menge und Spanne" :
                begin
                    SetQuantityEditable(false);
                    SetMarginEditable(false);
                    SetUnitPriceEditable(false);
                    SetSalesPriceEditable(false);
                    PlanDoc_LT."Sales Value" := PlanDoc_LT."Sales Value"::"Sales Price";
                    PlanDoc_LT."Cost Value" := PlanDoc_LT."Cost Value"::"Unit Price";
                    PlanDoc_LT."Unit Price" := PlanDoc_LT."Unit Price"::"Cost Value";
                    PlanDoc_LT."Sales Price" := PlanDoc_LT."Sales Price"::"Sales Value";
                    PlanDoc_LT."Cost Value (Margin)" := PlanDoc_LT."Cost Value (Margin)"::"Sales Value";
                    PlanDoc_LT."Sales Value (Margin)" := PlanDoc_LT."Sales Value (Margin)"::"Cost Value";
                end;
            3: // FixedBlock::"Werte und Spanne" :
                begin
                    SetSalesValueEditable(false);
                    SetCostValueEditable(false);
                    SetMarginEditable(false);
                    // ### Matrix setzen:
                    PlanDoc_LT.Quantity := PlanDoc_LT.Quantity::Prices;
                    PlanDoc_LT."Sales Price" := PlanDoc_LT."Sales Price"::Quantity;
                    PlanDoc_LT."Unit Price" := PlanDoc_LT."Unit Price"::Quantity;
                end;
            4: // FixedBlock::"Preise und Spanne" :
                begin
                    SetUnitPriceEditable(false);
                    SetSalesPriceEditable(false);
                    SetMarginEditable(false);
                    PlanDoc_LT."Sales Value (Margin)" := PlanDoc_LT."Sales Value (Margin)"::"Cost Value";
                    PlanDoc_LT."Cost Value (Margin)" := PlanDoc_LT."Cost Value (Margin)"::"Sales Value";
                    PlanDoc_LT.Quantity := PlanDoc_LT.Quantity::Values;
                    PlanDoc_LT."Cost Value" := PlanDoc_LT."Cost Value"::Quantity;
                    PlanDoc_LT."Sales Value" := PlanDoc_LT."Sales Value"::Quantity;
                end;
        end;
        PlanDoc_LT.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetFixed()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        SetSalesValueEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetSalesPriceEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetQuantityEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetCostValueEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetUnitPriceEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));
        SetMarginEditable(true and (not PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date)));

        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);

        begin
            if PlanDoc_LT.QuantityAndSalesValueFixed() then begin
                FixedBlock_G := 0; //FixedBlock::"Menge und VK";
                SetSalesValueEditable(false);
                SetSalesPriceEditable(false);
                SetQuantityEditable(false);
                SetUnitPriceEditable(false);
            end;
            if PlanDoc_LT.QuantityAndSalesValueCostFixed() then begin
                FixedBlock_G := 1; //FixedBlock::"Menge und EK";
                SetCostValueEditable(false);
                SetUnitPriceEditable(false);
                SetQuantityEditable(false);
                SetSalesPriceEditable(false);
            end;
            if PlanDoc_LT.QuantityAndMarginFixed() then begin
                FixedBlock_G := 2; //FixedBlock::"Menge und Spanne";
                SetMarginEditable(false);
                SetQuantityEditable(false);
                SetUnitPriceEditable(false);
                SetSalesPriceEditable(false);
            end;
            if PlanDoc_LT.ValuesFixed() then begin
                FixedBlock_G := 3; //FixedBlock::"Werte und Spanne";
                SetSalesValueEditable(false);
                SetCostValueEditable(false);
                SetMarginEditable(false);
            end;
            if PlanDoc_LT.PricesFixed() then begin
                FixedBlock_G := 4; //FixedBlock::"Preise und Spanne";
                SetUnitPriceEditable(false);
                SetSalesPriceEditable(false);
                SetMarginEditable(false);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetQuantityEditable(Editable_P: Boolean)
    begin
        Editable001_G := Editable_P;    //"PlanMengeUmsatzEntw%
        Editable002_G := Editable_P;    //"Plan Menge Umsatz
        Editable003_G := Editable_P;    //"Plan Menge WE (Limit)
        Editable004_G := Editable_P;    //PlanMengeAnfangsbestand
        Editable005_G := Editable_P;    //"Plan Menge Endbestand
        Editable006_G := Editable_P;    //PlanMengeLageränderung
        Editable007_G := Editable_P;    //"PlanMengeEndbestand%
        Editable008_G := Editable_P;    //"Plan Menge DS-Bestand
    end;

    [Scope('OnPrem')]
    procedure SetSalesPriceEditable(Editable_P: Boolean)
    begin
        Editable009_G := Editable_P;    //"Plan d.VKP Umsatz
        Editable010_G := Editable_P;    //PlandVKPUmsatzmitPÄ
        Editable011_G := Editable_P;    //"Plan d.VKP WE (Limit)
        Editable012_G := Editable_P;    //PlandVKPAnfangsbestand
        Editable013_G := Editable_P;    //"Plan d.VKP Endbestand
    end;

    [Scope('OnPrem')]
    procedure SetUnitPriceEditable(Editable_P: Boolean)
    begin
        Editable014_G := Editable_P;    //PlandEKPAnfangsbestand
        Editable015_G := Editable_P;    //"Plan d.EKP Endbestand
        Editable016_G := Editable_P;    //"Plan d.EKP WE (Limit)
        Editable017_G := Editable_P;    //"Plan d.EKP Umsatz
    end;

    [Scope('OnPrem')]
    procedure SetSalesValueEditable(Editable_P: Boolean)
    begin
        Editable018_G := Editable_P;    //"Plan VK Lageränderung
        Editable019_G := Editable_P;    //"Plan VK Endbestand
        Editable020_G := Editable_P;    //"Plan VK Anfangsbestand
        Editable021_G := Editable_P;    //"Plan VK BPA
        Editable022_G := Editable_P;    //"Plan VK WE (Limit)
        Editable023_G := Editable_P;    //"Plan VK Umsatz PÄ
        Editable024_G := Editable_P;    //"Plan VK Umsatz PÄ %
        Editable025_G := Editable_P;    //"Plan VK Umsatz Entw. %
        Editable026_G := Editable_P;    //"Plan VK Umsatz mit PÄ
        Editable027_G := Editable_P;    //"Plan VK Umsatz
        Editable028_G := Editable_P;    //"Plan VK DS-Bestand
    end;

    [Scope('OnPrem')]
    procedure SetCostValueEditable(Editable_P: Boolean)
    begin
        Editable029_G := Editable_P;    //"Plan EK Anfangsbestand
        Editable030_G := Editable_P;    //"Plan EK Endbestand
        Editable031_G := Editable_P;    //"Plan EK Lageränderung
        Editable032_G := Editable_P;    //"Plan EK WE (Limit)
        Editable033_G := Editable_P;    //"Plan EK Umsatz
        Editable034_G := Editable_P;    //"Plan EK Umsatz Entw. %
        Editable035_G := Editable_P;    //"Plan EK DS-Bestand
    end;

    [Scope('OnPrem')]
    procedure SetMarginEditable(Editable_P: Boolean)
    begin
        Editable036_G := Editable_P;    //"Plan Sp% Umsatz mit PÄ
        Editable037_G := Editable_P;    //"Plan Sp% Umsatz
        Editable038_G := Editable_P;    //"PlanSp%Anfangsbestand
        Editable039_G := Editable_P;    //"Plan Sp% WE (Limit)
        Editable040_G := Editable_P;    //"Plan Sp% Endbestand
        Editable041_G := Editable_P;    //"PlanSp%UmsatzVorgabe
        Editable042_G := Editable_P;    //"Plan Sp% Umsatz Abw.
    end;

    [Scope('OnPrem')]
    procedure SetRefCaptions()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        /*
        VglCaption[1] := '1,5,,' + 'Ist VK Umsatz';
        VglCaption[2] := '1,5,,' + 'Ist VK Teuerung %';
        VglCaption[3] := '1,5,,' + 'Ist VK Umsatz mit PÄ';
        VglCaption[4] := '1,5,,' + 'Ist VK Umsatz PÄ';
        VglCaption[5] := '1,5,,' + 'Ist VK Umsatz PÄ %';
        VglCaption[6] := '1,5,,' + 'Ist VK Anfangsbestand';
        VglCaption[7] := '1,5,,' + 'Ist VK Endbestand';
        VglCaption[8] := '1,5,,' + 'Ist VK Lageränderung';
        VglCaption[9] := '1,5,,' + 'Ist VK BPA';
        VglCaption[10] := '1,5,,' + 'Ist VK BPA %';
        VglCaption[11] := '1,5,,' + 'Ist VK Wareneingang';
        VglCaption[12] := '1,5,,' + 'Ist VK DS-Bestand';
        VglCaption[13] := '1,5,,' + 'Ist Menge Umsatz';
        VglCaption[14] := '1,5,,' + 'Ist Menge Umsatz Entw. %';
        VglCaption[15] := '1,5,,' + 'Ist Menge Anfangsbestand';
        VglCaption[16] := '1,5,,' + 'Ist Menge Endbestand';
        VglCaption[17] := '1,5,,' + 'Ist Menge Lageränderung';
        VglCaption[18] := '1,5,,' + 'Ist Menge Endbestand %';
        VglCaption[19] := '1,5,,' + 'Ist Menge Wareneingang';
        VglCaption[20] := '1,5,,' + 'Ist Menge DS-Bestand';
        VglCaption[21] := '1,5,,' + 'Ist EK Umsatz';
        //VglCaption[22] := '1,5,,' + 'Ist EK Teuerung %';
        VglCaption[23] := '1,5,,' + 'Ist EK Anfangsbestand';
        VglCaption[24] := '1,5,,' + 'Ist EK Endbestand';
        VglCaption[25] := '1,5,,' + 'Ist EK Lageränderung';
        VglCaption[26] := '1,5,,' + 'Ist EK Wareneingang';
        VglCaption[27] := '1,5,,' + 'Ist EK DS-Bestand';
        VglCaption[28] := '1,5,,' + 'Ist d.VKP Umsatz';
        VglCaption[29] := '1,5,,' + 'Ist d.VKP Umsatz mit PÄ';
        VglCaption[30] := '1,5,,' + 'Ist d.VKP Wareneingang';
        VglCaption[31] := '1,5,,' + 'Ist d.VKP Anfangsbestand';
        VglCaption[32] := '1,5,,' + 'Ist d.VKP Endbestand';
        VglCaption[33] := '1,5,,' + 'Ist d.EKP Umsatz';
        VglCaption[34] := '1,5,,' + 'Ist d.EKP Wareneingang';
        VglCaption[35] := '1,5,,' + 'Ist d.EKP Anfangsbestand';
        VglCaption[36] := '1,5,,' + 'Ist d.EKP Endbestand';
        VglCaption[37] := '1,5,,' + 'Ist LUG';
        VglCaption[38] := '1,5,,' + 'Ist Sp% Umsatz';
        VglCaption[39] := '1,5,,' + 'Ist Sp% Umsatz mit PÄ';
        VglCaption[40] := '1,5,,' + 'Ist Sp% Wareneingang';
        VglCaption[41] := '1,5,,' + 'Ist Sp% Anfangsbestand';
        VglCaption[42] := '1,5,,' + 'Ist Sp% Endbestand';
        VglCaption[43] := '1,5,,' + 'Ist Menge Rückstand';
        VglCaption[44] := '1,5,,' + 'Ist VK Rückstand';
        VglCaption[45] := '1,5,,' + 'Ist EK Rückstand';
        */

        PlanFunctions_LC.InitCaptionArrayRefValues(CaptionArray_G, PlanDoc_GT);

    end;

    [Scope('OnPrem')]
    procedure ChangeDateLevel()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        DateLevelNotFoundMsg: Label 'Date level not found in this document.';
    begin
        //### wenn im Beleg keine Datumsebene verwendet wird, dann abbrechen:
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", PlanDoc_GT."No.");
        PlanDocLevel_LT.SetRange("Activate Date Level", true);
        if PlanDocLevel_LT.IsEmpty() then begin
            Message(DateLevelNotFoundMsg);
            exit;
        end;

        DateFilterActivated_G := not DateFilterActivated_G;

        ShowDateColumns();

        //### beim runternavigieren filtern auf den akt. Index
        if PlanDoc_GT."Auto Filter On Level Changing" then
            if DateFilterActivated_G then begin
                IndexFilterArray_G[1] := Rec."Index 1";
                IndexFilterArray_G[2] := Rec."Index 2";
                IndexFilterArray_G[3] := Rec."Index 3";
                IndexFilterArray_G[4] := Rec."Index 4";
                IndexFilterArray_G[5] := Rec."Index 5";
                IndexFilterArray_G[6] := Rec."Index 6";
            end else
                case Rec."Planning Document Level" of
                    1:
                        Clear(IndexFilterArray_G[1]);
                    2:
                        Clear(IndexFilterArray_G[2]);
                    3:
                        Clear(IndexFilterArray_G[3]);
                    4:
                        Clear(IndexFilterArray_G[4]);
                    5:
                        Clear(IndexFilterArray_G[5]);
                    6:
                        Clear(IndexFilterArray_G[6]);
                end;

        FixedEditable_G := (not DateFilterActivated_G);

        SetfilterValues();
        GetfilterValues();
        GetIndexText();
        UpdateFiltertext();
        UpdateLeveltext();
        UpdateLines();

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure ChangeLayout()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        DocNo_L: Code[20];
        Vert_L: Integer;
    begin
        Rec.FilterGroup(2);
        Evaluate(DocNo_L, Rec.GetFilter("Planning Document No."));
        Evaluate(Vert_L, Rec.GetFilter("Planning Document Level"));
        Rec.FilterGroup(0);

        if PlanDocLevel_LT.Get(DocNo_L, Vert_L) then begin
            Page.RunModal(Page::"BET FN Planning Doc Lvl Lyo", PlanDocLevel_LT);

            PlanDocLevel_LT.Get(DocNo_L, Vert_L);
            UpdateLayout(PlanDocLevel_LT);

            CurrPage.Update(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateLineColour()
    begin
        //### Umschalten zwischen rot und blau, wenn Zeile geändert wurde:
        if Rec.Changed then
            LineChangedStyle_G := 'Attention'
        else
            LineChangedStyle_G := 'StandardAccent';
    end;

    [Scope('OnPrem')]
    procedure ShowDateColumns()
    begin
        //### entweder normales Datum oder alternativen Datumstext anzeigen:
        if DateFilterActivated_G then begin
            ShowDateDescription_G := PlanDoc_GT."Show Date Description";
            ShowDate_G := not PlanDoc_GT."Show Date Description";
        end else begin
            ShowDateDescription_G := false;
            ShowDate_G := false;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetLineFixed()
    var
        PLFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### Fixierung einzelner Zeilen
        PLFunctions_LC.SetLinesFixed(Rec);
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CheckValidateActualLine()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        CanNotModifyValuesMsg: Label 'Actual Values can not be modified.';
    begin
        if PlanFunctions_LC.CheckActualLine(PlanDoc_GT, Rec.Date) then begin
            Message(CanNotModifyValuesMsg);
            Rec := xRec;
        end;
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure UpdateOTB()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        ControlDocMgt_LC: Codeunit "BET FN Control Document Mgt";
        UpdateQst: Label 'Update %1?', Comment = '%1';
    begin
        //### komplette Aktualisierung des Kontrollbelegs
        if not Confirm(UpdateQst, false, ControlDocMgt_LC.GetDescriptionOTB()) then
            exit;


        PlanDoc_LT.Get(PlanDoc_GT."No.");
        ControlDocMgt_LC.UpdateControlDocComplete(PlanDoc_LT);
        UpdateLines();
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure CalcPlanningValues()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        ControlDocMgt_LC: Codeunit "BET FN Control Document Mgt";
        UpdatePlanningValuesQst: Label 'Update planning values from planning entries?';
    begin
        //### Laden der Planwerte aus den Planungsposten
        if not Confirm(UpdatePlanningValuesQst, false) then
            exit;

        PlanDoc_LT.Get(PlanDoc_GT."No.");
        ControlDocMgt_LC.ImportFromPlanningEntries(PlanDoc_LT, false);

        //### danach automatisch Kontrollbeleg komplett durchrechnen (wg. Hochrechnung etc.)
        PlanDoc_LT.Get(PlanDoc_GT."No.");
        ControlDocMgt_LC.UpdateControlDocComplete(PlanDoc_LT);
        UpdateLines();
        CurrPage.Update();
    end;
}

