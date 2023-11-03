/// <summary>
/// [planning]
/// Modules: 
/// </summary>
#pragma warning disable AL0432
table 5138649 "BET FN Planning View"
{
    DrillDownPageID = "BET FN Model Card";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Index 1"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Index 2"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Index 3"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Index 4"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Index 5"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Index 6"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(11; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(12; "View Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'View Entry No.';
        }
        field(101; "Planning Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document No.';
            NotBlank = true;
            TableRelation = "BET FN Planning Document";
        }
        field(102; "Planning Document Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Level';
            NotBlank = false;
        }
        field(206; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionMembers = Plan,Ist;
        }
        field(302; "Fixed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fixed';
        }
        field(303; Changed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Changed';
        }
        field(310; "First Month"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'First Month';
        }
        field(311; "Last Month"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Month';
        }
        field(321; "Timestamp Planning Values"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Timestamp Planning Values';
        }
        field(322; "Timestamp Reference Values"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Timestamp Reference Values';
            Description = 'OBSOLET??';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(325; "To Update (Plan)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Update (Plan)';
        }
        field(326; "To Update (Ref)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Update (Ref)';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(501; "Description 1"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 1';
            NotBlank = false;
        }
        field(502; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            NotBlank = false;
        }
        field(503; "Description 3"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
            NotBlank = false;
        }
        field(504; "Description 4"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 4';
            NotBlank = false;
        }
        field(505; "Description 5"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 5';
            NotBlank = false;
        }
        field(506; "Description 6"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 6';
            NotBlank = false;
        }
        field(600; "Comment"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(2010; "Plan Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount';
            DecimalPlaces = 2 : 2;
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Amount"), FieldNo("Plan Sales Amount"), xRec);
            end;
        }
        field(2011; "Plan Sal. Am. Difference %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. Difference %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sal. Am. Difference %"), FieldNo("Plan Sal. Am. Difference %"), xRec);
            end;
        }
        field(2012; "Plan Sal. Am. incl. Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. incl. Discount';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sal. Am. incl. Discount"), FieldNo("Plan Sal. Am. incl. Discount"), xRec);
            end;
        }
        field(2013; "Plan Sales Amount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount Net';
            Description = 'Plan';
        }
        field(2014; "Plan Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Profit';
            Description = 'Plan';
        }
        field(2015; "Plan Gross Profit Rate %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Profit Rate %';
            Description = 'Plan';
        }
        field(2016; "Plan Sales Percentage"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Percentage';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Percentage"), FieldNo("Plan Sales Percentage"), xRec);
            end;
        }
        field(2020; "Plan Sales Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount';
            DecimalPlaces = 2 : 2;
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Discount"), FieldNo("Plan Sales Discount"), xRec);
            end;
        }
        field(2021; "Plan Sales Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Discount %"), FieldNo("Plan Sales Discount %"), xRec);
            end;
        }
        field(2030; "Plan Sales Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Init. Inv.';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Init. Inv."), FieldNo("Plan Sales Init. Inv."), xRec);
            end;
        }
        field(2031; "Plan Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Closing Inv.';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Closing Inv."), FieldNo("Plan Sales Closing Inv."), xRec);
            end;
        }
        field(2032; "Plan Sales Inv. Change"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Inv. Change';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Inv. Change"), FieldNo("Plan Sales Inv. Change"), xRec);
            end;
        }
        field(2040; "Plan Gross Sales Pr. Reduction"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Reduction';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Gross Sales Pr. Reduction"), FieldNo("Plan Gross Sales Pr. Reduction"), xRec);
            end;
        }
        field(2041; "Plan Gross Sales Pr. Red. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Red. %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Gross Sales Pr. Red. %"), FieldNo("Plan Gross Sales Pr. Red. %"), xRec);
            end;
        }
        field(2050; "Plan Sales Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Am. Purchase"), FieldNo("Plan Sales Am. Purchase"), xRec);
            end;
        }
        field(2051; "Plan Sales Am. Purch. 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purch. 1';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Am. Purch. 1"), FieldNo("Plan Sales Am. Purch. 1"), xRec);
            end;
        }
        field(2052; "Plan Sales Am. Purch. 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purch. 2';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Am. Purch. 2"), FieldNo("Plan Sales Am. Purch. 2"), xRec);
            end;
        }
        field(2053; "Plan Sales Am. Purch. 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purch. 3';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Am. Purch. 3"), FieldNo("Plan Sales Am. Purch. 3"), xRec);
            end;
        }
        field(2054; "Plan Sales Am. Purch. 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purch. 4';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Am. Purch. 4"), FieldNo("Plan Sales Am. Purch. 4"), xRec);
            end;
        }
        field(2055; "Plan Sales Am. Purch. 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purch. 5';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Sales Am. Purch. 5"), FieldNo("Plan Sales Am. Purch. 5"), xRec);
            end;
        }
        field(2060; "Plan Sales Avg. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Avg. Inv.';
            Description = 'Plan';
        }
        field(2061; "Plan Limit 1 %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Limit 1 %';
            Description = 'Plan, für Aufteilung Limit (VK oder EK)';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Limit 1 %"), FieldNo("Plan Limit 1 %"), xRec);
            end;
        }
        field(2062; "Plan Limit 2 %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Limit 2 %';
            Description = 'Plan, für Aufteilung Limit (VK oder EK)';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Limit 2 %"), FieldNo("Plan Limit 2 %"), xRec);
            end;
        }
        field(2063; "Plan Limit 3 %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Limit 3 %';
            Description = 'Plan, für Aufteilung Limit (VK oder EK)';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Limit 3 %"), FieldNo("Plan Limit 3 %"), xRec);
            end;
        }
        field(2064; "Plan Limit 4 %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Limit 4 %';
            Description = 'Plan, für Aufteilung Limit (VK oder EK)';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Limit 4 %"), FieldNo("Plan Limit 4 %"), xRec);
            end;
        }
        field(2065; "Plan Limit 5 %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Limit 5 %';
            Description = 'Plan, für Aufteilung Limit (VK oder EK)';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Limit 5 %"), FieldNo("Plan Limit 5 %"), xRec);
            end;
        }
        field(2110; "Plan Qty. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Sale"), FieldNo("Plan Qty. Sale"), xRec);
            end;
        }
        field(2111; "Plan Qty. Sale Diff. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale Diff. %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Sale Diff. %"), FieldNo("Plan Qty. Sale Diff. %"), xRec);
            end;
        }
        field(2130; "Plan Qty. Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Init. Inv.';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Init. Inv."), FieldNo("Plan Qty. Init. Inv."), xRec);
            end;
        }
        field(2131; "Plan Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv.';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Closing Inv."), FieldNo("Plan Qty. Closing Inv."), xRec);
            end;
        }
        field(2132; "Plan Qty. Inv. Change"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Inv. Change';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Inv. Change"), FieldNo("Plan Qty. Inv. Change"), xRec);
            end;
        }
        field(2133; "Plan Qty. Closing Inv. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv. %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Closing Inv. %"), FieldNo("Plan Qty. Closing Inv. %"), xRec);
            end;
        }
        field(2150; "Plan Qty. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Purchase';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Qty. Purchase"), FieldNo("Plan Qty. Purchase"), xRec);
            end;
        }
        field(2160; "Plan Qty. Avg. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Avg. Inv.';
            Description = 'Plan';
        }
        field(2210; "Plan Cost of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost of Sales"), FieldNo("Plan Cost of Sales"), xRec);
            end;
        }
        field(2211; "Plan Cost of Sales %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost of Sales %"), FieldNo("Plan Cost of Sales %"), xRec);
            end;
        }
        field(2230; "Plan Cost Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Init. Inv.';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Init. Inv."), FieldNo("Plan Cost Init. Inv."), xRec);
            end;
        }
        field(2231; "Plan Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Closing Inv."), FieldNo("Plan Cost Closing Inv."), xRec);
            end;
        }
        field(2232; "Plan Cost Inv. Change"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Inv. Change';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Inv. Change"), FieldNo("Plan Cost Inv. Change"), xRec);
            end;
        }
        field(2250; "Plan Cost Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Am. Purchase"), FieldNo("Plan Cost Am. Purchase"), xRec);
            end;
        }
        field(2251; "Plan Cost Am. Purch. 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 1';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Am. Purch. 1"), FieldNo("Plan Cost Am. Purch. 1"), xRec);
            end;
        }
        field(2252; "Plan Cost Am. Purch. 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 2';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Am. Purch. 2"), FieldNo("Plan Cost Am. Purch. 2"), xRec);
            end;
        }
        field(2253; "Plan Cost Am. Purch. 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 3';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Am. Purch. 3"), FieldNo("Plan Cost Am. Purch. 3"), xRec);
            end;
        }
        field(2254; "Plan Cost Am. Purch. 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 4';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Am. Purch. 4"), FieldNo("Plan Cost Am. Purch. 4"), xRec);
            end;
        }
        field(2255; "Plan Cost Am. Purch. 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Amount Purchase 5';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Cost Am. Purch. 5"), FieldNo("Plan Cost Am. Purch. 5"), xRec);
            end;
        }
        field(2260; "Plan Cost Avg. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Avg. Inv.';
            Description = 'Plan';
        }
        field(2310; "Plan S.Price Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Sales';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan S.Price Sales"), FieldNo("Plan S.Price Sales"), xRec);
            end;
        }
        field(2320; "Plan S.Price incl. Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price incl. Discount';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan S.Price incl. Discount"), FieldNo("Plan S.Price incl. Discount"), xRec);
            end;
        }
        field(2330; "Plan S.Price Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Purchase';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan S.Price Purchase"), FieldNo("Plan S.Price Purchase"), xRec);
            end;
        }
        field(2340; "Plan S.Price Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Init. Inv.';
            Description = 'Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan S.Price Init. Inv."), FieldNo("Plan S.Price Init. Inv."), xRec);
            end;
        }
        field(2350; "Plan S.Price Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Closing Inv.';
            Description = 'Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(2410; "Plan P.Price Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Sales';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan P.Price Sales"), FieldNo("Plan P.Price Sales"), xRec);
            end;
        }
        field(2430; "Plan P.Price Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Purchase';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan P.Price Purchase"), FieldNo("Plan P.Price Purchase"), xRec);
            end;
        }
        field(2440; "Plan P.Price Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Init. Inv.';
            Description = 'Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan P.Price Init. Inv."), FieldNo("Plan P.Price Init. Inv."), xRec);
            end;
        }
        field(2450; "Plan P.Price Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Closing Inv.';
            Description = 'Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(2510; "Plan Inv. Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Inv. Turnover';
            Description = 'Plan';
        }
        field(2514; "Plan Purch. Limit 1"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 1';
            Description = 'Plan, 130123: für Aufteilung EK-Limit';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Purch. Limit 1"), FieldNo("Plan Purch. Limit 1"), xRec);
            end;
        }
        field(2515; "Plan Purch. Limit 2"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 2';
            Description = 'Plan, 130123: für Aufteilung EK-Limit';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Purch. Limit 2"), FieldNo("Plan Purch. Limit 2"), xRec);
            end;
        }
        field(2516; "Plan Purch. Limit 3"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 3';
            Description = 'Plan, 130123: für Aufteilung EK-Limit';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Purch. Limit 3"), FieldNo("Plan Purch. Limit 3"), xRec);
            end;
        }
        field(2517; "Plan Purch. Limit 4"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 4';
            Description = 'Plan, 130123: für Aufteilung EK-Limit';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Purch. Limit 4"), FieldNo("Plan Purch. Limit 4"), xRec);
            end;
        }
        field(2518; "Plan Purch. Limit 5"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Purch. Limit 5';
            Description = 'Plan, 130123: für Aufteilung EK-Limit';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Purch. Limit 5"), FieldNo("Plan Purch. Limit 5"), xRec);
            end;
        }
        field(2520; "Plan Calc. Sales %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Calc. Sales %"), FieldNo("Plan Calc. Sales %"), xRec);
            end;
        }
        field(2530; "Plan Calc. Sales incl. Disc. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales incl. Disc. %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Calc. Sales incl. Disc. %"), FieldNo("Plan Calc. Sales incl. Disc. %"), xRec);
            end;
        }
        field(2540; "Plan Calc. Purchase %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Purchase %';
            Description = 'Plan';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Calc. Purchase %"), FieldNo("Plan Calc. Purchase %"), xRec);
            end;
        }
        field(2550; "Plan Calc. Init. Inv. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Init. Inv. %';
            Description = 'Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Calc. Init. Inv. %"), FieldNo("Plan Calc. Init. Inv. %"), xRec);
            end;
        }
        field(2560; "Plan Calc. Closing Inv. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Closing Inv. %';
            Description = 'Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            begin
                CalcPlanValues_GC.EnterFromViewTable(Rec, FieldNo("Plan Calc. Closing Inv. %"), FieldNo("Plan Calc. Closing Inv. %"), xRec);
            end;
        }
        field(2660; "Plan Sales Order Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Order Amount';
            Description = 'Plan - Auftragseingang';
        }
        field(2661; "Plan Sales Order Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Order Qty.';
            Description = 'Plan - Auftragseingang';
        }
        field(3010; "Ref. Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Amount';
            DecimalPlaces = 0 : 5;
            Description = 'Vorjahr';
        }
        field(3012; "Ref. Sal. Am. incl. Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sal. Am. incl. Discount';
            Description = 'Vorjahr';
        }
        field(3013; "Ref. Sales Amount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Amount Net';
            Description = 'Vorjahr, BEDAV ASH 150727';
        }
        field(3014; "Ref. Gross Profit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Profit';
            Description = 'Vorjahr, BEDAV ASH 150727';
        }
        field(3015; "Ref. Gross Profit Rate %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Profit Rate %';
            Description = 'Vorjahr, BEDAV ASH 150727';
        }
        field(3016; "Ref. Sales Percentage"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Percentage';
            Description = 'Vorjahr, BEDAV ASH 160107';
        }
        field(3020; "Ref. Sales Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Discount';
            DecimalPlaces = 0 : 5;
            Description = 'Vorjahr';
        }
        field(3021; "Ref. Sales Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Discount %';
            Description = 'Vorjahr';
        }
        field(3030; "Ref. Sales Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Init. Inv.';
            Description = 'Vorjahr';
        }
        field(3031; "Ref. Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Closing Inv.';
            Description = 'Vorjahr';
        }
        field(3032; "Ref. Sales Inv. Change"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Inv. Change';
            Description = 'Vorjahr';
        }
        field(3040; "Ref. Gross Sales Pr. Reduction"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Reduction';
            Description = 'Vorjahr';
        }
        field(3041; "Ref. Gross Sales Pr. Red. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Red. %';
            Description = 'Vorjahr';
        }
        field(3050; "Ref. Sales Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Am. Purchase';
            Description = 'Vorjahr';
        }
        field(3060; "Ref. Sales Avg. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Avg. Inv.';
            Description = 'Vorjahr';
        }
        field(3110; "Ref. Qty. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Sale';
            Description = 'Vorjahr';
        }
        field(3130; "Ref. Qty. Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Init. Inv.';
            Description = 'Vorjahr';
        }
        field(3131; "Ref. Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv.';
            Description = 'Vorjahr';
        }
        field(3132; "Ref. Qty. Inv. Change"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Inv. Change';
            Description = 'Vorjahr';
        }
        field(3133; "Ref. Qty. Closing Inv. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv. %';
            Description = 'Vorjahr';
        }
        field(3150; "Ref. Qty. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Purchase';
            Description = 'Vorjahr';
        }
        field(3160; "Ref. Qty. Avg. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Avg. Inv.';
            Description = 'Vorjahr';
        }
        field(3210; "Ref. Cost of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost of Sales';
            Description = 'Vorjahr';
        }
        field(3230; "Ref. Cost Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Init. Inv.';
            Description = 'Vorjahr';
        }
        field(3231; "Ref. Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Closing Inv.';
            Description = 'Vorjahr';
        }
        field(3232; "Ref. Cost Inv. Change"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Inv. Change';
            Description = 'Vorjahr';
        }
        field(3250; "Ref. Cost Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Val. Purchase';
            Description = 'Vorjahr';
        }
        field(3260; "Ref. Cost Avg. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Avg. Inv.';
            Description = 'Vorjahr';
        }
        field(3310; "Ref. S.Price Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Sales';
            Description = 'Vorjahr';
        }
        field(3320; "Ref. S.Price incl. Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price incl. Discount';
            Description = 'Vorjahr';
        }
        field(3330; "Ref. S.Price Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Purchase';
            Description = 'Vorjahr';
        }
        field(3340; "Ref. S.Price Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Init. Inv.';
            Description = 'Vorjahr';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(3350; "Ref. S.Price Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Closing Inv.';
            Description = 'Vorjahr';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(3410; "Ref. P.Price Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Sales';
            Description = 'Vorjahr';
        }
        field(3430; "Ref. P.Price Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Purchase';
            Description = 'Vorjahr';
        }
        field(3440; "Ref. P.Price Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Init. Inv.';
            Description = 'Vorjahr';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(3450; "Ref. P.Price Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Closing Inv.';
            Description = 'Vorjahr';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(3510; "Ref. Inv. Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Inv. Turnover';
            Description = 'Vorjahr';
        }
        field(3520; "Ref. Calc. Sales %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales %';
            Description = 'Vorjahr';
        }
        field(3530; "Ref. Calc. Sales incl. Disc. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales incl. Disc. %';
            Description = 'Vorjahr';
        }
        field(3540; "Ref. Calc. Purchase %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Purchase %';
            Description = 'Vorjahr';
        }
        field(3550; "Ref. Calc. Init. Inv. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Init. Inv. %';
            Description = 'Vorjahr';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(3560; "Ref. Calc. Closing Inv. %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Closing Inv. %';
            Description = 'Vorjahr';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(3570; "Ref. Sales Order Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Order Amount';
            Description = 'Vorjahr - Auftragseingang';
        }
        field(3571; "Ref. Sales Order Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Order Qty.';
            Description = 'Vorjahr - Auftragseingang';
        }
        field(3700; "Purch. Order Outst. Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Qty.';
            Description = 'Restbestellmenge Einkaufsbestellung';
        }
        field(3710; "Purch. Order Outst. Amt."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt.';
            Description = 'Restbestellbetrag Einkaufsbestellung';
        }
        field(3720; "Purch. Order Outst. Amt. Net."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt. Net.';
            Description = 'Restbestellbetrag Einkaufsbestellung';
        }
        field(4000; "Actual Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            Description = 'Ist';
        }
        field(4001; "Actual Sal. Am. Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sal. Am. Discount';
            Description = 'Ist';
        }
        field(4002; "Actual Gross Sales Pr. Red."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Gross Sales Pr. Red.';
            Description = 'Ist';
        }
        field(4003; "Actual Sales Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sal. Am. Purch.';
            Description = 'Ist';
        }
        field(4004; "Actual Sales Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Init. Inv.';
            Description = 'Ist';
        }
        field(4005; "Actual Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Closing Inv.';
            Description = 'Ist';
        }
        field(4006; "Actual Sales Amount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount Net';
            Description = 'Ist';
        }
        field(4010; "Actual Cost of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost of Sales';
            Description = 'Ist';
        }
        field(4011; "Actual Cost Am. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Am. Purchase';
            Description = 'Ist';
        }
        field(4012; "Actual Cost Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Init. Inv.';
            Description = 'Ist';
        }
        field(4013; "Actual Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Inv.';
            Description = 'Ist';
        }
        field(4020; "Actual Qty. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Turnover';
            Description = 'Ist';
        }
        field(4021; "Actual Qty. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Purchase';
            Description = 'Ist';
        }
        field(4022; "Actual Qty. Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Init. Inv.';
            Description = 'Ist';
        }
        field(4023; "Actual Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Closing Inv.';
            Description = 'Ist';
        }
        field(5000; "Free Purchase Limit"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Free Purchase Limit';
            Description = 'Kontrollbeleg - freies Limit';

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(6000; "Plan Target Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Amount';
            Description = 'Vorgabe';
        }
        field(6001; "Plan Target Sales Am. Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Am. Net';
            Description = 'Vorgabe';
        }
        field(6002; "Plan Target Discount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Discount';
            Description = 'Vorgabe';
        }
        field(6003; "Plan Target Discount Net"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Discount Net';
            Description = 'Vorgabe';
        }
        field(6004; "Plan Target Sales Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Init. Inv.';
            Description = 'Vorgabe';
        }
        field(6005; "Plan Target Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Inv.';
            Description = 'Vorgabe';
        }
        field(6006; "Plan Target G.S.P. Reduction"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target G.S.P. Reduction';
            Description = 'Vorgabe';
        }
        field(6007; "Plan Target Sal. Am. Purch."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sal. Am. Purch.';
            Description = 'Vorgabe';
        }
        field(6010; "Plan Target Qty. Sale"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Turnover';
            Description = 'Vorgabe';
        }
        field(6011; "Plan Target Qty. Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Init. Inv.';
            Description = 'Vorgabe';
        }
        field(6012; "Plan Target Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Closing Inv.';
            Description = 'Vorgabe';
        }
        field(6013; "Plan Target Qty. Purchase"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Purchase';
            Description = 'Vorgabe';
        }
        field(6020; "Plan Target Cost of Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost of Sales';
            Description = 'Vorgabe';
        }
        field(6021; "Plan Target Cost Init. Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Init. Inv.';
            Description = 'Vorgabe';
        }
        field(6022; "Plan Target Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Inv.';
            Description = 'Vorgabe';
        }
        field(6023; "Plan Target Cost Am. Purch."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Val. Purch.';
            Description = 'Vorgabe';
        }
        field(10000; "Proj. Sales Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Sales Closing Inv.';
            Description = 'Hochrechnung';
        }
        field(10001; "Proj. Cost Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Cost Closing Inv.';
            Description = 'Hochrechnung';
        }
        field(10002; "Proj. Qty. Closing Inv."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Qty. Closing Inv.';
            Description = 'Hochrechnung';
        }
        field(10003; "Proj. Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Proj. Sales Amount';
            Description = 'Hochrechnung';
        }
    }

    keys
    {
        key(Key1; "View Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Planning Document No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Planning Document No.", "Line Type")
        {
        }
        key(Key4; "Planning Document No.", Date, "Fixed")
        {
        }
        key(Key5; "Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date)
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Plan Sales Amount", "Plan Sal. Am. incl. Discount", "Plan Sales Amount Net", "Plan Gross Profit", "Plan Sales Discount", "Plan Sales Init. Inv.", "Plan Sales Closing Inv.", "Plan Gross Sales Pr. Reduction", "Plan Sales Am. Purchase", "Plan Qty. Sale", "Plan Qty. Init. Inv.", "Plan Qty. Closing Inv.", "Plan Qty. Purchase", "Plan Cost of Sales", "Plan Cost Init. Inv.", "Plan Cost Closing Inv.", "Plan Cost Am. Purchase";
        }
        key(Key6; "Planning Document Level", "Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date)
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Ref. Sales Amount", "Ref. Sal. Am. incl. Discount", "Ref. Sales Amount Net", "Ref. Gross Profit", "Ref. Sales Discount", "Ref. Sales Init. Inv.", "Ref. Sales Closing Inv.", "Ref. Gross Sales Pr. Reduction", "Ref. Sales Am. Purchase", "Ref. Qty. Sale", "Ref. Qty. Init. Inv.", "Ref. Qty. Closing Inv.", "Ref. Qty. Purchase", "Ref. Cost of Sales", "Ref. Cost Init. Inv.", "Ref. Cost Closing Inv.", "Ref. Cost Am. Purchase";
        }
        key(Key7; "Planning Document No.", "Planning Document Level", "Timestamp Planning Values", Changed)
        {
            MaintainSIFTIndex = false;
        }
        key(Key8; "Planning Document No.", "Planning Document Level", "To Update (Plan)", Date, "Timestamp Planning Values")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        AlterationOfFixedLinesNotAllowedErr: Label 'Alteration of fixed lines not allowed.';
        IsHandled: Boolean;
    begin
        OnBeforeModify(Rec, xRec, IsHandled);
        if IsHandled then
            exit;

        // Ändern von Ist-Zeilen unterbinden
        PlanDoc_LT.Get("Planning Document No.");

        if PlanFunctions_LC.CheckActualLine(PlanDoc_LT, Date) then begin
            Rec := xRec;
            exit;
        end;

        if xRec.Fixed = Fixed then
            if Fixed then begin
                Message(AlterationOfFixedLinesNotAllowedErr);
                Rec := xRec;
            end else
                Changed := true;

    end;

    var
        CalcPlanValues_GC: Codeunit "BET FN Calculate Planning Vals";

    [Obsolete('Pending removal', '22.3')]
    procedure CalcInventoryFollowingMonths(PlanView_PT: Record "BET FN Planning View")
    var
        PlanView_LT: Record "BET FN Planning View";
        Plan_VK_AB_L: Decimal;
        Plan_Menge_AB_L: Decimal;
        Plan_EK_AB_L: Decimal;
    begin
        exit;

        //### wenn Datumsebene, dann Lager berechnen
        if Date <> 0D then begin
            PlanView_LT.Reset();
            PlanView_LT.SetCurrentKey("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
            PlanView_LT.SetRange("Planning Document No.", PlanView_PT."Planning Document No.");
            PlanView_LT.SetRange("Planning Document Level", PlanView_PT."Planning Document Level");
            PlanView_LT.SetRange("Index 1", PlanView_PT."Index 1");
            PlanView_LT.SetRange("Index 2", PlanView_PT."Index 2");
            PlanView_LT.SetRange("Index 3", PlanView_PT."Index 3");
            PlanView_LT.SetRange("Index 4", PlanView_PT."Index 4");
            PlanView_LT.SetRange("Index 5", PlanView_PT."Index 5");
            PlanView_LT.SetRange("Index 6", PlanView_PT."Index 6");
            PlanView_LT.SetFilter(Date, '>%1', PlanView_PT.Date);
            //PlanView_LT.SetRange("Line Type", PlanView_LT."Line Type"::Plan);
            //### alle nachfolgenden Datensätze der Datumsebene:
            if PlanView_LT.Find('-') then begin
                //### Endbestände vom geänderten DS als Anfangsbestände übernehmen
                Plan_VK_AB_L := PlanView_PT."Plan Sales Closing Inv.";
                Plan_Menge_AB_L := PlanView_PT."Plan Qty. Closing Inv.";
                Plan_EK_AB_L := PlanView_PT."Plan Cost Closing Inv.";
                repeat
                    PlanView_LT."Plan Sales Init. Inv." := Plan_VK_AB_L;
                    PlanView_LT."Plan Qty. Init. Inv." := Plan_Menge_AB_L;
                    PlanView_LT."Plan Cost Init. Inv." := Plan_EK_AB_L;

                    //CalcPlanValues_LC.EnterFromViewTable(PlanView_LT, 22222222, 0, xRec);
                    CalcPlanValues_GC.CalcClosingInventory(PlanView_LT);    //### BEDAV ASH 160127

                    Plan_VK_AB_L := PlanView_LT."Plan Sales Closing Inv.";
                    Plan_Menge_AB_L := PlanView_LT."Plan Qty. Closing Inv.";
                    Plan_EK_AB_L := PlanView_LT."Plan Cost Closing Inv.";
                    PlanView_LT.Changed := PlanView_PT.Changed;
                    PlanView_LT.Modify();
                until PlanView_LT.Next() = 0;
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModify(var BETFNPlanningView: Record "BET FN Planning View"; xBETFNPlanningView: Record "BET FN Planning View"; var IsHandled: Boolean)
    var
    begin

    end;
}

