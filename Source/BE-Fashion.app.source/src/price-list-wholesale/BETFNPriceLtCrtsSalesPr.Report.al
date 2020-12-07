/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
report 5079392 "BET FN Price Lt Crts Sales Pr"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Price List creates Sales Price';
    ProcessingOnly = true;

    dataset
    {
        dataitem(PrListHeader; "BET FN Price List Whole Sale")
        {
            dataitem(PrListLine; "BET FN Price List Ln Whl Sale")
            {
                DataItemLink = "Price List Code" = FIELD("Price List Code");
                DataItemTableView = SORTING("Price List Code", "Line No.") WHERE("Direct Unit Cost" = FILTER(<> 0));

                trigger OnAfterGetRecord()
                begin
                    CalcRegul_GT.Get(PrListLine."Calculation Model");
                    if PrListHeader."Price Group" = '' then begin
                        CalcRegul_GT.TestField("Price Group DIS FOB");
                        CalcRegul_GT.TestField("Price Group DIS Non EU");
                        CalcRegul_GT.TestField("Price Group DIS EU");
                    end;
                    if PrListHeader."Price List Type" = PrListHeader."Price List Type"::Item then begin
                        ItemVarCode_G := '';
                        CreateLines();
                    end else begin
                        Clear(SizeArray_G);
                        PrListLine.TestField(Colour);
                        PrListLine.TestField("Size Run");
                        ItemVar_GT.Reset();
                        ItemVar_GT.SetRange("Item No.", PrListLine."Item No.");
                        ItemVar_GT.SetRange("BET FN Colour", PrListLine.Colour);
                        ItemVar_GT.SetRange("BET FN Size Run", PrListLine."Size Run");
                        SizeArray_G[1] := PrListLine."Size 1";
                        SizeArray_G[2] := PrListLine."Size 2";
                        SizeArray_G[3] := PrListLine."Size 3";
                        SizeArray_G[4] := PrListLine."Size 4";
                        SizeArray_G[5] := PrListLine."Size 5";
                        SizeArray_G[6] := PrListLine."Size 6";
                        SizeArray_G[7] := PrListLine."Size 7";
                        SizeArray_G[1] := PrListLine."Size 8";
                        SizeArray_G[9] := PrListLine."Size 9";
                        SizeArray_G[10] := PrListLine."Size 10";
                        SizeArray_G[11] := PrListLine."Size 11";
                        SizeArray_G[12] := PrListLine."Size 12";
                        SizeArray_G[13] := PrListLine."Size 13";
                        SizeArray_G[14] := PrListLine."Size 14";
                        SizeArray_G[15] := PrListLine."Size 15";
                        SizeArray_G[16] := PrListLine."Size 16";
                        SizeArray_G[17] := PrListLine."Size 17";
                        SizeArray_G[18] := PrListLine."Size 18";
                        SizeArray_G[19] := PrListLine."Size 19";
                        SizeArray_G[20] := PrListLine."Size 20";
                        for i_G := 1 to 20 do
                            if SizeArray_G[i_G] <> '' then begin
                                ItemVar_GT.SetRange("BET FN Size", SizeArray_G[i_G]);
                                ItemVar_GT.Find('-');
                                ItemVarCode_G := ItemVar_GT.Code;
                                CreateLines();
                            end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PrListHeader.TestField(Status, PrListHeader.Status::Open);
            end;

            trigger OnPostDataItem()
            begin
                PrListHeader.Status := PrListHeader.Status::Confirmed;
                PrListHeader."Verifying Date" := WorkDate();
                PrListHeader."Verified by User ID" := UserId();
                PrListHeader.Modify();
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        SalesPrice_GT: Record "Sales Price";
        CalcRegul_GT: Record "BET FN Calculation Regulation";
        Item_GT: Record Item;
        VATPostingSetup_GT: Record "VAT Posting Setup";
        PurchasePrice_GT: Record "Purchase Price";
        CurrExchRate_GT: Record "Currency Exchange Rate";
        ItemVar_GT: Record "Item Variant";
        GrossSalesPr_G: Decimal;
        ItemVarCode_G: Code[10];
        SizeArray_G: array[20] of Code[10];
        i_G: Integer;
        PpDutyInclLbl: Label 'PPDutyIncl';
        PpDutyExclLbl: Label 'PPDutyExcl';

    [Scope('OnPrem')]
    procedure CreateLines()
    begin
        // 0. Ladenverkaufspreis
        PrListLine.TestField(PrListLine."Retail rounded Price");
        GrossSalesPr_G := PrListLine."Retail rounded Price";
        if PrListLine."Recalc. Gross Sales Price" <> 0 then
            GrossSalesPr_G := PrListLine."Recalc. Gross Sales Price";
        Item_GT.Get(PrListLine."Item No.");
        if Item_GT."Price Includes VAT" then begin
            Item_GT."Unit Price" := GrossSalesPr_G;
            Item_GT.Modify();
        end else begin
            VATPostingSetup_GT.Get(Item_GT."VAT Bus. Posting Gr. (Price)", Item_GT."VAT Prod. Posting Group");
            VATPostingSetup_GT.TestField(VATPostingSetup_GT."VAT Calculation Type",
            VATPostingSetup_GT."VAT Calculation Type"::"Normal VAT");
            Item_GT."Unit Price" := Round(GrossSalesPr_G / (1 + VATPostingSetup_GT."VAT %" / 100), 0.00001);
            Item_GT.Modify();
        end;

        if (PrListLine."Vendor No." <> '') and
           (PrListLine."Vendor No." <> Item_GT."Vendor No.")
        then begin
            Item_GT."Vendor No." := PrListLine."Vendor No.";
            Item_GT.Modify();
        end;

        // 0.1. EK-Preis
        if PrListLine."Direct Unit Cost" <> 0 then
            if not PurchasePrice_GT.Get(
              PrListLine."Item No.",
              PrListLine."Vendor No.",     // Lieferant
              PrListHeader."Start Date",   // Startdatum
              PrListLine."Currency Code",  // währung
              ItemVarCode_G,               // Variante
              '',                          // Einheit
              0)                           // Minimum
            then begin
                PurchasePrice_GT.Init();
                PurchasePrice_GT."Item No." := PrListLine."Item No.";
                PurchasePrice_GT."Vendor No." := PrListLine."Vendor No.";
                PurchasePrice_GT."Starting Date" := PrListHeader."Start Date";
                PurchasePrice_GT."Currency Code" := PrListLine."Currency Code";
                PurchasePrice_GT."Variant Code" := ItemVarCode_G;
                PurchasePrice_GT."Unit of Measure Code" := '';
                PurchasePrice_GT."Minimum Quantity" := 0;
                PurchasePrice_GT."Direct Unit Cost" := PrListLine."Direct Unit Cost";
                PurchasePrice_GT."Ending Date" := 0D;
                PurchasePrice_GT.Insert();
            end;

        // 0.2. EK-Preis mit Zoll
        if PrListLine."Unit Price incl. Duty" <> 0 then begin
            Item_GT.Get(PrListLine."Item No.");
            if not PurchasePrice_GT.Get(
              PrListLine."Item No.",
              PpDutyInclLbl,                   // Lieferant
              PrListHeader."Start Date",   // Startdatum
              '',                          // währung
              ItemVarCode_G,               // Variante
              '',                          // Einheit
              0)                           // Minimum
            then begin
                PurchasePrice_GT.Init();
                PurchasePrice_GT."Item No." := PrListLine."Item No.";
                PurchasePrice_GT."Vendor No." := PpDutyInclLbl;
                PurchasePrice_GT."Starting Date" := PrListHeader."Start Date";
                PurchasePrice_GT."Currency Code" := '';
                PurchasePrice_GT."Variant Code" := ItemVarCode_G;
                PurchasePrice_GT."Unit of Measure Code" := '';
                PurchasePrice_GT."Minimum Quantity" := 0;
                PurchasePrice_GT."Direct Unit Cost" := PrListLine."Unit Price incl. Duty";
                PurchasePrice_GT."Ending Date" := 0D;
                PurchasePrice_GT.Insert();
            end;
        end;

        // 0.2. EK-Preis ohne Zoll
        if PrListLine."Unit Price excl. Duty" <> 0 then begin
            Item_GT.Get(PrListLine."Item No.");
            if not PurchasePrice_GT.Get(
              PrListLine."Item No.",
              PpDutyExclLbl,                    // Lieferant
              PrListHeader."Start Date",    // Startdatum
              '',                           // währung
              ItemVarCode_G,                // Variante
              '',                           // Einheit
              0)                            // Minimum
            then begin
                PurchasePrice_GT.Init();
                PurchasePrice_GT."Item No." := PrListLine."Item No.";
                PurchasePrice_GT."Vendor No." := PpDutyExclLbl;
                PurchasePrice_GT."Starting Date" := PrListHeader."Start Date";
                PurchasePrice_GT."Currency Code" := '';
                PurchasePrice_GT."Variant Code" := ItemVarCode_G;
                PurchasePrice_GT."Unit of Measure Code" := '';
                PurchasePrice_GT."Minimum Quantity" := 0;
                PurchasePrice_GT."Direct Unit Cost" := PrListLine."Unit Price excl. Duty";
                PurchasePrice_GT."Ending Date" := 0D;
                PurchasePrice_GT.Insert();
            end;
        end;

        // 0.3 Einstandspreis auf Artikelkarte
        if PrListLine."Direct Unit Cost" <> 0 then begin
            Item_GT.Get(PrListLine."Item No.");
            if Item_GT."Last Direct Cost" = 0 then begin
                if PrListLine."Currency Code" = '' then
                    Item_GT.Validate(Item_GT."Last Direct Cost", PrListLine."Direct Unit Cost")
                else
                    Item_GT.Validate(Item_GT."Last Direct Cost", CurrExchRate_GT.ExchangeAmtFCYToLCY(
                                 WorkDate(), PrListLine."Currency Code", PrListLine."Direct Unit Cost",
                                 1 / PrListLine."Exchange Rate (Planned)"));
                Item_GT.Modify();
            end;
        end;

        // 1. Normaler Händler-EK
        if PrListHeader."Price Group" = '' then begin
            if not SalesPrice_GT.Get(
              PrListLine."Item No.",
              SalesPrice_GT."Sales Type"::"All Customers",
              '',                            // "Preisliste Großhandel".Preisgruppe,
              PrListHeader."Start Date",
              '',                            // währung
              ItemVarCode_G,                 // Variante
              '',                            // Einheit
              0)                             // Minimum
            then begin
                SalesPrice_GT.Init();
                SalesPrice_GT."Item No." := PrListLine."Item No.";
                SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"All Customers";
                SalesPrice_GT."Sales Code" := '';                                        // Preisgruppe
                SalesPrice_GT."Starting Date" := PrListHeader."Start Date";
                SalesPrice_GT."Currency Code" := '';
                SalesPrice_GT."Variant Code" := ItemVarCode_G;
                SalesPrice_GT."Unit of Measure Code" := '';
                SalesPrice_GT."Minimum Quantity" := 0;
                SalesPrice_GT."Unit Price" := PrListLine."Reseller Unit Price";
                SalesPrice_GT."Price Includes VAT" := false;
                SalesPrice_GT."Allow Invoice Disc." := true;
                SalesPrice_GT."VAT Bus. Posting Gr. (Price)" := '';
                SalesPrice_GT."Ending Date" := 0D;
                SalesPrice_GT."Allow Line Disc." := true;
                SalesPrice_GT."BET FN Price List Code" := PrListLine."Price List Code";
                SalesPrice_GT."BET FN Origin Price Incl VAT" := 0;
                SalesPrice_GT."BET FN Suggested Retail Price" := PrListLine."Retail rounded Price";
                SalesPrice_GT.Insert();
            end;

            // 2. DIS-FOB
            if not SalesPrice_GT.Get(
              PrListLine."Item No.",
              SalesPrice_GT."Sales Type"::"Customer Price Group",
              CalcRegul_GT."Price Group DIS FOB",
              PrListHeader."Start Date",
              '',                              // Währung
              ItemVarCode_G,                   // Variante
              '',                              // Einheit
              0)                               // Minimum
            then begin
                SalesPrice_GT.Init();
                SalesPrice_GT."Item No." := PrListLine."Item No.";
                SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"Customer Price Group";
                SalesPrice_GT."Sales Code" := CalcRegul_GT."Price Group DIS FOB";
                SalesPrice_GT."Starting Date" := PrListHeader."Start Date";
                SalesPrice_GT."Currency Code" := '';
                SalesPrice_GT."Variant Code" := ItemVarCode_G;
                SalesPrice_GT."Unit of Measure Code" := '';
                SalesPrice_GT."Minimum Quantity" := 0;
                SalesPrice_GT."Unit Price" := PrListLine."DIS FOB";
                SalesPrice_GT."Price Includes VAT" := false;
                SalesPrice_GT."Allow Invoice Disc." := true;
                SalesPrice_GT."VAT Bus. Posting Gr. (Price)" := '';
                SalesPrice_GT."Ending Date" := 0D;
                SalesPrice_GT."Allow Line Disc." := true;
                SalesPrice_GT."BET FN Price List Code" := PrListLine."Price List Code";
                SalesPrice_GT."BET FN Origin Price Incl VAT" := 0;
                SalesPrice_GT.Insert();
            end;

            // 3. DIS  Non-EU
            if not SalesPrice_GT.Get(
              PrListLine."Item No.",
              SalesPrice_GT."Sales Type"::"Customer Price Group",
              CalcRegul_GT."Price Group DIS Non EU",
              PrListHeader."Start Date",
              '',                             // währung
              ItemVarCode_G,                  // Variante
              '',                             // Einheit
              0)                              // Minimum
            then begin
                SalesPrice_GT.Init();
                SalesPrice_GT."Item No." := PrListLine."Item No.";
                SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"Customer Price Group";
                SalesPrice_GT."Sales Code" := CalcRegul_GT."Price Group DIS Non EU";
                SalesPrice_GT."Starting Date" := PrListHeader."Start Date";
                SalesPrice_GT."Currency Code" := '';
                SalesPrice_GT."Variant Code" := ItemVarCode_G;
                SalesPrice_GT."Unit of Measure Code" := '';
                SalesPrice_GT."Minimum Quantity" := 0;
                SalesPrice_GT."Unit Price" := PrListLine."DIS Non EU";
                SalesPrice_GT."Price Includes VAT" := false;
                SalesPrice_GT."Allow Invoice Disc." := true;
                SalesPrice_GT."VAT Bus. Posting Gr. (Price)" := '';
                SalesPrice_GT."Ending Date" := 0D;
                SalesPrice_GT."Allow Line Disc." := true;
                SalesPrice_GT."BET FN Price List Code" := PrListLine."Price List Code";
                SalesPrice_GT."BET FN Origin Price Incl VAT" := 0;
                SalesPrice_GT.Insert();
            end;

            // 4. DIS-EU
            if not SalesPrice_GT.Get(
              PrListLine."Item No.",
              SalesPrice_GT."Sales Type"::"Customer Price Group",
              CalcRegul_GT."Price Group DIS EU",
              PrListHeader."Start Date",
              '',                             // währung
              ItemVarCode_G,                  // Variante
              '',                             // Einheit
              0)                              // Minimum
            then begin
                SalesPrice_GT.Init();
                SalesPrice_GT."Item No." := PrListLine."Item No.";
                SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"Customer Price Group";
                SalesPrice_GT."Sales Code" := CalcRegul_GT."Price Group DIS EU";
                SalesPrice_GT."Starting Date" := PrListHeader."Start Date";
                SalesPrice_GT."Currency Code" := '';
                SalesPrice_GT."Variant Code" := ItemVarCode_G;
                SalesPrice_GT."Unit of Measure Code" := '';
                SalesPrice_GT."Minimum Quantity" := 0;
                SalesPrice_GT."Unit Price" := PrListLine."DIS EU";
                SalesPrice_GT."Price Includes VAT" := false;
                SalesPrice_GT."Allow Invoice Disc." := true;
                SalesPrice_GT."VAT Bus. Posting Gr. (Price)" := '';
                SalesPrice_GT."Ending Date" := 0D;
                SalesPrice_GT."Allow Line Disc." := true;
                SalesPrice_GT."BET FN Price List Code" := PrListLine."Price List Code";
                SalesPrice_GT."BET FN Origin Price Incl VAT" := 0;
                SalesPrice_GT.Insert();
            end;
        end else
            // 5. Nur Sonderpreis für eine Preisgruppe (keine DIS-Preise)
            if not SalesPrice_GT.Get(
              PrListLine."Item No.",
              SalesPrice_GT."Sales Type"::"Customer Price Group",
              PrListHeader."Price Group",
              PrListHeader."Start Date",
              '',                              // währung
              ItemVarCode_G,                   // Variante
              '',                              // Einheit
              0)                               // Minimum
            then begin
                SalesPrice_GT.Init();
                SalesPrice_GT."Item No." := PrListLine."Item No.";
                SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"Customer Price Group";
                SalesPrice_GT."Sales Code" := PrListHeader."Price Group";
                SalesPrice_GT."Starting Date" := PrListHeader."Start Date";
                SalesPrice_GT."Currency Code" := '';
                SalesPrice_GT."Variant Code" := ItemVarCode_G;
                SalesPrice_GT."Unit of Measure Code" := '';
                SalesPrice_GT."Minimum Quantity" := 0;
                SalesPrice_GT."Unit Price" := PrListLine."Reseller Unit Price";
                SalesPrice_GT."Price Includes VAT" := false;
                SalesPrice_GT."Allow Invoice Disc." := true;
                SalesPrice_GT."VAT Bus. Posting Gr. (Price)" := '';
                SalesPrice_GT."Ending Date" := 0D;
                SalesPrice_GT."Allow Line Disc." := true;
                SalesPrice_GT."BET FN Price List Code" := PrListLine."Price List Code";
                SalesPrice_GT."BET FN Origin Price Incl VAT" := 0;
                SalesPrice_GT."BET FN Suggested Retail Price" := PrListLine."Retail rounded Price";
                SalesPrice_GT.Insert();
            end;
    end;
}

