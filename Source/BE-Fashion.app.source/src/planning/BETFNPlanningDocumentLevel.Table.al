/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138643 "BET FN Planning Document Level"
{
    // 090529 : Datumsebene ja/nein muß immer für alle Ebenen gleich sein

    Caption = 'Planning Document Level';
    DrillDownPageID = "BET FN Planning Document Lvls";
    LookupPageID = "BET FN Planning Document Lvls";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Planning Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document No.';
            TableRelation = "BET FN Planning Document Level";
        }
        field(2; "Planning Document Level Index"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document Level';
        }
        field(4; "Planning Document Description"; Text[100])
        {

            CalcFormula = Lookup("BET FN Planning Document".Description WHERE("No." = FIELD("Planning Document No.")));
            Caption = 'Planning Document Description';
            Editable = false;
            FieldClass = FlowField;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(5; "Layout Template Code"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Layout Template Code';
            TableRelation = "BET FN Planning Layout Tmplt";

            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(6; "Layout Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Layout Template';
            TableRelation = "BET FN Planning Layout Tmplt";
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
        }
        field(1000; "Index Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Index Code';
        }
        field(1001; "Index Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Index Description';
        }
        field(1002; "Index Table No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(1010; "Index Code 1"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1011; "Index Description 1"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1012; "Index Table No. 1"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1013; "Index PD Level vert. 1"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1020; "Index Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1021; "Index Description 2"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1022; "Index Table No. 2"; Integer)
        {
            DataClassification = CustomerContent;
            NotBlank = false;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1023; "Index PD Level vert. 2"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1030; "Index Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1031; "Index Description 3"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1032; "Index Table No. 3"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1033; "Index PD Level vert. 3"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1040; "Index Code 4"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1041; "Index Description 4"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1042; "Index Table No. 4"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1043; "Index PD Level vert. 4"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1050; "Index Code 5"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1051; "Index Description 5"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1052; "Index Table No. 5"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1053; "Index PD Level vert. 5"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1060; "Index Code 6"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1061; "Index Description 6"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1062; "Index Table No. 6"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1063; "Index PD Level vert. 6"; Integer)
        {
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(5001; "Path End"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Path End';
        }
        field(5003; "No. of Source-Records"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Source-Records';
        }
        field(5004; "No. of Records"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Records';
        }
        field(5005; "Document Level Buffer Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Level Buffer Created';
            Description = 'OBSOLET';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(5010; "Activate Date Level"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Date Level';
        }
        field(5011; "No. of Records on Date Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Records on Date Level';
        }
        field(12010; "Plan Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12011; "Plan Sal. Am. Difference %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. Difference %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12012; "Plan Sal. Am. incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. incl. Discount';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12013; "Plan Sales Percentage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Percentage';
            Description = 'Planwerte, BEDAV ASH 160107';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12020; "Plan Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12021; "Plan Sales Discount %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12030; "Plan Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Init. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12031; "Plan Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Closing Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12032; "Plan Sales Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Inv. Change';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12040; "Plan Gross Sales Pr. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Reduction';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12041; "Plan Gross Sales Pr. Red. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Red. %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12050; "Plan Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12060; "Plan Sales Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Avg. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12110; "Plan Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12111; "Plan Qty. Sale Diff. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale Diff. %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12130; "Plan Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Init. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12131; "Plan Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12132; "Plan Qty. Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Inv. Change';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12133; "Plan Qty. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv. %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12150; "Plan Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Purchase';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12160; "Plan Qty. Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Avg. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12210; "Plan Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12211; "Plan Cost of Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12230; "Plan Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Init. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12231; "Plan Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12232; "Plan Cost Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Inv. Change';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12250; "Plan Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Val. Purchase';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12251; "Plan Cost Am. Purch. 1-5"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Am. Purch. 1-5';
            Description = 'Planwerte Layout - 5 separate Spalten für Limitaufteilung';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12260; "Plan Cost Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Avg. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12310; "Plan S.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Sales';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12320; "Plan S.Price incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price incl. Discount';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12330; "Plan S.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Purchase';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12340; "Plan S.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Init. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12350; "Plan S.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Closing Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12410; "Plan P.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Sales';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12430; "Plan P.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Purchase';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12440; "Plan P.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Init. Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12450; "Plan P.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Closing Inv.';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12510; "Plan Inv. Turnover"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Inv. Turnover';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12520; "Plan Calc. Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12530; "Plan Calc. Sales incl. Disc. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales incl. Disc. %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12540; "Plan Calc. Purchase %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Purchase %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12550; "Plan Calc. Init. Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Init. Inv. %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12560; "Plan Calc. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Closing Inv. %';
            Description = 'Planwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13010; "Ref. Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Amount';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13012; "Ref. Sal. Am. incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sal. Am. incl. Discount';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13013; "Ref. Sales Percentage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Percentage';
            Description = 'Vergleichswerte, BEDAV ASH 160107';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13020; "Ref. Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Discount';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13021; "Ref. Sales Discount %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Discount %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13030; "Ref. Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Init. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13031; "Ref. Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Closing Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13032; "Ref. Sales Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Inv. Change';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13040; "Ref. Gross Sales Pr. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Reduction';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13041; "Ref. Gross Sales Pr. Red. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Red. %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13050; "Ref. Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Am. Purchase';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13060; "Ref. Sales Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Avg. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13110; "Ref. Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Sale';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13130; "Ref. Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Init. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13131; "Ref. Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13132; "Ref. Qty. Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Inv. Change';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13133; "Ref. Qty. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv. %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13150; "Ref. Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Purchase';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13160; "Ref. Qty. Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Avg. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13210; "Ref. Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost of Sales';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13230; "Ref. Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Init. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13231; "Ref. Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Closing Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13232; "Ref. Cost Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Inv. Change';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13250; "Ref. Cost Val. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Val. Purchase';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13260; "Ref. Cost Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Avg. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13310; "Ref. S.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Sales';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13320; "Ref. S.Price incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price incl. Discount';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13330; "Ref. S.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Purchase';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13340; "Ref. S.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Init. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13350; "Ref. S.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Closing Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13410; "Ref. P.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Sales';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13430; "Ref. P.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Purchase';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13440; "Ref. P.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Init. Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13450; "Ref. P.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Closing Inv.';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13510; "Ref. Inv. Turnover"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Inv. Turnover';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13520; "Ref. Calc. Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13530; "Ref. Calc. Sales incl. Disc. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales incl. Disc. %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13540; "Ref. Calc. Purchase %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Purchase %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13550; "Ref. Calc. Init. Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Init. Inv. %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13560; "Ref. Calc. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Closing Inv. %';
            Description = 'Vergleichswerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13900; "Actual Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13901; "Actual Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Discount';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13902; "Actual Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Init. Inv.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13903; "Actual Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Closing Inv.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13904; "Actual Gross Sales Pr. Red."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Gross Sales Pr. Red.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13905; "Actual Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Am. Purchase';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13906; "Actual Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Sale';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13907; "Actual Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Init. Inv.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13908; "Actual Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Closing Inv.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13909; "Actual Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Purchase';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13910; "Actual Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost of Sales';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13911; "Actual Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Init. Inv.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13912; "Actual Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Closing Inv.';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13913; "Actual Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Am. Purchase';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13914; "Actual Sales Amount Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            Description = 'Istwerte';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13999; "Free Sales Limit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free Sales Limit';
            Description = 'freies Limit';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14000; "Free Purchase Limit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free Purchase Limit';
            Description = 'freies Limit';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14001; "Purch. Order Outst. Qty."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Qty.';
            Description = 'offene Bestellungen';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14002; "Purch. Order Outst. Amt."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt.';
            Description = 'offene Bestellungen';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14003; "Purch. Order Outst. Amt. Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt. Net.';
            Description = 'offene Bestellungen';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14200; "Plan Target Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Amount';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14201; "Plan Target Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Discount';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14202; "Plan Target Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Init. Inv.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14203; "Plan Target Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Inv.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14204; "Plan Target G.S.P. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target G.S.P. Reduction';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14205; "Plan Target Sal. Am. Purch."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sal. Am. Purch.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14210; "Plan Target Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Turnover';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14211; "Plan Target Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Init. Inv.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14212; "Plan Target Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Closing Inv.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14213; "Plan Target Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Purchase';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14220; "Plan Target Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost of Sales';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14221; "Plan Target Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Init. Inv.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14222; "Plan Target Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Inv.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14223; "Plan Target Cost Am. Purch."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Val. Purch.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14224; "Plan Target Sales Am. Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Am. Net.';
            Description = 'Planvorgabe';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
    }

    keys
    {
        key(Key1; "Planning Document No.", "Planning Document Level Index")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Planning Document No.", "Path End")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Timestamp Planning Values")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Planning Document No.", "Activate Date Level")
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Activate Date Level")
        {
            MaintainSIFTIndex = false;
        }
        key(Key6; "Planning Document No.", "Timestamp Planning Values")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Planning Document Level Index", "Index Code", "Index Description")
        {
        }
    }

    trigger OnDelete()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        BETFNPlanningDocumentMgt: Codeunit "BET FN Planning Document Mgt";
    begin
        if PlanDocLevel_LT.Get("Planning Document No.", "Planning Document Level Index" + 1) then
            BETFNPlanningDocumentMgt.CheckPathEnd(PlanDocLevel_LT);
    end;

    trigger OnInsert()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        BETFNPlanningDocumentMgt: Codeunit "BET FN Planning Document Mgt";
    begin
        BETFNPlanningDocumentMgt.CheckPathEnd(Rec);
        if Get("Planning Document No.", "Planning Document Level Index") then
            BETFNPlanningDocumentMgt.CheckPathEnd(PlanDocLevel_LT);
    end;

    trigger OnModify()
    var
        BETFNPlanningDocumentMgt: Codeunit "BET FN Planning Document Mgt";
    begin
        BETFNPlanningDocumentMgt.CheckPathEnd(Rec);
    end;

    trigger OnRename()
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure CheckPathEnd(var PlanDocLevel_RT: Record "BET FN Planning Document Level")
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
    begin
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", PlanDocLevel_RT."Planning Document No.");
        PlanDocLevel_LT.SetRange("Planning Document Level Index", PlanDocLevel_RT."Planning Document Level Index" + 1);
        if PlanDocLevel_LT.IsEmpty() then
            PlanDocLevel_RT."Path End" := true
        else
            PlanDocLevel_RT."Path End" := false;
    end;

    procedure SetLevelLayoutToGlobal(DocNo_P: Code[20])
    var
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
    begin
        PlanSetup_LT.Get();

        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", DocNo_P);
        if PlanDocLevel_LT.FindFirst() then
            repeat
                PlanDocLevel_LT.TransferFields(PlanSetup_LT, false);
                PlanDocLevel_LT.Modify();
            until PlanDocLevel_LT.Next() = 0;
    end;

    procedure UpdateNoOfRecords(var PlanDocLevel_RT: Record "BET FN Planning Document Level")
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanDocLevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        ParentPlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        i_L: Integer;
    begin
        //### Gesamtebene:
        if PlanDocLevel_LT.Get(PlanDocLevel_RT."Planning Document No.", PlanDocLevel_RT."Planning Document Level Index") and
          (PlanDocLevel_LT."Planning Document Level Index" = 0) and
          PlanDoc_LT.Get(PlanDocLevel_RT."Planning Document No.") then begin
            if PlanDocLevel_LT."Activate Date Level" then begin
                PlanDocLevel_LT."No. of Records" := 1;
                PlanDocLevel_LT."No. of Records on Date Level" := PlanDocLevel_LT."No. of Records" *
                                                                  PlanDoc_LT."No. of Date-Records";
            end;
            PlanDocLevel_LT.Modify();
        end;

        //### alle anderen Ebenen:
        //### Anzahl der Datensätze immer für alle Ebenen berechnen! (oder rekursiv für die geänderten)
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", PlanDocLevel_RT."Planning Document No.");
        for i_L := 1 to PlanFunctions_LC.GetMaxNoOfLevels() do begin
            PlanDocLevel_LT.SetRange("Planning Document Level Index", i_L);
            if PlanDocLevel_LT.Find('-') then
                repeat

                    PlanDocLevelBuffer_LT.Reset();
                    PlanDocLevelBuffer_LT.SetRange("Planning Document No.", PlanDocLevel_LT."Planning Document No.");
                    PlanDocLevelBuffer_LT.SetRange("Planning Document Level", PlanDocLevel_LT."Planning Document Level Index");
                    PlanDocLevelBuffer_LT.SetRange(Active, true);    //### alle aktiven
                    PlanDocLevel_LT."No. of Source-Records" := PlanDocLevelBuffer_LT.Count();
                    PlanDocLevel_LT."No. of Records" := PlanDocLevelBuffer_LT.Count();

                    ParentPlanDocLevel_LT.Get(PlanDocLevel_LT."Planning Document No.", PlanDocLevel_LT."Planning Document Level Index" - 1);
                    PlanDocLevel_LT."No. of Records" := ParentPlanDocLevel_LT."No. of Records" * PlanDocLevel_LT."No. of Records";
                    if PlanDocLevel_LT."Activate Date Level" then begin
                        PlanDoc_LT.Get(PlanDocLevel_LT."Planning Document No.");
                        PlanDocLevel_LT."No. of Records on Date Level" := PlanDocLevel_LT."No. of Records" * PlanDoc_LT."No. of Date-Records";
                    end;
                    PlanDocLevel_LT.Modify();

                until PlanDocLevel_LT.Next() = 0;
        end;
    end;
}

