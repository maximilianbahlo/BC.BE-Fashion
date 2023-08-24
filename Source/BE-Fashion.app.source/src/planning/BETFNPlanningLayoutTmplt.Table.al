/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138639 "BET FN Planning Layout Tmplt"
{
    Caption = 'Planning Layout Template';
    DrillDownPageID = "BET FN Planning Layout Tmplts";
    LookupPageID = "BET FN Planning Layout Tmplts";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(12010; "Plan Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount';
            Description = 'Planwerte';
        }
        field(12011; "Plan Sal. Am. Difference %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. Difference %';
            Description = 'Planwerte';
        }
        field(12012; "Plan Sal. Am. incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. incl. Discount';
            Description = 'Planwerte';
        }
        field(12013; "Plan Sales Percentage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Percentage';
            Description = 'Planwerte, BEDAV ASH 160107';
        }
        field(12020; "Plan Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount';
            Description = 'Planwerte';
        }
        field(12021; "Plan Sales Discount %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount %';
            Description = 'Planwerte';
        }
        field(12030; "Plan Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Init. Inv.';
            Description = 'Planwerte';
        }
        field(12031; "Plan Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Closing Inv.';
            Description = 'Planwerte';
        }
        field(12032; "Plan Sales Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Inv. Change';
            Description = 'Planwerte';
        }
        field(12040; "Plan Gross Sales Pr. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Reduction';
            Description = 'Planwerte';
        }
        field(12041; "Plan Gross Sales Pr. Red. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Red. %';
            Description = 'Planwerte';
        }
        field(12050; "Plan Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase';
            Description = 'Planwerte';
        }
        field(12060; "Plan Sales Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Avg. Inv.';
            Description = 'Planwerte';
        }
        field(12110; "Plan Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale';
            Description = 'Planwerte';
        }
        field(12111; "Plan Qty. Sale Diff. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale Diff. %';
            Description = 'Planwerte';
        }
        field(12130; "Plan Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Init. Inv.';
            Description = 'Planwerte';
        }
        field(12131; "Plan Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv.';
            Description = 'Planwerte';
        }
        field(12132; "Plan Qty. Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Inv. Change';
            Description = 'Planwerte';
        }
        field(12133; "Plan Qty. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv. %';
            Description = 'Planwerte';
        }
        field(12150; "Plan Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Purchase';
            Description = 'Planwerte';
        }
        field(12160; "Plan Qty. Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Avg. Inv.';
            Description = 'Planwerte';
        }
        field(12210; "Plan Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales';
            Description = 'Planwerte';
        }
        field(12211; "Plan Cost of Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales %';
            Description = 'Planwerte';
        }
        field(12230; "Plan Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Init. Inv.';
            Description = 'Planwerte';
        }
        field(12231; "Plan Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Planwerte';
        }
        field(12232; "Plan Cost Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Inv. Change';
            Description = 'Planwerte';
        }
        field(12250; "Plan Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Val. Purchase';
            Description = 'Planwerte';
        }
        field(12251; "Plan Cost Am. Purch. 1-5"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Am. Purch. 1-5';
            Description = 'Planwerte Layout - 5 separate Spalten für Limitaufteilung';
        }
        field(12260; "Plan Cost Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Avg. Inv.';
            Description = 'Planwerte';
        }
        field(12310; "Plan S.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Sales';
            Description = 'Planwerte';
        }
        field(12320; "Plan S.Price incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price incl. Discount';
            Description = 'Planwerte';
        }
        field(12330; "Plan S.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Purchase';
            Description = 'Planwerte';
        }
        field(12340; "Plan S.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Init. Inv.';
            Description = 'Planwerte';
        }
        field(12350; "Plan S.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Closing Inv.';
            Description = 'Planwerte';
        }
        field(12410; "Plan P.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Sales';
            Description = 'Planwerte';
        }
        field(12430; "Plan P.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Purchase';
            Description = 'Planwerte';
        }
        field(12440; "Plan P.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Init. Inv.';
            Description = 'Planwerte';
        }
        field(12450; "Plan P.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Closing Inv.';
            Description = 'Planwerte';
        }
        field(12510; "Plan Inv. Turnover"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Inv. Turnover';
            Description = 'Planwerte';
        }
        field(12520; "Plan Calc. Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales %';
            Description = 'Planwerte';
        }
        field(12530; "Plan Calc. Sales incl. Disc. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales incl. Disc. %';
            Description = 'Planwerte';
        }
        field(12540; "Plan Calc. Purchase %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Purchase %';
            Description = 'Planwerte';
        }
        field(12550; "Plan Calc. Init. Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Init. Inv. %';
            Description = 'Planwerte';
        }
        field(12560; "Plan Calc. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Closing Inv. %';
            Description = 'Planwerte';
        }
        field(12570; "Plan Sales Order Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Order Amount';
            Description = 'Auftragseingang';
        }
        field(12571; "Plan Sales Order Qty."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Order Qty.';
            Description = 'Auftragseingang';
        }
        field(13010; "Ref. Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Amount';
            Description = 'Vergleichswerte';
        }
        field(13012; "Ref. Sal. Am. incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sal. Am. incl. Discount';
            Description = 'Vergleichswerte';
        }
        field(13013; "Ref. Sales Percentage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Percentage';
            Description = 'Vergleichswerte, BEDAV ASH 160107';
        }
        field(13020; "Ref. Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Discount';
            Description = 'Vergleichswerte';
        }
        field(13021; "Ref. Sales Discount %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Discount %';
            Description = 'Vergleichswerte';
        }
        field(13030; "Ref. Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Init. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13031; "Ref. Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Closing Inv.';
            Description = 'Vergleichswerte';
        }
        field(13032; "Ref. Sales Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Inv. Change';
            Description = 'Vergleichswerte';
        }
        field(13040; "Ref. Gross Sales Pr. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Reduction';
            Description = 'Vergleichswerte';
        }
        field(13041; "Ref. Gross Sales Pr. Red. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Red. %';
            Description = 'Vergleichswerte';
        }
        field(13050; "Ref. Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Am. Purchase';
            Description = 'Vergleichswerte';
        }
        field(13060; "Ref. Sales Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Avg. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13110; "Ref. Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Sale';
            Description = 'Vergleichswerte';
        }
        field(13130; "Ref. Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Init. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13131; "Ref. Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv.';
            Description = 'Vergleichswerte';
        }
        field(13132; "Ref. Qty. Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Inv. Change';
            Description = 'Vergleichswerte';
        }
        field(13133; "Ref. Qty. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv. %';
            Description = 'Vergleichswerte';
        }
        field(13150; "Ref. Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Purchase';
            Description = 'Vergleichswerte';
        }
        field(13160; "Ref. Qty. Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Avg. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13210; "Ref. Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost of Sales';
            Description = 'Vergleichswerte';
        }
        field(13230; "Ref. Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Init. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13231; "Ref. Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Closing Inv.';
            Description = 'Vergleichswerte';
        }
        field(13232; "Ref. Cost Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Inv. Change';
            Description = 'Vergleichswerte';
        }
        field(13250; "Ref. Cost Val. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Val. Purchase';
            Description = 'Vergleichswerte';
        }
        field(13260; "Ref. Cost Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Avg. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13310; "Ref. S.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Sales';
            Description = 'Vergleichswerte';
        }
        field(13320; "Ref. S.Price incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price incl. Discount';
            Description = 'Vergleichswerte';
        }
        field(13330; "Ref. S.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Purchase';
            Description = 'Vergleichswerte';
        }
        field(13340; "Ref. S.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Init. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13350; "Ref. S.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Closing Inv.';
            Description = 'Vergleichswerte';
        }
        field(13410; "Ref. P.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Sales';
            Description = 'Vergleichswerte';
        }
        field(13430; "Ref. P.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Purchase';
            Description = 'Vergleichswerte';
        }
        field(13440; "Ref. P.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Init. Inv.';
            Description = 'Vergleichswerte';
        }
        field(13450; "Ref. P.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Closing Inv.';
            Description = 'Vergleichswerte';
        }
        field(13510; "Ref. Inv. Turnover"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Inv. Turnover';
            Description = 'Vergleichswerte';
        }
        field(13520; "Ref. Calc. Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales %';
            Description = 'Vergleichswerte';
        }
        field(13530; "Ref. Calc. Sales incl. Disc. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales incl. Disc. %';
            Description = 'Vergleichswerte';
        }
        field(13540; "Ref. Calc. Purchase %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Purchase %';
            Description = 'Vergleichswerte';
        }
        field(13550; "Ref. Calc. Init. Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Init. Inv. %';
            Description = 'Vergleichswerte';
        }
        field(13560; "Ref. Calc. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Closing Inv. %';
            Description = 'Vergleichswerte';
        }
        field(13570; "Ref. Sales Order Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Order Amount';
            Description = 'Auftragseingang Vorjahr';
        }
        field(13571; "Ref. Sales Order Qty."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Order Qty.';
            Description = 'Auftragseingang Vorjahr';
        }
        field(13900; "Actual Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            Description = 'Istwerte';
        }
        field(13901; "Actual Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Discount';
            Description = 'Istwerte';
        }
        field(13902; "Actual Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Init. Inv.';
            Description = 'Istwerte';
        }
        field(13903; "Actual Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Closing Inv.';
            Description = 'Istwerte';
        }
        field(13904; "Actual Gross Sales Pr. Red."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Gross Sales Pr. Red.';
            Description = 'Istwerte';
        }
        field(13905; "Actual Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Am. Purchase';
            Description = 'Istwerte';
        }
        field(13906; "Actual Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Sale';
            Description = 'Istwerte';
        }
        field(13907; "Actual Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Init. Inv.';
            Description = 'Istwerte';
        }
        field(13908; "Actual Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Closing Inv.';
            Description = 'Istwerte';
        }
        field(13909; "Actual Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Purchase';
            Description = 'Istwerte';
        }
        field(13910; "Actual Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost of Sales';
            Description = 'Istwerte';
        }
        field(13911; "Actual Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Init. Inv.';
            Description = 'Istwerte';
        }
        field(13912; "Actual Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Closing Inv.';
            Description = 'Istwerte';
        }
        field(13913; "Actual Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Am. Purchase';
            Description = 'Istwerte';
        }
        field(13914; "Actual Sales Amount Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            Description = 'Istwerte';
        }
        field(13999; "Free Sales Limit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free Sales Limit';
            Description = 'freies Limit';
        }
        field(14000; "Free Purchase Limit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free Purchase Limit';
            Description = 'freies Limit';
        }
        field(14001; "Purch. Order Outst. Qty."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Qty.';
            Description = 'offene Bestellungen';
        }
        field(14002; "Purch. Order Outst. Amt."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt.';
            Description = 'offene Bestellungen';
        }
        field(14003; "Purch. Order Outst. Amt. Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt. Net.';
            Description = 'offene Bestellungen';
        }
        field(14200; "Plan Target Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Amount';
            Description = 'Planvorgabe';
        }
        field(14201; "Plan Target Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Discount';
            Description = 'Planvorgabe';
        }
        field(14202; "Plan Target Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Init. Inv.';
            Description = 'Planvorgabe';
        }
        field(14203; "Plan Target Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Inv.';
            Description = 'Planvorgabe';
        }
        field(14204; "Plan Target G.S.P. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target G.S.P. Reduction';
            Description = 'Planvorgabe';
        }
        field(14205; "Plan Target Sal. Am. Purch."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sal. Am. Purch.';
            Description = 'Planvorgabe';
        }
        field(14210; "Plan Target Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Turnover';
            Description = 'Planvorgabe';
        }
        field(14211; "Plan Target Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Init. Inv.';
            Description = 'Planvorgabe';
        }
        field(14212; "Plan Target Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Closing Inv.';
            Description = 'Planvorgabe';
        }
        field(14213; "Plan Target Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Purchase';
            Description = 'Planvorgabe';
        }
        field(14220; "Plan Target Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost of Sales';
            Description = 'Planvorgabe';
        }
        field(14221; "Plan Target Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Init. Inv.';
            Description = 'Planvorgabe';
        }
        field(14222; "Plan Target Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Inv.';
            Description = 'Planvorgabe';
        }
        field(14223; "Plan Target Cost Am. Purch."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Val. Purch.';
            Description = 'Planvorgabe';
        }
        field(14224; "Plan Target Sales Am. Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Am. Net.';
            Description = 'Planvorgabe';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

