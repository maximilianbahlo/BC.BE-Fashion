/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
#pragma warning disable AL0432
page 5138669 "BET FN Planning View OTB"
{
    ObsoleteState = Pending;
    ObsoleteTag = '25.2';
    ObsoleteReason = '#35131 Pending removal - page will be removed in future updates';

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Planning View OTB';
    //CardPageId = "BET FN Planning View Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Planning View";
    SourceTableView = sorting("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);

    layout
    {
        area(Content)
        {
            group(Control5079200)
            {
                ShowCaption = false;
                field("Level Text"; LevelText_G)
                {
                    ToolTip = 'Specifies the Level Text.';
                    Caption = 'Level:';
                }
                field("Filter Text"; FilterText_G)
                {
                    ToolTip = 'Specifies the Filter Text.';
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
                    ToolTip = 'Specifies the Fixed Block.';
                    Caption = 'Calculate';
                    OptionCaption = 'Wertplanung (VK fix),Wertplanung (EK fix),Wertplanung (Kalk. fix),Mengenplanung (Werte fix),Mengenplanung (Preise fix)';

                    trigger OnValidate()
                    begin
                        SetFixed();
                    end;
                }
                field(LastUpdateControlDoc; 'obsolet')
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '25.2';
                    ObsoleteReason = '#35131 Pending removal - will be removed in future updates';

                    ToolTip = 'obsolet';
                    Caption = 'obsolet';
                    Visible = false;
                    Editable = false;
                    Enabled = false;
                }
            }
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    Editable = false;
                    Visible = ShowDate_G;
                }
                field("Date Description"; DateDescription_G)
                {
                    ToolTip = 'Specifies the Date Description.';
                    Caption = 'Month';
                    Editable = false;
                    Visible = ShowDateDescription_G;
                }
                field(I1; DescrArray_G[1])
                {
                    ToolTip = 'Specifies the I1.';
                    CaptionClass = IndexCaption_G[1];
                    Editable = false;
                    Visible = I1Visible_G;
                }
                field(I2; DescrArray_G[2])
                {
                    ToolTip = 'Specifies the I2.';
                    CaptionClass = IndexCaption_G[2];
                    Editable = false;
                    Visible = I2Visible_G;
                }
                field(I3; DescrArray_G[3])
                {
                    ToolTip = 'Specifies the I3.';
                    CaptionClass = IndexCaption_G[3];
                    Editable = false;
                    Visible = I3Visible_G;
                }
                field(I4; DescrArray_G[4])
                {
                    ToolTip = 'Specifies the I4.';
                    CaptionClass = IndexCaption_G[4];
                    Editable = false;
                    Visible = I4Visible_G;
                }
                field(I5; DescrArray_G[5])
                {
                    ToolTip = 'Specifies the I5.';
                    CaptionClass = IndexCaption_G[5];
                    Editable = false;
                    Visible = I5Visible_G;
                }
                field(I6; DescrArray_G[6])
                {
                    ToolTip = 'Specifies the I6.';
                    CaptionClass = IndexCaption_G[6];
                    Editable = false;
                    Visible = I6Visible_G;
                }
                field("Fixed"; Rec.Fixed)
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        SetLineFixed();
                    end;
                }
                field("---------VORJAHR--------"; '---------VORJAHR--------')
                {
                    ToolTip = 'Specifies the ---------VORJAHR--------.';
                    Caption = '---------VORJAHR--------';
                    Visible = false;
                }
                field("Ref. Sales Amount"; Rec."Ref. Sales Amount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible001_G;
                }
                field("Ref. Sal. Am. incl. Discount"; Rec."Ref. Sal. Am. incl. Discount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible002_G;
                }
                field("Ref. Cost of Sales"; Rec."Ref. Cost of Sales")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible003_G;
                }
                field("Ref. Sales Discount"; Rec."Ref. Sales Discount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible004_G;
                }
                field("Ref. Sales Discount %"; Rec."Ref. Sales Discount %")
                {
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
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible006_G;
                }
                field("Ref. Sales Closing Inv."; Rec."Ref. Sales Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible007_G;
                }
                field("Ref. Sales Inv. Change"; Rec."Ref. Sales Inv. Change")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible008_G;
                }
                field("Ref. Gross Sales Pr. Reduction"; Rec."Ref. Gross Sales Pr. Reduction")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible009_G;
                }
                field("Ref. Sales Am. Purchase"; Rec."Ref. Sales Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible010_G;
                }
                field("Ref. Sales Avg. Inv."; Rec."Ref. Sales Avg. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible011_G;
                }
                field("Ref. Qty. Sale"; Rec."Ref. Qty. Sale")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible012_G;
                }
                field("Ref. Qty. Init. Inv."; Rec."Ref. Qty. Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible013_G;
                }
                field("Ref. Qty. Closing Inv."; Rec."Ref. Qty. Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible014_G;
                }
                field("Ref. Qty. Inv. Change"; Rec."Ref. Qty. Inv. Change")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible015_G;
                }
                field("Ref. Qty. Closing Inv. %"; Rec."Ref. Qty. Closing Inv. %")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible016_G;
                }
                field("Ref. Qty. Purchase"; Rec."Ref. Qty. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible017_G;
                }
                field("Ref. Qty. Avg. Inv."; Rec."Ref. Qty. Avg. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible018_G;
                }
                field("Ref. Cost Init. Inv."; Rec."Ref. Cost Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible019_G;
                }
                field("Ref. Cost Closing Inv."; Rec."Ref. Cost Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible020_G;
                }
                field("Ref. Cost Inv. Change"; Rec."Ref. Cost Inv. Change")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible021_G;
                }
                field("Ref. Cost Avg. Inv."; Rec."Ref. Cost Avg. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible022_G;
                }
                field("Ref. Cost Am. Purchase"; Rec."Ref. Cost Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible023_G;
                }
                field("Ref. S.Price Sales"; Rec."Ref. S.Price Sales")
                {
                    DecimalPlaces = 2 : 2;
                    Editable = false;
                    Visible = Visible024_G;
                }
                field("Ref. S.Price incl. Discount"; Rec."Ref. S.Price incl. Discount")
                {
                    Editable = false;
                    Visible = Visible025_G;
                }
                field("Ref. S.Price Purchase"; Rec."Ref. S.Price Purchase")
                {
                    Editable = false;
                    Visible = Visible026_G;
                }
                field("Ref. S.Price Init. Inv."; Rec."Ref. S.Price Init. Inv.")
                {
                    Editable = false;
                    Visible = Visible027_G;
                }
                field("Ref. S.Price Closing Inv."; Rec."Ref. S.Price Closing Inv.")
                {
                    Editable = false;
                    Visible = Visible028_G;
                }
                field("Ref. P.Price Sales"; Rec."Ref. P.Price Sales")
                {
                    Editable = false;
                    Visible = Visible029_G;
                }
                field("Ref. P.Price Purchase"; Rec."Ref. P.Price Purchase")
                {
                    Editable = false;
                    Visible = Visible030_G;
                }
                field("Ref. P.Price Init. Inv."; Rec."Ref. P.Price Init. Inv.")
                {
                    Editable = false;
                    Visible = Visible031_G;
                }
                field("Ref. P.Price Closing Inv."; Rec."Ref. P.Price Closing Inv.")
                {
                    Editable = false;
                    Visible = Visible032_G;
                }
                field("Ref. Inv. Turnover"; Rec."Ref. Inv. Turnover")
                {
                    Editable = false;
                    Visible = Visible033_G;
                }
                field("Ref. Calc. Sales %"; Rec."Ref. Calc. Sales %")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible034_G;
                }
                field("Ref. Calc. Sales incl. Disc. %"; Rec."Ref. Calc. Sales incl. Disc. %")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible035_G;
                }
                field("Ref. Calc. Purchase %"; Rec."Ref. Calc. Purchase %")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible036_G;
                }
                field("Ref. Calc. Init. Inv. %"; Rec."Ref. Calc. Init. Inv. %")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible037_G;
                }
                field("Ref. Calc. Closing Inv. %"; Rec."Ref. Calc. Closing Inv. %")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible038_G;
                }
                field("------PLANVORGABEN--------"; '------PLANVORGABEN--------')
                {
                    ToolTip = 'Specifies the ------PLANVORGABEN--------.';
                    Caption = '------PLANVORGABEN--------';
                    Visible = false;
                }
                field("Plan Target Sales Amount"; Rec."Plan Target Sales Amount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible101_G;
                }
                field("Plan Target Discount"; Rec."Plan Target Discount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible102_G;
                }
                field("Plan Target G.S.P. Reduction"; Rec."Plan Target G.S.P. Reduction")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible103_G;
                }
                field("Plan Target Sal. Am. Purch."; Rec."Plan Target Sal. Am. Purch.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible104_G;
                }
                field("Plan Target Sales Init. Inv."; Rec."Plan Target Sales Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible105_G;
                }
                field("Plan Target Sales Closing Inv."; Rec."Plan Target Sales Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible106_G;
                }
                field("Plan Target Qty. Sale"; Rec."Plan Target Qty. Sale")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible107_G;
                }
                field("Plan Target Qty. Purchase"; Rec."Plan Target Qty. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible108_G;
                }
                field("Plan Target Qty. Init. Inv."; Rec."Plan Target Qty. Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible109_G;
                }
                field("Plan Target Qty. Closing Inv."; Rec."Plan Target Qty. Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible110_G;
                }
                field("Plan Target Cost of Sales"; Rec."Plan Target Cost of Sales")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible111_G;
                }
                field("Plan Target Cost Am. Purch."; Rec."Plan Target Cost Am. Purch.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible112_G;
                }
                field("Plan Target Cost Init. Inv."; Rec."Plan Target Cost Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible113_G;
                }
                field("Plan Target Cost Closing Inv."; Rec."Plan Target Cost Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible114_G;
                }
                field("----------PLANWERTE----------"; '----------PLANWERTE----------')
                {
                    ToolTip = 'Specifies the ----------PLANWERTE----------.';
                    Caption = '----------PLANWERTE----------';
                    Visible = false;
                }
                field("Plan Sales Amount"; Rec."Plan Sales Amount")
                {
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
                    DecimalPlaces = 1 : 1;
                    Visible = Visible202_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Discount"; Rec."Plan Sales Discount")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible203_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Discount %"; Rec."Plan Sales Discount %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible204_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Init. Inv."; Rec."Plan Sales Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible205_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sal. Am. incl. Discount"; Rec."Plan Sal. Am. incl. Discount")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible206_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Closing Inv."; Rec."Plan Sales Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible207_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Inv. Change"; Rec."Plan Sales Inv. Change")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible208_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Gross Sales Pr. Reduction"; Rec."Plan Gross Sales Pr. Reduction")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible209_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Am. Purchase"; Rec."Plan Sales Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible210_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Sales Avg. Inv."; Rec."Plan Sales Avg. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible211_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Sale"; Rec."Plan Qty. Sale")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible212_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Sale Diff. %"; Rec."Plan Qty. Sale Diff. %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible213_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Init. Inv."; Rec."Plan Qty. Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible214_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Closing Inv."; Rec."Plan Qty. Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible215_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Inv. Change"; Rec."Plan Qty. Inv. Change")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible216_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Closing Inv. %"; Rec."Plan Qty. Closing Inv. %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible217_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Purchase"; Rec."Plan Qty. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible218_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Qty. Avg. Inv."; Rec."Plan Qty. Avg. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible219_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost of Sales"; Rec."Plan Cost of Sales")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible220_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost of Sales %"; Rec."Plan Cost of Sales %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible221_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Init. Inv."; Rec."Plan Cost Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible222_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Closing Inv."; Rec."Plan Cost Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible223_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Inv. Change"; Rec."Plan Cost Inv. Change")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible224_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Avg. Inv."; Rec."Plan Cost Avg. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible225_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Cost Am. Purchase"; Rec."Plan Cost Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = Visible226_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Purch. Limit 1"; Rec."Plan Purch. Limit 1")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = false;
                    Editable = false;
                    Enabled = false;
                }
                field("Plan Purch. Limit 2"; Rec."Plan Purch. Limit 2")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = false;
                    Editable = false;
                    Enabled = false;
                }
                field("Plan Purch. Limit 3"; Rec."Plan Purch. Limit 3")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = false;
                    Editable = false;
                    Enabled = false;
                }
                field("Plan Purch. Limit 4"; Rec."Plan Purch. Limit 4")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = false;
                    Editable = false;
                    Enabled = false;
                }
                field("Plan Purch. Limit 5"; Rec."Plan Purch. Limit 5")
                {
                    DecimalPlaces = 0 : 0;
                    Visible = false;
                    Editable = false;
                    Enabled = false;
                }
                field("Plan S.Price Sales"; Rec."Plan S.Price Sales")
                {
                    Visible = Visible227_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price incl. Discount"; Rec."Plan S.Price incl. Discount")
                {
                    Visible = Visible228_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price Purchase"; Rec."Plan S.Price Purchase")
                {
                    Visible = Visible229_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price Init. Inv."; Rec."Plan S.Price Init. Inv.")
                {
                    Visible = Visible230_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan S.Price Closing Inv."; Rec."Plan S.Price Closing Inv.")
                {
                    Visible = Visible231_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Sales"; Rec."Plan P.Price Sales")
                {
                    Visible = Visible232_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Purchase"; Rec."Plan P.Price Purchase")
                {
                    Visible = Visible233_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Init. Inv."; Rec."Plan P.Price Init. Inv.")
                {
                    Visible = Visible234_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan P.Price Closing Inv."; Rec."Plan P.Price Closing Inv.")
                {
                    Visible = Visible235_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Inv. Turnover"; Rec."Plan Inv. Turnover")
                {
                    Visible = Visible236_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Sales %"; Rec."Plan Calc. Sales %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible237_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Sales incl. Disc. %"; Rec."Plan Calc. Sales incl. Disc. %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible238_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Purchase %"; Rec."Plan Calc. Purchase %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible239_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Init. Inv. %"; Rec."Plan Calc. Init. Inv. %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible240_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("Plan Calc. Closing Inv. %"; Rec."Plan Calc. Closing Inv. %")
                {
                    DecimalPlaces = 1 : 1;
                    Visible = Visible241_G;

                    trigger OnValidate()
                    begin
                        CheckValidateActualLine();
                    end;
                }
                field("-----------ISTWERTE----------"; '-----------ISTWERTE----------')
                {
                    ToolTip = 'Specifies the -----------ISTWERTE----------.';
                    Caption = '-----------ISTWERTE----------';
                    Visible = false;
                }
                field("Purch. Order Outst. Amt."; Rec."Purch. Order Outst. Amt.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible301_G;
                }
                field("Purch. Order Outst. Amt. Net."; Rec."Purch. Order Outst. Amt. Net.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible302_G;
                }
                field("Purch. Order Outst. Qty."; Rec."Purch. Order Outst. Qty.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible303_G;
                }
                field("Actual Sales Amount"; Rec."Actual Sales Amount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible304_G;
                }
                field("Actual Sal. Am. Discount"; Rec."Actual Sal. Am. Discount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible305_G;
                }
                field("Actual Gross Sales Pr. Red."; Rec."Actual Gross Sales Pr. Red.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible306_G;
                }
                field("Actual Sales Am. Purchase"; Rec."Actual Sales Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible307_G;
                }
                field("Actual Sales Init. Inv."; Rec."Actual Sales Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible308_G;
                }
                field("Actual Sales Closing Inv."; Rec."Actual Sales Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible309_G;
                }
                field("Actual Sales Amount Net"; Rec."Actual Sales Amount Net")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible310_G;
                }
                field("Actual Cost of Sales"; Rec."Actual Cost of Sales")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible311_G;
                }
                field("Actual Cost Am. Purchase"; Rec."Actual Cost Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible312_G;
                }
                field("Actual Cost Init. Inv."; Rec."Actual Cost Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible313_G;
                }
                field("Actual Cost Closing Inv."; Rec."Actual Cost Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible314_G;
                }
                field("Actual Qty. Sale"; Rec."Actual Qty. Sale")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible315_G;
                }
                field("Actual Qty. Purchase"; Rec."Actual Qty. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible316_G;
                }
                field("Actual Qty. Init. Inv."; Rec."Actual Qty. Init. Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible317_G;
                }
                field("Actual Qty. Closing Inv."; Rec."Actual Qty. Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible318_G;
                }
                field(LimitEK_Control; Rec."Free Purchase Limit")
                {
                    Caption = 'Free Limit (Purch.)';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible319_G;
                }
                field("Proj. Cost Closing Inv."; Rec."Proj. Cost Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Proj. Sales Amount"; Rec."Proj. Sales Amount")
                {
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
            }
            group(Total)
            {
                Caption = 'Total';
                part(TotalSubform; "BET FN Planning View OTB Subp")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(LevelUp)
            {
                Caption = 'Level up';
                Ellipsis = false;
                Enabled = LevelUpEnable_G;
                Image = MoveUp;
                ToolTip = 'Level Up';

                trigger OnAction()
                begin
                    ChangeLevel(1);
                end;
            }
            action(LevelDown)
            {
                Caption = 'Level down';
                Enabled = LevelDownEnable_G;
                Image = MoveDown;
                ToolTip = 'Level Down';

                trigger OnAction()
                begin
                    ChangeLevel(-1);
                end;
            }
            action(ShowDateLevel)
            {
                Caption = 'Show Date Level';
                ToolTip = 'Show Date Level';
                Enabled = DocHasDateLevel_G;
                Image = Calendar;
                ShortcutKey = 'Ctrl+D';

                trigger OnAction()
                begin
                    ChangeDateLevel();
                end;
            }
            action(ChangeFilters)
            {
                Caption = 'Edit Filters';
                ToolTip = 'Edit Filters';
                Enabled = PrevNextEnabled_G;
                Image = EditFilter;
                ShortcutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    EditFilters();
                end;
            }
            action(Previous)
            {
                Caption = 'Previous';
                ToolTip = 'Previous';
                Enabled = PrevNextEnabled_G;
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    QuickAccessFilter(-1);
                end;
            }
            action(Next)
            {
                Caption = 'Next';
                ToolTip = 'Next';
                Enabled = PrevNextEnabled_G;
                Image = NextRecord;

                trigger OnAction()
                begin
                    QuickAccessFilter(1);
                end;
            }
            group(FunctionMenu)
            {
                Caption = 'Functions';
                action(TopDown)
                {
                    Caption = 'Top Down';
                    ToolTip = 'Top Down';
                    Image = ExplodeBOM;
                    ShortcutKey = 'Ctrl+T';

                    trigger OnAction()
                    begin
                        CalcTopDown();
                    end;
                }
                action("Layout")
                {
                    Caption = 'Layout';
                    ToolTip = 'Layout';
                    Image = SetupColumns;

                    trigger OnAction()
                    begin
                        ChangeLayout();
                    end;
                }

                action(CalcReferenceValues)
                {
                    Caption = 'Calculate Reference Values';
                    ToolTip = 'Calculate Reference Values';
                    Image = Statistics;
                    ShortcutKey = 'Ctrl+G';

                    trigger OnAction()
                    begin
                        GetReferenceValues();
                    end;
                }
                action(CalculatePlanningValues)
                {
                    Caption = 'Calculate Planning Values';
                    ToolTip = 'Calculate Planning Values';
                    Image = Import;
                    ShortcutKey = 'Ctrl+I';

                    trigger OnAction()
                    begin
                        CalcPlanningValues();
                    end;
                }
                action(UpdateDocument)
                {
                    Caption = 'Update Document';
                    ToolTip = 'Update Document';
                    Image = RefreshLines;
                    ShortcutKey = 'Ctrl+B';

                    trigger OnAction()
                    begin
                        UpdateOTB();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref(TopDown_Promoted; TopDown)
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(LevelUp_Promoted; LevelUp)
                {
                }
                actionref(LevelDown_Promoted; LevelDown)
                {
                }
                actionref(ShowDateLevel_Promoted; ShowDateLevel)
                {
                }
                actionref(ChangeFilters_Promoted; ChangeFilters)
                {
                }
                actionref(Previous_Promoted; Previous)
                {
                }
                actionref(Next_Promoted; Next)
                {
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
        Rec.Changed := true;
    end;

    trigger OnOpenPage()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin

        PlanFunctions_LC.InitPlanningStatistic();
        LockFilters();  // ### die übergebenen Filter auf Filterebene 2 heben


        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);
        PlanDoc_GT := PlanDoc_LT;

        //### temp. Datumstabelle aufbauen mit Datum und Monatsbeschreibungen (für optionale Angabe der Monatsnamen):
        PlanFunctions_LC.CreateDateDescriptions(TempDate_GTT, PlanDoc_LT);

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

        //### beim Öffnen fragen, ob der Beleg komplett aktualisiert werden soll
        //### wenn ja: alles durchlaufen...
        //###   - Vorjahreszahlen holen
        //###   - Markiere vergangene Monate als IST, folgende als Plan
        //###   - Kopiere Plan nach Plan/IST für folgende Monate
        //###   - Kopiere Vgl. nach Plan/IST für vergangene Monate
        //###   - berechne offene Bestellungen
        //###   - aktualisiere freies Limit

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
        DateFilterActivated_G: Boolean;
        DocHasDateLevel_G: Boolean;

        Editable001_G: Boolean;
        Editable002_G: Boolean;
        Editable003_G: Boolean;
        Editable004_G: Boolean;
        Editable005_G: Boolean;
        Editable006_G: Boolean;
        Editable007_G: Boolean;
        Editable008_G: Boolean;
        Editable009_G: Boolean;
        Editable010_G: Boolean;
        Editable011_G: Boolean;
        Editable012_G: Boolean;
        Editable013_G: Boolean;
        Editable014_G: Boolean;
        Editable015_G: Boolean;
        Editable016_G: Boolean;
        Editable017_G: Boolean;
        Editable018_G: Boolean;
        Editable019_G: Boolean;
        Editable020_G: Boolean;
        Editable021_G: Boolean;
        Editable022_G: Boolean;
        Editable023_G: Boolean;
        Editable024_G: Boolean;
        Editable025_G: Boolean;
        Editable026_G: Boolean;
        Editable027_G: Boolean;
        Editable028_G: Boolean;
        Editable029_G: Boolean;
        Editable030_G: Boolean;
        Editable031_G: Boolean;
        Editable032_G: Boolean;
        Editable033_G: Boolean;
        Editable034_G: Boolean;
        Editable035_G: Boolean;
        Editable036_G: Boolean;
        Editable037_G: Boolean;
        Editable038_G: Boolean;
        Editable039_G: Boolean;
        Editable040_G: Boolean;
        Editable041_G: Boolean;
        Editable042_G: Boolean;
        I1Visible_G: Boolean;
        I2Visible_G: Boolean;
        I3Visible_G: Boolean;
        I4Visible_G: Boolean;
        I5Visible_G: Boolean;
        I6Visible_G: Boolean;
        LevelDownEnable_G: Boolean;
        LevelUpEnable_G: Boolean;
        PrevNextEnabled_G: Boolean;
        ShowDate_G: Boolean;
        ShowDateDescription_G: Boolean;
        Visible001_G: Boolean;
        Visible002_G: Boolean;
        Visible003_G: Boolean;
        Visible004_G: Boolean;
        Visible005_G: Boolean;
        Visible006_G: Boolean;
        Visible007_G: Boolean;
        Visible008_G: Boolean;
        Visible009_G: Boolean;
        Visible010_G: Boolean;
        Visible011_G: Boolean;
        Visible012_G: Boolean;
        Visible013_G: Boolean;
        Visible014_G: Boolean;
        Visible015_G: Boolean;
        Visible016_G: Boolean;
        Visible017_G: Boolean;
        Visible018_G: Boolean;
        Visible019_G: Boolean;
        Visible020_G: Boolean;
        Visible021_G: Boolean;
        Visible022_G: Boolean;
        Visible023_G: Boolean;
        Visible024_G: Boolean;
        Visible025_G: Boolean;
        Visible026_G: Boolean;
        Visible027_G: Boolean;
        Visible028_G: Boolean;
        Visible029_G: Boolean;
        Visible030_G: Boolean;
        Visible031_G: Boolean;
        Visible032_G: Boolean;
        Visible033_G: Boolean;
        Visible034_G: Boolean;
        Visible035_G: Boolean;
        Visible036_G: Boolean;
        Visible037_G: Boolean;
        Visible038_G: Boolean;
        //         // Visible039_G: Boolean;
        //         // Visible040_G: Boolean;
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
        QuickAccess_G: Option " ",Date,Index1,Index2,Index3,Index4,Index5,Index6;
        DescrOptions_G: array[6] of Option "Code",Description,Both;
        FixedBlock_G: Option "Wertplanung (VK fix)","Wertplanung (EK fix)","Wertplanung (Kalk. fix)","Mengenplanung (Werte fix)","Mengenplanung (Preise fix)";
        DateDescription_G: Text;
        DateFilter_G: Text[1024];
        DescrArray_G: array[6] of Text;
        FilterText_G: Text;
        IndexFilterArray_G: array[10] of Text;
        IndexTextArray_G: array[10] of Text;
        LevelText_G: Text;
        LineChangedStyle_G: Text;
        LineInformation_G: Text;
        CaptionArray_G: array[50] of Text[50];
        IndexCaption_G: array[6] of Text[50];

    /// <summary>
    /// UpdateLayout.
    /// </summary>
    /// <param name="PlanDocLevel_PT">Record "BET FN Planning Document Level".</param>
    procedure UpdateLayout(PlanDocLevel_PT: Record "BET FN Planning Document Level")

    begin

    end;

    /// <summary>
    /// ShowDim.
    /// </summary>
    procedure ShowDim()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.ShowDim(Rec."Planning Document No.", Rec."Planning Document Level", IndexCaption_G);
    end;

    /// <summary>
    /// UpdateFiltertext.
    /// </summary>
    procedure UpdateFiltertext()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
#pragma warning disable AA0139
        PlanFunctions_LC.UpdateFilterText(FilterText_G, IndexTextArray_G, IndexFilterArray_G, Rec.FieldCaption(Date), DateFilter_G, DateFilterActivated_G);
#pragma warning restore AA0139
    end;

    /// <summary>
    /// UpdateLeveltext.
    /// </summary>
    procedure UpdateLeveltext()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.UpdateLevelText(LevelText_G, IndexTextArray_G, DateFilterActivated_G, QuickAccess_G, Rec.FieldCaption(Date));
    end;

    /// <summary>
    /// GetIndexText.
    /// </summary>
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
    end;

    /// <summary>
    /// ChangeLevel.
    /// </summary>
    /// <param name="Direction_P">Integer.</param>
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

    /// <summary>
    /// LockFilters.
    /// </summary>
    procedure LockFilters()
    var
        Int_L: Integer;
        Text_L: Text[30];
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

    /// <summary>
    /// CheckLevelExist.
    /// </summary>
    /// <param name="Direction_P">Integer.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckLevelExist(Direction_P: Integer): Boolean
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        exit(PlanDocMgt_LC.CheckLevelExist(Rec, Direction_P));
    end;

    /// <summary>
    /// SetfilterValues.
    /// </summary>
    procedure SetfilterValues()
    begin
        PlanDocFilterMgmt_GC.SetFilterValues(IndexFilterArray_G,
                                             DateFilterActivated_G,
                                            DateFilter_G,
                                             QuickAccess_G);
    end;

    /// <summary>
    /// GetfilterValues.
    /// </summary>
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

    /// <summary>
    /// EditFilters.
    /// </summary>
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

    /// <summary>
    /// QuickAccessFilter.
    /// </summary>
    /// <param name="Direction_P">Integer.</param>
    procedure QuickAccessFilter(Direction_P: Integer)
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
#pragma warning disable AA0139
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
#pragma warning restore AA0139
        end;
    end;

    /// <summary>
    /// CalcTopDown.
    /// </summary>
    procedure CalcTopDown()
    var
        PlanView_LT: Record "BET FN Planning View";
        CalcTopDown_LC: Codeunit "BET FN Calculate Top Down";
        ConfirmManagement: Codeunit "Confirm Management";
        CalcTopDownQst: Label 'Calculate top-down?';
    begin
        if ConfirmManagement.GetResponse(CalcTopDownQst, true) then begin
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

    /// <summary>
    /// CalculateSummary.
    /// </summary>
    /// <param name="PlanView_PT">Record "BET FN Planning View".</param>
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

    /// <summary>
    /// UpdateLines.
    /// </summary>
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

    /// <summary>
    /// SetLevelButtons.
    /// </summary>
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

    /// <summary>
    /// GetReferenceValues.
    /// </summary>
    procedure GetReferenceValues()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        CalcRefValue_LC: Codeunit "BET FN Reference Value Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        CalcRefValueQst: Label 'Calculate reference values?';
        DocumentReleasedErr: Label 'Document is already released';
    begin
        if PlanDoc_LT.Get(Rec."Planning Document No.") then
            if PlanDoc_LT.Status <> PlanDoc_LT.Status::Open then
                Error(DocumentReleasedErr)
            else
                if ConfirmManagement.GetResponse(CalcRefValueQst, false) then
                    CalcRefValue_LC.CalcReferenceValueCube(PlanDoc_LT);
    end;

    /// <summary>
    /// SetFixed.
    /// </summary>
    [Obsolete('#35131 Pending removal - procedure will be removed in future', '25.2')]
    procedure SetFixed()
    begin
    end;

    /// <summary>
    /// GetFixed.
    /// </summary>
    [Obsolete('#35131 Pending removal - procedure will be removed in future', '25.2')]
    procedure GetFixed()
    begin
    end;

    /// <summary>
    /// SetQuantityEditable.
    /// </summary>
    /// <param name="Editable_P">Boolean.</param>
    [Obsolete('#32685 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetQuantityEditable(Editable_P: Boolean)
    begin
#pragma warning disable AA0206
        Editable001_G := Editable_P;    //"PlanMengeUmsatzEntw%
        Editable002_G := Editable_P;    //"Plan Menge Umsatz
        Editable003_G := Editable_P;    //"Plan Menge WE (Limit)
        Editable004_G := Editable_P;    //PlanMengeAnfangsbestand
        Editable005_G := Editable_P;    //"Plan Menge Endbestand
        Editable006_G := Editable_P;    //PlanMengeLageränderung
        Editable007_G := Editable_P;    //"PlanMengeEndbestand%
        Editable008_G := Editable_P;    //"Plan Menge DS-Bestand
#pragma warning restore AA0206
    end;

    /// <summary>
    /// SetSalesPriceEditable.
    /// </summary>
    /// <param name="Editable_P">Boolean.</param>
    [Obsolete('#32685 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetSalesPriceEditable(Editable_P: Boolean)
    begin
#pragma warning disable AA0206
        Editable009_G := Editable_P;    //"Plan d.VKP Umsatz
        Editable010_G := Editable_P;    //PlandVKPUmsatzmitPÄ
        Editable011_G := Editable_P;    //"Plan d.VKP WE (Limit)
        Editable012_G := Editable_P;    //PlandVKPAnfangsbestand
        Editable013_G := Editable_P;    //"Plan d.VKP Endbestand
#pragma warning restore AA0206
    end;

    /// <summary>
    /// SetUnitPriceEditable.
    /// </summary>
    /// <param name="Editable_P">Boolean.</param>
    [Obsolete('#32685 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetUnitPriceEditable(Editable_P: Boolean)
    begin
#pragma warning disable AA0206
        Editable014_G := Editable_P;    //PlandEKPAnfangsbestand
        Editable015_G := Editable_P;    //"Plan d.EKP Endbestand
        Editable016_G := Editable_P;    //"Plan d.EKP WE (Limit)
        Editable017_G := Editable_P;    //"Plan d.EKP Umsatz
#pragma warning restore AA0206
    end;

    /// <summary>
    /// SetSalesValueEditable.
    /// </summary>
    /// <param name="Editable_P">Boolean.</param>
    [Obsolete('#32685 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetSalesValueEditable(Editable_P: Boolean)
    begin
#pragma warning disable AA0206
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
#pragma warning restore AA0206
    end;

    /// <summary>
    /// SetCostValueEditable.
    /// </summary>
    /// <param name="Editable_P">Boolean.</param>
    [Obsolete('#32685 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetCostValueEditable(Editable_P: Boolean)
    begin
#pragma warning disable AA0206
        Editable029_G := Editable_P;    //"Plan EK Anfangsbestand
        Editable030_G := Editable_P;    //"Plan EK Endbestand
        Editable031_G := Editable_P;    //"Plan EK Lageränderung
        Editable032_G := Editable_P;    //"Plan EK WE (Limit)
        Editable033_G := Editable_P;    //"Plan EK Umsatz
        Editable034_G := Editable_P;    //"Plan EK Umsatz Entw. %
        Editable035_G := Editable_P;    //"Plan EK DS-Bestand
#pragma warning restore AA0206
    end;

    /// <summary>
    /// SetMarginEditable.
    /// </summary>
    /// <param name="Editable_P">Boolean.</param>
    [Obsolete('#32685 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetMarginEditable(Editable_P: Boolean)
    begin
#pragma warning disable AA0206
        Editable036_G := Editable_P;    //"Plan Sp% Umsatz mit PÄ
        Editable037_G := Editable_P;    //"Plan Sp% Umsatz
        Editable038_G := Editable_P;    //"PlanSp%Anfangsbestand
        Editable039_G := Editable_P;    //"Plan Sp% WE (Limit)
        Editable040_G := Editable_P;    //"Plan Sp% Endbestand
        Editable041_G := Editable_P;    //"PlanSp%UmsatzVorgabe
        Editable042_G := Editable_P;    //"Plan Sp% Umsatz Abw.
#pragma warning restore AA0206
    end;

    /// <summary>
    /// SetRefCaptions.
    /// </summary>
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

    /// <summary>
    /// ChangeDateLevel.
    /// </summary>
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

        SetfilterValues();
        GetfilterValues();
        GetIndexText();
        UpdateFiltertext();
        UpdateLeveltext();
        UpdateLines();

        CurrPage.Update(false);
    end;

    /// <summary>
    /// ChangeLayout.
    /// </summary>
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

    /// <summary>
    /// UpdateLineColour.
    /// </summary>
    procedure UpdateLineColour()
    begin
        //### Umschalten zwischen rot und blau, wenn Zeile geändert wurde:
        if Rec.Changed then
            LineChangedStyle_G := 'Attention'
        else
            LineChangedStyle_G := 'StandardAccent';
    end;

    /// <summary>
    /// ShowDateColumns.
    /// </summary>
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

    /// <summary>
    /// SetLineFixed.
    /// </summary>
    procedure SetLineFixed()
    var
        PLFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### Fixierung einzelner Zeilen
        PLFunctions_LC.SetLinesFixed(Rec);
        CurrPage.Update(false);
    end;

    /// <summary>
    /// CheckValidateActualLine.
    /// </summary>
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

    /// <summary>
    /// UpdateOTB.
    /// </summary>
    procedure UpdateOTB()
    begin

    end;

    /// <summary>
    /// CalcPlanningValues.
    /// </summary>
    procedure CalcPlanningValues()
    begin

    end;
}

