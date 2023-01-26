/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
page 5138653 "BET FN Planning View"
{
    // BEDAV ASH 141103 : nach Top-Down Verteilungsart aktualisieren (VJ --> Plan)
    // BEDAV ASH 160107 : Umsatzanteile % (Plan/VJ)
    // BEDAV ASH 160122 : Zeileninfofeld

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning View';
    CardPageID = "BET FN Planning View Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    ShowFilter = false;
    SourceTable = "BET FN Planning View";
    SourceTableView = SORTING("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);

    layout
    {
        area(content)
        {
            group(Control5079203)
            {
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Rows;
                ShowCaption = false;
                field("Level Text"; LevelText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Level Text.';
                    Caption = 'Level:';
                    Editable = false;
                    Width = 1200;
                }
                field("Filter Text"; FilterText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter Text.';
                    AssistEdit = false;
                    Caption = 'Filters:';
                    Editable = false;
                    Width = 5000;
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
                field("Distribution Type"; DistributionType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Type.';
                    Caption = 'Verteilung nach';
                    OptionCaption = 'Reference Values,Planning Values,Equal,Percent';

                    trigger OnValidate()
                    begin
                        PlanDoc_GT.Get(PlanDoc_GT."No.");
                        PlanDoc_GT."Distribution Type" := DistributionType_G;
                        PlanDoc_GT.Modify();
                    end;
                }
            }
            grid(LineInfo)
            {
                Caption = 'Line information';
                Visible = false;
                field(LineInformation; LineInformation_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the LineInformation.';
                    Caption = 'Line information';
                    Editable = false;
                    Visible = false;
                }
            }
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Fixed"; Rec.Fixed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fixed.';

                    trigger OnValidate()
                    begin
                        SetLineFixed();
                    end;
                }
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
                field("Ref. Sales Amount"; Rec."Ref. Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Amount.';
                    Caption = 'Sales Prev. Year';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible042_G;
                }
                field("Ref. Sales Percentage"; Rec."Ref. Sales Percentage")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Percentage.';
                    Caption = 'Ref. Sales Percentage';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible083_G;
                }
                field("Ref. Calc. Sales %"; Rec."Ref. Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Sales %.';
                    Caption = 'Calc. Prev. Year %';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible075_G;
                }
                field("Ref. Cost of Sales"; Rec."Ref. Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost of Sales.';
                    Caption = 'Purchase Previous Year';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible059_G;
                }
                field("Plan Sales Amount"; Rec."Plan Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable027_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible003_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Plan Sales Percentage"; Rec."Plan Sales Percentage")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Percentage.';
                    Caption = 'Plan Sales Percentage';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable027_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible084_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Plan Calc. Sales %"; Rec."Plan Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales %.';
                    Caption = 'Calc. Plan %';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable037_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible037_G;
                }
                field("Plan Cost of Sales"; Rec."Plan Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable033_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible021_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Plan Sal. Am. Difference %"; Rec."Plan Sal. Am. Difference %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. Difference %.';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable025_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible082_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Sal. Am. incl. Discount"; Rec."Ref. Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sal. Am. incl. Discount.';
                    CaptionClass = CaptionArray_G[3];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible043_G;
                }
                field("Plan Sal. Am. incl. Discount"; Rec."Plan Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. incl. Discount.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable026_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible004_G;
                }
                field("Ref. Sales Discount"; Rec."Ref. Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Discount.';
                    CaptionClass = CaptionArray_G[4];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible044_G;
                }
                field("Plan Sales Discount"; Rec."Plan Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable023_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible005_G;
                }
                field("Ref. Sales Discount %"; Rec."Ref. Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Discount %.';
                    CaptionClass = CaptionArray_G[5];
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible045_G;
                }
                field("Plan Sales Discount %"; Rec."Plan Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount %.';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable024_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible006_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Sales Init. Inv."; Rec."Ref. Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Init. Inv.';
                    CaptionClass = CaptionArray_G[6];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible046_G;
                }
                field("Plan Sales Init. Inv."; Rec."Plan Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable020_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible007_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Sales Closing Inv."; Rec."Ref. Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Closing Inv.';
                    CaptionClass = CaptionArray_G[7];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible047_G;
                }
                field("Plan Sales Closing Inv."; Rec."Plan Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable019_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible008_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Sales Inv. Change"; Rec."Ref. Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Inv. Change.';
                    CaptionClass = CaptionArray_G[8];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible048_G;
                }
                field("Plan Sales Inv. Change"; Rec."Plan Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable018_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible009_G;
                }
                field("Ref. Gross Sales Pr. Reduction"; Rec."Ref. Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Gross Sales Pr. Reduction.';
                    CaptionClass = CaptionArray_G[9];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible049_G;
                }
                field("Plan Gross Sales Pr. Reduction"; Rec."Plan Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable021_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible010_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Sales Am. Purchase"; Rec."Ref. Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Am. Purchase.';
                    CaptionClass = CaptionArray_G[11];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible050_G;
                }
                field("Plan Sales Am. Purchase"; Rec."Plan Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable022_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible011_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Sales Avg. Inv."; Rec."Ref. Sales Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Avg. Inv.';
                    CaptionClass = CaptionArray_G[12];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible051_G;
                }
                field("Plan Sales Avg. Inv."; Rec."Plan Sales Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable028_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible012_G;
                }
                field("Ref. Qty. Sale"; Rec."Ref. Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Sale.';
                    CaptionClass = CaptionArray_G[13];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible052_G;
                }
                field("Plan Qty. Sale"; Rec."Plan Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable002_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible013_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Plan Qty. Sale Diff. %"; Rec."Plan Qty. Sale Diff. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale Diff. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable001_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible014_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Qty. Init. Inv."; Rec."Ref. Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Init. Inv.';
                    CaptionClass = CaptionArray_G[15];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible053_G;
                }
                field("Plan Qty. Init. Inv."; Rec."Plan Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable004_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible015_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Qty. Closing Inv."; Rec."Ref. Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv.';
                    CaptionClass = CaptionArray_G[16];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible054_G;
                }
                field("Plan Qty. Closing Inv."; Rec."Plan Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable005_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible016_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Qty. Inv. Change"; Rec."Ref. Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Inv. Change.';
                    CaptionClass = CaptionArray_G[17];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible055_G;
                }
                field("Plan Qty. Inv. Change"; Rec."Plan Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable006_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible017_G;
                }
                field("Ref. Qty. Closing Inv. %"; Rec."Ref. Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv. %.';
                    CaptionClass = CaptionArray_G[18];
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible056_G;
                }
                field("Plan Qty. Closing Inv. %"; Rec."Plan Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv. %.';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable007_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible018_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Qty. Purchase"; Rec."Ref. Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Purchase.';
                    CaptionClass = CaptionArray_G[19];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible057_G;
                }
                field("Plan Qty. Purchase"; Rec."Plan Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable003_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible019_G;
                }
                field("Ref. Qty. Avg. Inv."; Rec."Ref. Qty. Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Avg. Inv.';
                    CaptionClass = CaptionArray_G[20];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible058_G;
                }
                field("Plan Qty. Avg. Inv."; Rec."Plan Qty. Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable008_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible020_G;
                }
                field("Plan Cost of Sales %"; Rec."Plan Cost of Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales %.';
                    DecimalPlaces = 1 : 1;
                    Editable = Editable034_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible002_G;
                }
                field("Ref. Cost Init. Inv."; Rec."Ref. Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Init. Inv.';
                    CaptionClass = CaptionArray_G[23];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible060_G;
                }
                field("Plan Cost Init. Inv."; Rec."Plan Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable029_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible022_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Cost Closing Inv."; Rec."Ref. Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Closing Inv.';
                    CaptionClass = CaptionArray_G[24];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible061_G;
                }
                field("Plan Cost Closing Inv."; Rec."Plan Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable030_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible023_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Cost Inv. Change"; Rec."Ref. Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Inv. Change.';
                    CaptionClass = CaptionArray_G[25];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible062_G;
                }
                field("Plan Cost Inv. Change"; Rec."Plan Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Inv. Change.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable031_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible024_G;
                }
                field("Ref. Cost Am. Purchase"; Rec."Ref. Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Am. Purchase.';
                    CaptionClass = CaptionArray_G[26];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible063_G;
                }
                field("Plan Cost Am. Purchase"; Rec."Plan Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable032_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible025_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                        UpdateLineColour();
                    end;
                }
                field("Ref. Cost Avg. Inv."; Rec."Ref. Cost Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Avg. Inv.';
                    CaptionClass = CaptionArray_G[27];
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = Visible064_G;
                }
                field("Plan Cost Avg. Inv."; Rec."Plan Cost Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Avg. Inv.';
                    DecimalPlaces = 0 : 0;
                    Editable = Editable035_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible026_G;
                }
                field("Ref. S.Price Sales"; Rec."Ref. S.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Sales.';
                    CaptionClass = CaptionArray_G[28];
                    DecimalPlaces = 2 : 2;
                    Editable = false;
                    Visible = Visible065_G;
                }
                field("Plan S.Price Sales"; Rec."Plan S.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Sales.';
                    Editable = Editable009_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible027_G;
                }
                field("Ref. S.Price incl. Discount"; Rec."Ref. S.Price incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price incl. Discount.';
                    CaptionClass = CaptionArray_G[29];
                    Editable = false;
                    Visible = Visible066_G;
                }
                field("Plan S.Price incl. Discount"; Rec."Plan S.Price incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price incl. Discount.';
                    Editable = Editable010_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible028_G;
                }
                field("Ref. S.Price Purchase"; Rec."Ref. S.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Purchase.';
                    CaptionClass = CaptionArray_G[30];
                    Editable = false;
                    Visible = Visible067_G;
                }
                field("Plan S.Price Purchase"; Rec."Plan S.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Purchase.';
                    Editable = Editable011_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible029_G;
                }
                field("Ref. S.Price Init. Inv."; Rec."Ref. S.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Init. Inv.';
                    CaptionClass = CaptionArray_G[31];
                    Editable = false;
                    Visible = Visible068_G;
                }
                field("Plan S.Price Init. Inv."; Rec."Plan S.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Init. Inv.';
                    Editable = Editable012_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible030_G;
                }
                field("Ref. S.Price Closing Inv."; Rec."Ref. S.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Closing Inv.';
                    CaptionClass = CaptionArray_G[32];
                    Editable = false;
                    Visible = Visible069_G;
                }
                field("Plan S.Price Closing Inv."; Rec."Plan S.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Closing Inv.';
                    Editable = Editable013_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible031_G;
                }
                field("Ref. P.Price Sales"; Rec."Ref. P.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Sales.';
                    CaptionClass = CaptionArray_G[33];
                    Editable = false;
                    Visible = Visible070_G;
                }
                field("Plan P.Price Sales"; Rec."Plan P.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Sales.';
                    Editable = Editable017_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible032_G;
                }
                field("Ref. P.Price Purchase"; Rec."Ref. P.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Purchase.';
                    CaptionClass = CaptionArray_G[34];
                    Editable = false;
                    Visible = Visible071_G;
                }
                field("Plan P.Price Purchase"; Rec."Plan P.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Purchase.';
                    Editable = Editable016_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible033_G;
                }
                field("Ref. P.Price Init. Inv."; Rec."Ref. P.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Init. Inv.';
                    CaptionClass = CaptionArray_G[35];
                    Editable = false;
                    Visible = Visible072_G;
                }
                field("Plan P.Price Init. Inv."; Rec."Plan P.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Init. Inv.';
                    Editable = Editable014_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible034_G;
                }
                field("Ref. P.Price Closing Inv."; Rec."Ref. P.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Closing Inv.';
                    CaptionClass = CaptionArray_G[36];
                    Editable = false;
                    Visible = Visible073_G;
                }
                field("Plan P.Price Closing Inv."; Rec."Plan P.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Closing Inv.';
                    Editable = Editable015_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible035_G;
                }
                field("Ref. Inv. Turnover"; Rec."Ref. Inv. Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Inv. Turnover.';
                    CaptionClass = CaptionArray_G[37];
                    Editable = false;
                    Visible = Visible074_G;
                }
                field("Plan Inv. Turnover"; Rec."Plan Inv. Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Inv. Turnover.';
                    Visible = Visible036_G;
                }
                field("Ref. Calc. Sales incl. Disc. %"; Rec."Ref. Calc. Sales incl. Disc. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Sales incl. Disc. %.';
                    CaptionClass = CaptionArray_G[39];
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible076_G;
                }
                field("Plan Calc. Sales incl. Disc. %"; Rec."Plan Calc. Sales incl. Disc. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales incl. Disc. %.';
                    DecimalPlaces = 0 : 2;
                    Editable = Editable036_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible038_G;
                }
                field("Ref. Calc. Purchase %"; Rec."Ref. Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Purchase %.';
                    CaptionClass = CaptionArray_G[40];
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible077_G;
                }
                field("Plan Calc. Purchase %"; Rec."Plan Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Purchase %.';
                    DecimalPlaces = 0 : 2;
                    Editable = Editable039_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible039_G;
                }
                field("Ref. Calc. Init. Inv. %"; Rec."Ref. Calc. Init. Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Init. Inv. %.';
                    CaptionClass = CaptionArray_G[41];
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible078_G;
                }
                field("Plan Calc. Init. Inv. %"; Rec."Plan Calc. Init. Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Init. Inv. %.';
                    DecimalPlaces = 0 : 2;
                    Editable = Editable038_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible040_G;
                }
                field("Ref. Calc. Closing Inv. %"; Rec."Ref. Calc. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Closing Inv. %.';
                    CaptionClass = CaptionArray_G[42];
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    Visible = Visible079_G;
                }
                field("Plan Calc. Closing Inv. %"; Rec."Plan Calc. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Closing Inv. %.';
                    DecimalPlaces = 0 : 2;
                    Editable = Editable040_G;
                    StyleExpr = LineChangedStyle_G;
                    Visible = Visible041_G;
                }
            }
            group(Total)
            {
                Caption = 'Total';
                part(TotalSubform; "BET FN Planning View Subpage")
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
        area(navigation)
        {
            group(PlanMenu)
            {
                Caption = 'Planning';
                action(ShowCard)
                {
                    ApplicationArea = All;
                    Caption = 'Card';
                    Tooltip = 'Card';
                    Image = EditLines;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    begin
                        Page.Run(Page::"BET FN Planning View Card", Rec);
                    end;
                }
            }
        }
        area(processing)
        {
            action(LevelUp)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Show Date Level';
                Tooltip = 'Show Date Level';
                Enabled = DocHasDateLevel_G;
                Image = Calendar;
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

                trigger OnAction()
                begin
                    QuickAccessFilter(1);
                end;
            }
            action(DefaultSorting)
            {
                ApplicationArea = All;
                Caption = 'Standardsortierung';
                Tooltip = 'Standardsortierung';
                Image = SetPriorities;

                trigger OnAction()
                begin
                    SetDefaultSorting();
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
                action(CopyValuesInDocument)
                {
                    ApplicationArea = All;
                    Caption = 'Copy planning values';
                    Tooltip = 'Copy planning values';
                    Image = CopyBudget;

                    trigger OnAction()
                    begin
                        CopyPlanningValuesWithinDocument();
                    end;
                }
                action(ImportPlanningValuesFromDoc)
                {
                    ApplicationArea = All;
                    Caption = 'Import Planning Values from Document ...';
                    Tooltip = 'Import Planning Values from Document ...';
                    Enabled = false;
                    Image = Import;
                    ShortCutKey = 'Ctrl+B';

                    trigger OnAction()
                    begin
                        ImportPlanningValues();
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
                actionref(DefaultSorting_Promoted; DefaultSorting)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        xRec := Rec;

        PlanFunctions_LC.GetDescriptionArray(Rec, PlanDoc_GT, DescrArray_G, DescrOptions_G, LineInformation_G);

        SetRefCaptions();   //### Vgl.-Captions anpassen
        ShowDim();
        CalculateSummary(Rec);

        GetFixed();
    end;

    trigger OnAfterGetRecord()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### BEDAV ASH 160122...
        PlanFunctions_LC.GetDescriptionArray(Rec, PlanDoc_GT, DescrArray_G, DescrOptions_G, LineInformation_G);
        if LineInfoVisible_G and (LineInformation_G <> '') then
            CurrPage.Caption(BaseCaption_G + ' +++ ' + LineInformation_G)
        else
            CurrPage.Caption(BaseCaption_G);
        //### ...BEDAV ASH 160122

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
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanSetup_LT.Get();

        PlanFunctions_LC.InitPlanningStatistic();
        LockFilters();  //### die übergebenen Filter auf Filterebene 2 heben

        //### bei Belegart Kontrolle das Umschalten der Vgl.-Zeile ausschalten
        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        DistributionType_G := PlanDoc_LT."Distribution Type";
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

        //### BEDAV ASH 160122...
        LineInfoVisible_G := PlanSetup_LT."Show Line Information";
        BaseCaption_G := CurrPage.Caption();
        //### ...BEDAV ASH 160122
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
        DistributionType_G: Option RefValues,PlanValues;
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
        [InDataSet]
        Visible039_G: Boolean;
        [InDataSet]
        Visible040_G: Boolean;
        [InDataSet]
        Visible041_G: Boolean;
        [InDataSet]
        Visible042_G: Boolean;
        [InDataSet]
        Visible043_G: Boolean;
        [InDataSet]
        Visible044_G: Boolean;
        [InDataSet]
        Visible045_G: Boolean;
        [InDataSet]
        Visible046_G: Boolean;
        [InDataSet]
        Visible047_G: Boolean;
        [InDataSet]
        Visible048_G: Boolean;
        [InDataSet]
        Visible049_G: Boolean;
        [InDataSet]
        Visible050_G: Boolean;
        [InDataSet]
        Visible051_G: Boolean;
        [InDataSet]
        Visible052_G: Boolean;
        [InDataSet]
        Visible053_G: Boolean;
        [InDataSet]
        Visible054_G: Boolean;
        [InDataSet]
        Visible055_G: Boolean;
        [InDataSet]
        Visible056_G: Boolean;
        [InDataSet]
        Visible057_G: Boolean;
        [InDataSet]
        Visible058_G: Boolean;
        [InDataSet]
        Visible059_G: Boolean;
        [InDataSet]
        Visible060_G: Boolean;
        [InDataSet]
        Visible061_G: Boolean;
        [InDataSet]
        Visible062_G: Boolean;
        [InDataSet]
        Visible063_G: Boolean;
        [InDataSet]
        Visible064_G: Boolean;
        [InDataSet]
        Visible065_G: Boolean;
        [InDataSet]
        Visible066_G: Boolean;
        [InDataSet]
        Visible067_G: Boolean;
        [InDataSet]
        Visible068_G: Boolean;
        [InDataSet]
        Visible069_G: Boolean;
        [InDataSet]
        Visible070_G: Boolean;
        [InDataSet]
        Visible071_G: Boolean;
        [InDataSet]
        Visible072_G: Boolean;
        [InDataSet]
        Visible073_G: Boolean;
        [InDataSet]
        Visible074_G: Boolean;
        [InDataSet]
        Visible075_G: Boolean;
        [InDataSet]
        Visible076_G: Boolean;
        [InDataSet]
        Visible077_G: Boolean;
        [InDataSet]
        Visible078_G: Boolean;
        [InDataSet]
        Visible079_G: Boolean;
        Visible082_G: Boolean;
        Visible083_G: Boolean;
        Visible084_G: Boolean;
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
        LineInfoVisible_G: Boolean;
        BaseCaption_G: Text;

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

        Visible001_G := false;    //"Vgl. VK Umsatz Entw. %Visible" := false;
        Visible002_G := false;

        if not PlanDoc_LT."Use Global Layout" then begin
            Visible003_G := PlanDocLevel_PT."Plan Sales Amount";
            Visible004_G := PlanDocLevel_PT."Plan Sal. Am. incl. Discount";
            Visible005_G := PlanDocLevel_PT."Plan Sales Discount";
            Visible006_G := PlanDocLevel_PT."Plan Sales Discount %";
            Visible007_G := PlanDocLevel_PT."Plan Sales Init. Inv.";
            Visible008_G := PlanDocLevel_PT."Plan Sales Closing Inv.";
            Visible009_G := PlanDocLevel_PT."Plan Sales Inv. Change";
            Visible010_G := PlanDocLevel_PT."Plan Gross Sales Pr. Reduction";
            Visible011_G := PlanDocLevel_PT."Plan Sales Am. Purchase";
            Visible012_G := PlanDocLevel_PT."Plan Sales Avg. Inv.";
            Visible013_G := PlanDocLevel_PT."Plan Qty. Sale";
            Visible014_G := PlanDocLevel_PT."Plan Qty. Sale Diff. %";
            Visible015_G := PlanDocLevel_PT."Plan Qty. Init. Inv.";
            Visible016_G := PlanDocLevel_PT."Plan Qty. Closing Inv.";
            Visible017_G := PlanDocLevel_PT."Plan Qty. Inv. Change";
            Visible018_G := PlanDocLevel_PT."Plan Qty. Closing Inv. %";
            Visible019_G := PlanDocLevel_PT."Plan Qty. Purchase";
            Visible020_G := PlanDocLevel_PT."Plan Qty. Avg. Inv.";
            Visible021_G := PlanDocLevel_PT."Plan Cost of Sales";
            Visible022_G := PlanDocLevel_PT."Plan Cost Init. Inv.";
            Visible023_G := PlanDocLevel_PT."Plan Cost Closing Inv.";
            Visible024_G := PlanDocLevel_PT."Plan Cost Inv. Change";
            Visible025_G := PlanDocLevel_PT."Plan Cost Am. Purchase";
            Visible026_G := PlanDocLevel_PT."Plan Cost Avg. Inv.";
            Visible027_G := PlanDocLevel_PT."Plan S.Price Sales";
            Visible028_G := PlanDocLevel_PT."Plan S.Price incl. Discount";
            Visible029_G := PlanDocLevel_PT."Plan S.Price Purchase";
            Visible030_G := PlanDocLevel_PT."Plan S.Price Init. Inv.";
            Visible031_G := PlanDocLevel_PT."Plan S.Price Closing Inv.";
            Visible032_G := PlanDocLevel_PT."Plan P.Price Sales";
            Visible033_G := PlanDocLevel_PT."Plan P.Price Purchase";
            Visible034_G := PlanDocLevel_PT."Plan P.Price Init. Inv.";
            Visible035_G := PlanDocLevel_PT."Plan P.Price Closing Inv.";
            Visible036_G := PlanDocLevel_PT."Plan Inv. Turnover";
            Visible037_G := PlanDocLevel_PT."Plan Calc. Sales %";
            Visible038_G := PlanDocLevel_PT."Plan Calc. Sales incl. Disc. %";
            Visible039_G := PlanDocLevel_PT."Plan Calc. Purchase %";
            Visible040_G := PlanDocLevel_PT."Plan Calc. Init. Inv. %";
            Visible041_G := PlanDocLevel_PT."Plan Calc. Closing Inv. %";
            Visible042_G := PlanDocLevel_PT."Ref. Sales Amount";
            Visible043_G := PlanDocLevel_PT."Ref. Sal. Am. incl. Discount";
            Visible044_G := PlanDocLevel_PT."Ref. Sales Discount";
            Visible045_G := PlanDocLevel_PT."Ref. Sales Discount %";
            Visible046_G := PlanDocLevel_PT."Ref. Sales Init. Inv.";
            Visible047_G := PlanDocLevel_PT."Ref. Sales Closing Inv.";
            Visible048_G := PlanDocLevel_PT."Ref. Sales Inv. Change";
            Visible049_G := PlanDocLevel_PT."Ref. Gross Sales Pr. Reduction";
            Visible050_G := PlanDocLevel_PT."Ref. Sales Am. Purchase";
            Visible051_G := PlanDocLevel_PT."Ref. Sales Avg. Inv.";
            Visible052_G := PlanDocLevel_PT."Ref. Qty. Sale";
            Visible053_G := PlanDocLevel_PT."Ref. Qty. Init. Inv.";
            Visible054_G := PlanDocLevel_PT."Ref. Qty. Closing Inv.";
            Visible055_G := PlanDocLevel_PT."Ref. Qty. Inv. Change";
            Visible056_G := PlanDocLevel_PT."Ref. Qty. Closing Inv. %";
            Visible057_G := PlanDocLevel_PT."Ref. Qty. Purchase";
            Visible058_G := PlanDocLevel_PT."Ref. Qty. Avg. Inv.";
            Visible059_G := PlanDocLevel_PT."Ref. Cost of Sales";
            Visible060_G := PlanDocLevel_PT."Ref. Cost Init. Inv.";
            Visible061_G := PlanDocLevel_PT."Ref. Cost Closing Inv.";
            Visible062_G := PlanDocLevel_PT."Ref. Cost Inv. Change";
            Visible063_G := PlanDocLevel_PT."Ref. Cost Val. Purchase";
            Visible064_G := PlanDocLevel_PT."Ref. Cost Avg. Inv.";
            Visible065_G := PlanDocLevel_PT."Ref. S.Price Sales";
            Visible066_G := PlanDocLevel_PT."Ref. S.Price incl. Discount";
            Visible067_G := PlanDocLevel_PT."Ref. S.Price Purchase";
            Visible068_G := PlanDocLevel_PT."Ref. S.Price Init. Inv.";
            Visible069_G := PlanDocLevel_PT."Ref. S.Price Closing Inv.";
            Visible070_G := PlanDocLevel_PT."Ref. P.Price Sales";
            Visible071_G := PlanDocLevel_PT."Ref. P.Price Purchase";
            Visible072_G := PlanDocLevel_PT."Ref. P.Price Init. Inv.";
            Visible073_G := PlanDocLevel_PT."Ref. P.Price Closing Inv.";
            Visible074_G := PlanDocLevel_PT."Ref. Inv. Turnover";
            Visible075_G := PlanDocLevel_PT."Ref. Calc. Sales %";
            Visible076_G := PlanDocLevel_PT."Ref. Calc. Sales incl. Disc. %";
            Visible077_G := PlanDocLevel_PT."Ref. Calc. Purchase %";
            Visible078_G := PlanDocLevel_PT."Ref. Calc. Init. Inv. %";
            Visible079_G := PlanDocLevel_PT."Ref. Calc. Closing Inv. %";
            //Visible080_G := PlanDocLevel_PT."Plan Calc. Sales Target %";
            //Visible081_G := PlanDocLevel_PT."Plan Calc. Sales Diff. %";
            Visible082_G := PlanDocLevel_PT."Plan Sal. Am. Difference %";

            //### BEDAV ASH 160107...
            Visible083_G := PlanDocLevel_PT."Ref. Sales Percentage" and PlanDoc_LT."Auto Filter On Level Changing";
            Visible084_G := PlanDocLevel_PT."Plan Sales Percentage" and PlanDoc_LT."Auto Filter On Level Changing";
            //### ...BEDAV ASH 160107
        end else begin
            Visible003_G := PlanDoc_LT."Plan Sales Amount";
            Visible004_G := PlanDoc_LT."Plan Sal. Am. incl. Discount";
            Visible005_G := PlanDoc_LT."Plan Sales Discount";
            Visible006_G := PlanDoc_LT."Plan Sales Discount %";
            Visible007_G := PlanDoc_LT."Plan Sales Init. Inv.";
            Visible008_G := PlanDoc_LT."Plan Sales Closing Inv.";
            Visible009_G := PlanDoc_LT."Plan Sales Inv. Change";
            Visible010_G := PlanDoc_LT."Plan Gross Sales Pr. Reduction";
            Visible011_G := PlanDoc_LT."Plan Sales Am. Purchase";
            Visible012_G := PlanDoc_LT."Plan Sales Avg. Inv.";
            Visible013_G := PlanDoc_LT."Plan Qty. Sale";
            Visible014_G := PlanDoc_LT."Plan Qty. Sale Diff. %";
            Visible015_G := PlanDoc_LT."Plan Qty. Init. Inv.";
            Visible016_G := PlanDoc_LT."Plan Qty. Closing Inv.";
            Visible017_G := PlanDoc_LT."Plan Qty. Inv. Change";
            Visible018_G := PlanDoc_LT."Plan Qty. Closing Inv. %";
            Visible019_G := PlanDoc_LT."Plan Qty. Purchase";
            Visible020_G := PlanDoc_LT."Plan Qty. Avg. Inv.";
            Visible021_G := PlanDoc_LT."Plan Cost of Sales";
            Visible022_G := PlanDoc_LT."Plan Cost Init. Inv.";
            Visible023_G := PlanDoc_LT."Plan Cost Closing Inv.";
            Visible024_G := PlanDoc_LT."Plan Cost Inv. Change";
            Visible025_G := PlanDoc_LT."Plan Cost Am. Purchase";
            Visible026_G := PlanDoc_LT."Plan Cost Avg. Inv.";
            Visible027_G := PlanDoc_LT."Plan S.Price Sales";
            Visible028_G := PlanDoc_LT."Plan S.Price incl. Discount";
            Visible029_G := PlanDoc_LT."Plan S.Price Purchase";
            Visible030_G := PlanDoc_LT."Plan S.Price Init. Inv.";
            Visible031_G := PlanDoc_LT."Plan S.Price Closing Inv.";
            Visible032_G := PlanDoc_LT."Plan P.Price Sales";
            Visible033_G := PlanDoc_LT."Plan P.Price Purchase";
            Visible034_G := PlanDoc_LT."Plan P.Price Init. Inv.";
            Visible035_G := PlanDoc_LT."Plan P.Price Closing Inv.";
            Visible036_G := PlanDoc_LT."Plan Inv. Turnover";
            Visible037_G := PlanDoc_LT."Plan Calc. Sales %";
            Visible038_G := PlanDoc_LT."Plan Calc. Sales incl. Disc. %";
            Visible039_G := PlanDoc_LT."Plan Calc. Purchase %";
            Visible040_G := PlanDoc_LT."Plan Calc. Init. Inv. %";
            Visible041_G := PlanDoc_LT."Plan Calc. Closing Inv. %";
            Visible042_G := PlanDoc_LT."Ref. Sales Amount";
            Visible043_G := PlanDoc_LT."Ref. Sal. Am. incl. Discount";
            Visible044_G := PlanDoc_LT."Ref. Sal. Am. Discount";
            Visible045_G := PlanDoc_LT."Ref. Sal. Am. Discount %";
            Visible046_G := PlanDoc_LT."Ref. Sales Init. Inv.";
            Visible047_G := PlanDoc_LT."Ref. Sales Closing Inv.";
            Visible048_G := PlanDoc_LT."Ref. Sales Inv. Change";
            Visible049_G := PlanDoc_LT."Ref. Gross Sales Pr. Reduction";
            Visible050_G := PlanDoc_LT."Ref. Sales Am. Purchase";
            Visible051_G := PlanDoc_LT."Ref. Sales Avg. Inv.";
            Visible052_G := PlanDoc_LT."Ref. Qty. Sale";
            Visible053_G := PlanDoc_LT."Ref. Qty. Init. Inv.";
            Visible054_G := PlanDoc_LT."Ref. Qty. Closing Inv.";
            Visible055_G := PlanDoc_LT."Ref. Qty. Inv. Change";
            Visible056_G := PlanDoc_LT."Ref. Qty. Closing Inv. %";
            Visible057_G := PlanDoc_LT."Ref. Qty. Purchase";
            Visible058_G := PlanDoc_LT."Ref. Qty. Avg. Inv.";
            Visible059_G := PlanDoc_LT."Ref. Cost of Sales";
            Visible060_G := PlanDoc_LT."Ref. Cost Init. Inv.";
            Visible061_G := PlanDoc_LT."Ref. Cost Closing Inv.";
            Visible062_G := PlanDoc_LT."Ref. Cost Inv. Change";
            Visible063_G := PlanDoc_LT."Ref. Cost Am. Purchase";
            Visible064_G := PlanDoc_LT."Ref. Cost Avg. Inv.";
            Visible065_G := PlanDoc_LT."Ref. S.Price Sales";
            Visible066_G := PlanDoc_LT."Ref. S.Price incl. Discount";
            Visible067_G := PlanDoc_LT."Ref. S.Price Purchase";
            Visible068_G := PlanDoc_LT."Ref. S.Price Init. Inv.";
            Visible069_G := PlanDoc_LT."Ref. S.Price Closing Inv.";
            Visible070_G := PlanDoc_LT."Ref. P.Price Sales";
            Visible071_G := PlanDoc_LT."Ref. P.Price Purchase";
            Visible072_G := PlanDoc_LT."Ref. P.Price Init. Inv.";
            Visible073_G := PlanDoc_LT."Ref. P.Price Closing Inv.";
            Visible074_G := PlanDoc_LT."Ref. Inv. Turnover";
            Visible075_G := PlanDoc_LT."Ref. Calc. Sales %";
            Visible076_G := PlanDoc_LT."Ref. Calc. Sales incl. Disc. %";
            Visible077_G := PlanDoc_LT."Ref. Calc. Purchase %";
            Visible078_G := PlanDoc_LT."Ref. Calc. Init. Inv. %";
            Visible079_G := PlanDoc_LT."Ref. Calc. Closing Inv. %";
            //Visible080_G := PlanDoc_LT."Plan Calc. Sales Target %";
            //Visible081_G := PlanDoc_LT."Plan Calc. Sales Diff. %";
            Visible082_G := PlanDoc_LT."Plan Sal. Am. Difference %";

            //### BEDAV ASH 160107...
            Visible083_G := PlanDoc_LT."Ref. Sales Percentage" and PlanDoc_LT."Auto Filter On Level Changing";
            Visible084_G := PlanDoc_LT."Plan Sales Percentage" and PlanDoc_LT."Auto Filter On Level Changing";
            //### ...BEDAV ASH 160107
        end;

        //### Layout auf Summen-Subpage übertragen:
        CurrPage.TotalSubform.Page.SetLayout(PlanDocLevel_PT, PlanDoc_LT);
    end;

    procedure ShowDim()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.ShowDim(Rec."Planning Document No.", Rec."Planning Document Level", IndexCaption_G);
    end;

    procedure UpdateFiltertext()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.UpdateFilterText(FilterText_G, IndexTextArray_G, IndexFilterArray_G, Rec.FieldCaption(Date), DateFilter_G, DateFilterActivated_G);
    end;

    procedure UpdateLeveltext()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.UpdateLevelText(LevelText_G, IndexTextArray_G, DateFilterActivated_G, QuickAccess_G, Rec.FieldCaption(Date));
    end;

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

    procedure CheckLevelExist(Direction_P: Integer): Boolean
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        exit(PlanDocMgt_LC.CheckLevelExist(Rec, Direction_P));
    end;

    procedure SetfilterValues()
    begin
        PlanDocFilterMgmt_GC.SetFilterValues(IndexFilterArray_G,
                                             DateFilterActivated_G,
                                             DateFilter_G,
                                             QuickAccess_G);
    end;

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
            ShowDateColumns();
            CurrPage.Update(false);
        end;
        Rec.FilterGroup(0);

        //### noch Buttons aktualisieren, wenn Datumsebene aktiviert ist: auch auf Datum prüfen!!
        SetLevelButtons();
    end;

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

    procedure CalcTopDown()
    var
        PlanView_LT: Record "BET FN Planning View";
        CalcTopDown_LC: Codeunit "BET FN Calculate Top Down";
        CalculateTopDownQst: Label 'Calculate top-down?';
    begin
        if Confirm(CalculateTopDownQst, true) then begin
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
            UpdateDistributionType();   //### BEDAV ASH 141103
        end;
    end;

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

    procedure SetLevelButtons()
    var
        DateStatusOK_L: Boolean;
    begin
        //### Ebenen-Buttons aktualisieren
        /*
        if not CheckLevelExist(-1) then     //### gibt es eine Ebene weiter unten
          LevelDownEnable_G := FALSE
        else
          LevelDownEnable_G := true;
        
        if not CheckLevelExist(1) then      //### gibt es eine Ebene weiter oben
          LevelUpEnable_G := FALSE
        else
          LevelUpEnable_G := true;
        */

        //### wenn Datumsebene angezeigt wird, dann nur Button anzeigen, wenn keine automatische Filterung an ist:
        DateStatusOK_L := true;
        if PlanDoc_GT."Auto Filter On Level Changing" and DateFilterActivated_G then
            DateStatusOK_L := false;

        if not CheckLevelExist(-1) then     //### gibt es eine Ebene weiter unten
            LevelDownEnable_G := false
        else
            if DateStatusOK_L then
                LevelDownEnable_G := true
            else
                LevelDownEnable_G := false;

        //### gibt es eine Ebene weiter oben:
        if not CheckLevelExist(1) then
            LevelUpEnable_G := false
        else
            LevelUpEnable_G := true;

    end;

    procedure GetReferenceValues()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        CalcRefValue_LC: Codeunit "BET FN Reference Value Mgt";
        CalculateReferenceValuesQst: Label 'Calculate reference values?';
        DocumentAlreadyReleasedErr: Label 'Document is already released';
    begin
        if PlanDoc_LT.Get(Rec."Planning Document No.") then
            if PlanDoc_LT.Status <> PlanDoc_LT.Status::Open then
                Error(DocumentAlreadyReleasedErr)
            else
                if Confirm(CalculateReferenceValuesQst, false) then
                    CalcRefValue_LC.CalcReferenceValueCube(PlanDoc_LT);
    end;

    procedure SetFixed()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        //### Controls:
        SetQuantityEditable(true);
        SetUnitPriceEditable(true);
        SetSalesPriceEditable(true);
        SetSalesValueEditable(true);
        SetCostValueEditable(true);
        SetMarginEditable(true);

        Rec.FilterGroup(2);
        //Evaluate(DocNo_L, GetFilter("Planning Document No."));
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);
        //PlanDoc_LT.Get(DocNo_L);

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

    procedure GetFixed()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin

        SetSalesValueEditable(true);
        SetSalesPriceEditable(true);
        SetQuantityEditable(true);
        SetCostValueEditable(true);
        SetUnitPriceEditable(true);
        SetMarginEditable(true);

        Rec.FilterGroup(2);
        //Evaluate(DocNo_L, GetFilter("Planning Document No."));
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        Rec.FilterGroup(0);
        //PlanDoc_LT.Get(DocNo_L);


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

    procedure SetSalesPriceEditable(Editable_P: Boolean)
    begin
        Editable009_G := Editable_P;    //"Plan d.VKP Umsatz
        Editable010_G := Editable_P;    //PlandVKPUmsatzmitPÄ
        Editable011_G := Editable_P;    //"Plan d.VKP WE (Limit)
        Editable012_G := Editable_P;    //PlandVKPAnfangsbestand
        Editable013_G := Editable_P;    //"Plan d.VKP Endbestand
    end;

    procedure SetUnitPriceEditable(Editable_P: Boolean)
    begin
        Editable014_G := Editable_P;    //PlandEKPAnfangsbestand
        Editable015_G := Editable_P;    //"Plan d.EKP Endbestand
        Editable016_G := Editable_P;    //"Plan d.EKP WE (Limit)
        Editable017_G := Editable_P;    //"Plan d.EKP Umsatz
    end;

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

    procedure SetRefCaptions()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        PlanFunctions_LC.InitCaptionArrayRefValues(CaptionArray_G, PlanDoc_GT);
    end;

    procedure ImportPlanningValues()
    var
        ImportPlanningValuesQst: Label 'Import planning values ?\\ATTENTION: current planning values will be overwritten.';
    begin
        if not Confirm(ImportPlanningValuesQst, false) then
            exit;

        //### hier Importfunktion aufrufen:
        // ..... IMPORT .......

        UpdateLines();
        CurrPage.Update();
    end;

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

        SetLevelButtons();    //### BEDAV ASH 160229

        CurrPage.Update(false);
    end;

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

    procedure UpdateLineColour()
    begin
        //### Umschalten zwischen rot und blau, wenn Zeile geändert wurde:
        if Rec.Changed then
            LineChangedStyle_G := 'Attention'
        else
            LineChangedStyle_G := 'StandardAccent';
    end;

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

    procedure SetLineFixed()
    var
        PLFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        //### Fixierung einzelner Zeilen
        PLFunctions_LC.SetLinesFixed(Rec);
        CurrPage.Update(false);
    end;

    procedure CopyPlanningValuesWithinDocument()
    var
        TempPlanBuffer_LTT: Record "BET FN Planning Doc Lvl Buf" temporary;
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PLFunctions_LC: Codeunit "BET FN Planning Functions";
        IndexCode_L: Code[20];
        CopyPlanningValuesQst: Label 'Copy planning values?';
        CannotCopyValuesErr: Label 'Can not copy values at this planning level.';
    begin
        //### Kopieren von Planwerten innerhalb des Belegs (z.B. Filiale A auf Filiale B)
        if not Confirm(CopyPlanningValuesQst, false) then
            exit;

        //### temp. Buffertabelle für Auswahl:
        PLFunctions_LC.CreateTempBufferSelection(Rec, TempPlanBuffer_LTT);


        //### Gesamtebene oder nur 1 Bufferzeile --> Kopieren nicht möglich
        if TempPlanBuffer_LTT.Count() < 1 then
            Error(CannotCopyValuesErr);

        case Rec."Planning Document Level" of
            1:
                IndexCode_L := Rec."Index 1";
            2:
                IndexCode_L := Rec."Index 2";
            3:
                IndexCode_L := Rec."Index 3";
            4:
                IndexCode_L := Rec."Index 4";
            5:
                IndexCode_L := Rec."Index 5";
            6:
                IndexCode_L := Rec."Index 6";
        end;

        if Page.RunModal(Page::"BET FN Planning Buffer Selctn", TempPlanBuffer_LTT) = Action::LookupOK then begin
            PlanDocLevel_LT.Get(Rec."Planning Document No.", Rec."Planning Document Level");
            if not Confirm(CopyPlanningValuesQst, false, PlanDocLevel_LT."Index Description", IndexCode_L, TempPlanBuffer_LTT."Index Code") then
                exit;

            PLFunctions_LC.CopyPlanningValuesWithinDocument(Rec."Planning Document No.", Rec."Planning Document Level",
                                                            IndexCode_L, TempPlanBuffer_LTT."Index Code", Rec);
            UpdateLines();
            CurrPage.Update();
        end;
    end;

    procedure UpdateDistributionType()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        //### BEDAV ASH 141103...
        Rec.FilterGroup(2);
        PlanDoc_LT.Get(Rec.GetFilter("Planning Document No."));
        DistributionType_G := PlanDoc_LT."Distribution Type";
        Rec.FilterGroup(0);
        PlanDoc_GT := PlanDoc_LT;
        //### ...BEDAV ASH 141103
    end;

    procedure SetDefaultSorting()
    begin
        //### BEDAV ASH 151230...
        Rec.SetCurrentKey("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        Rec.Ascending(true);
        CurrPage.Update(false);
        //### ...BEDAV ASH 151230
    end;
}

