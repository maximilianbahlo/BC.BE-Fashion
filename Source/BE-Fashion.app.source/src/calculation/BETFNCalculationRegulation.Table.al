/// <summary>
/// [calculation]
/// SKe 18.08.2021 - removed code dependencies to obsolete module [price-list-wholesale] #13219.
/// Modules: 
/// </summary>
table 5079391 "BET FN Calculation Regulation"
{
    Caption = 'Calculation Regulation';
    DrillDownPageID = "BET FN Calculation Rgltn Lt";
    LookupPageID = "BET FN Calculation Rgltn Lt";
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = '#27509 Pending removal - will be removed in future updates';
    ObsoleteTag = '22.5';

    fields
    {
        field(1; "Calculation Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(4; "Creating Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creating Date';
        }
        field(5; "Currency Exchange Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Exchange Rate';
        }
        field(6; "Calculation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Type';
            OptionCaption = 'Compl. Purchase,Purchase Work and Material,Purchase Work';
            OptionMembers = "Compl. Purchase","Purchase Work and Material","Purchase Work";
        }
        field(100; "Cost of Material"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost of Material';
        }
        field(101; "Cost of Work per Minute"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost of Work per minute';
        }
        field(102; "Run Time (min)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Run Time (min)';
        }
        field(110; "Cost of Work"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost of Work';
        }
        field(610; "Trader %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Trader %';
        }
        field(620; "Insurance %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Insurance %';
        }
        field(630; "Foreign Transport %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Foreign Transport %';
        }
        field(640; "Duty %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Duty %';
        }
        field(650; "Quota (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quota (LCY)';
        }
        field(660; "National Transport %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'National Transport %';
        }
        field(670; "Finishing (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Finishing (LCY)';
        }
        field(680; "Other Costs %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Other Costs %';
        }
        field(681; "Other Costs Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Other Costs Description';
        }
        field(690; "Plan Profit Wholesalel %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit Wholesalel %';
        }
        field(700; "Plan Surcharge Retail %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Surcharge Retail %';
        }
        field(710; "Plan Profit Tetail DIS %>"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit Tetail DIS %>';
            Description = 'entfällt';
        }
        field(720; "Plan Surcharge Retail DIS %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Surcharge Retail DIS %';
            Description = 'entfällt';
        }
        field(721; "Control Profit DIS %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Control Profit DIS %';
            Description = 'entfällt';
        }
        field(730; "Plan Profit DIS FOB %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit DIS FOB %';
        }
        field(731; "Plan Profit DIS Non EU %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit DIS Non EU %';
        }
        field(732; "Plan Profit DIS EU %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Profit DIS EU %';
        }
        field(740; "Price Group DIS FOB"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group DIS FOB';
            TableRelation = "Customer Price Group";
        }
        field(741; "Price Group DIS Non EU"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group DIS Non EU';
            TableRelation = "Customer Price Group";
        }
        field(742; "Price Group DIS EU"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group DIS EU';
            TableRelation = "Customer Price Group";
        }
    }

    keys
    {
        key(Key1; "Calculation Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
    // PriceListLine_LT: Record "BET FN Price List Ln Whl Sale";
    // NoChangeAllowedErr: Label 'Calculation model "%1" is used in price list "%2", therefor changing is not allowed.', Comment = '%1, %2';
    begin
        // #obsolete [price-list-wholesale] #13219
        // PriceListLine_LT.Reset();
        // PriceListLine_LT.SetRange(PriceListLine_LT."Calculation Model", "Calculation Code");
        // if PriceListLine_LT.Find('-') then
        //     Error(NoChangeAllowedErr, "Calculation Code", PriceListLine_LT."Price List Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    // #obsolete [price-list-wholesale] #13219
    // procedure CalcStep1(var PriceListLine_PT: Record "BET FN Price List Ln Whl Sale")
    // var
    //     ItemCat_LT: Record "Item Category";
    //     CalcModel_LT: Record "BET FN Calculation Regulation";
    //     Item_LT: Record Item;
    //     CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
    //     InvPostGroup_LT: Record "Inventory Posting Group";
    //     TempAmount_L: Decimal;
    // begin
    //     Item_LT.Get(PriceListLine_PT."Item No.");
    //     Item_LT.TestField("Inventory Posting Group");
    //     Item_LT.TestField("Item Category Code");
    //     ItemCat_LT.Get(Item_LT."Item Category Code");
    //     InvPostGroup_LT.Get(Item_LT."Inventory Posting Group");
    //     PriceListLine_PT."Exchange Rate (Planned)" := 0;
    //     PriceListLine_PT."Trader %" := 0;
    //     PriceListLine_PT."Insurance %" := 0;
    //     PriceListLine_PT."Foreign Transport %" := 0;
    //     PriceListLine_PT."Duty %" := 0;
    //     PriceListLine_PT."Quota (LCY)" := 0;
    //     PriceListLine_PT."National Transport %" := 0;
    //     PriceListLine_PT."Finishing (LCY)" := 0;
    //     PriceListLine_PT."Other Costs %" := 0;
    //     PriceListLine_PT."Other Costs Description" := '';
    //     PriceListLine_PT."Plan Profit Wholesalel %" := 0;
    //     PriceListLine_PT."Plan Surcharge Retail %" := 0;
    //     PriceListLine_PT."Plan Profit Tetail DIS %>" := 0;
    //     PriceListLine_PT."Plan Surcharge Retail DIS %" := 0;
    //     PriceListLine_PT."Control Profit DIS %" := 0;
    //     PriceListLine_PT."Plan Profit DIS FOB %" := 0;
    //     PriceListLine_PT."Plan Profit DIS Non EU %" := 0;
    //     PriceListLine_PT."Plan Profit DIS EU %" := 0;

    //     PriceListLine_PT."Calculation Type" := 0;
    //     if Item_LT."Routing No." <> '' then begin
    //         PriceListLine_PT."Cost of Work per Minute" := 0;
    //         PriceListLine_PT."Run Time (min)" := 0;
    //         PriceListLine_PT."Cost of Work" := 0;
    //     end;
    //     if Item_LT."Production BOM No." <> '' then
    //         PriceListLine_PT."Cost of Material" := 0;

    //     PriceListLine_PT."Pr. incl. Trader" := 0;
    //     PriceListLine_PT."Pr. incl. Trader,Insuranc" := 0;
    //     PriceListLine_PT."Pr. incl. Trader,Insur. (LCY)" := 0;
    //     PriceListLine_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)" := 0;
    //     PriceListLine_PT."Pr.inc.Trd,Ins,ForTr,Duty(LCY)" := 0;
    //     PriceListLine_PT."Pr. in State (LCY)" := 0;
    //     PriceListLine_PT."Pr.inState(LCY)inclNat.Trs." := 0;
    //     PriceListLine_PT."Pr.inState(LCY)inclNat.Trs.,Fs" := 0;
    //     PriceListLine_PT."Landed Cost (LCY)" := 0;
    //     PriceListLine_PT."Calc. Reseller Unit Price" := 0;
    //     PriceListLine_PT."RdCalc.ResellerUnitPrice" := 0;
    //     PriceListLine_PT."Reseller Unit Price" := 0;
    //     PriceListLine_PT."Calc. Gross Sales Price" := 0;
    //     PriceListLine_PT."Retail rounded Price (smaller)" := 0;
    //     PriceListLine_PT."Retail rounded Price" := 0;
    //     PriceListLine_PT."Retail rounded Price (bigger)" := 0;
    //     PriceListLine_PT."DIS Retail Price" := 0;
    //     PriceListLine_PT."DIS Retail/Whole Sale" := 0;
    //     PriceListLine_PT."DIS Duty paid" := 0;
    //     PriceListLine_PT."DIS Duty paiDIS Duty paid" := 0;
    //     PriceListLine_PT."Price 21" := 0;
    //     PriceListLine_PT."Calc. DIS FOB" := 0;
    //     PriceListLine_PT."Calc. DIS Non EU" := 0;
    //     PriceListLine_PT."Calc. DIS EU" := 0;
    //     if PriceListLine_PT."Man. DIS FOB" = 0 then
    //         PriceListLine_PT."DIS FOB" := 0;

    //     if PriceListLine_PT."Man. DIS Non EU" = 0 then
    //         PriceListLine_PT."DIS Non EU" := 0;

    //     if PriceListLine_PT."Man. DIS EU" = 0 then
    //         PriceListLine_PT."DIS EU" := 0;

    //     PriceListLine_PT."DIS Non EU" := 0;
    //     PriceListLine_PT."DIS EU" := 0;

    //     PriceListLine_PT."Unit Price incl. Duty" := 0;
    //     PriceListLine_PT."Unit Price excl. Duty" := 0;

    //     PriceListLine_PT."Recalc. Unit Cost (ACY)" := 0;
    //     PriceListLine_PT."Recalc. Unit Cost incl. Trader" := 0;
    //     PriceListLine_PT."Recalc.UC incl.Trader,Insur." := 0;
    //     PriceListLine_PT."Recalc.UC incl.Trdr,Insur(LCY)" := 0;
    //     PriceListLine_PT."Rc.UC incl.Trdr,Insur(LCY)F.Tr" := 0;
    //     PriceListLine_PT."Rc.UCinclTrdrInsurLCYF.Tr,Duty" := 0;
    //     PriceListLine_PT."Recalc. Unit Cost in State" := 0;
    //     PriceListLine_PT."Rc.UCinState(LCY),inclNat.Tr." := 0;
    //     PriceListLine_PT."Rc.UCinStateLCY,inclNat.Tr.,Fs" := 0;
    //     PriceListLine_PT."Recalc. Unit Cost in House" := 0;
    //     PriceListLine_PT."Recalc. Price 11" := 0;
    //     PriceListLine_PT."Recalc. Resellers Unit Cost" := 0;
    //     PriceListLine_PT."Recalc. Whole Sale Profit %" := 0;
    //     PriceListLine_PT."Recalc. Price 14" := 0;
    //     PriceListLine_PT."Recalc. Price 16" := 0;
    //     PriceListLine_PT."Recalc. Price 17" := 0;
    //     PriceListLine_PT."Recalc. Price 18" := 0;
    //     PriceListLine_PT."Recalc. DIS Duty paid" := 0;
    //     PriceListLine_PT."Recalc. DIS Duty unpaid" := 0;
    //     PriceListLine_PT."Recalc. Price 21" := 0;
    //     PriceListLine_PT."Recalc. Price 22" := 0;
    //     PriceListLine_PT."Recalc. Surcharge 1" := 0;
    //     PriceListLine_PT."Recalc. Surcharge 2" := 0;
    //     PriceListLine_PT."Recalc. Surcharge 3" := 0;
    //     PriceListLine_PT."Recalc. Surcharge 4" := 0;
    //     PriceListLine_PT."Recalc. Surcharge 5" := 0;
    //     PriceListLine_PT."Recalc. Surcharge 6" := 0;

    //     if PriceListLine_PT."Calculation Model" <> '' then
    //         if CalcModel_LT.Get(PriceListLine_PT."Calculation Model") then begin
    //             PriceListLine_PT."Currency Code" := CalcModel_LT."Currency Code";
    //             PriceListLine_PT."Calculation Type" := CalcModel_LT."Calculation Type";
    //             case CalcModel_LT."Calculation Type" of
    //                 CalcModel_LT."Calculation Type"::"Compl. Purchase":
    //                     begin
    //                         // Berechnung beginnt erst ab "Unit Cost"
    //                         PriceListLine_PT."Cost of Material" := 0;
    //                         PriceListLine_PT."Cost of Work per Minute" := 0;
    //                         PriceListLine_PT."Run Time (min)" := 0;
    //                         PriceListLine_PT."Cost of Work" := 0;
    //                     end;
    //                 CalcModel_LT."Calculation Type"::"Purchase Work and Material":
    //                     begin
    //                         // Material kommt aus Kalkulationsstückliste
    //                         // Leistung kommt aus Arbeitsplan
    //                         if Item_LT."Production BOM No." <> '' then begin
    //                             PriceListLine_PT."Cost of Material" := CalcCostOfMaterials(PriceListLine_PT."Item No.");
    //                             if PriceListLine_PT."Currency Code" <> '' then
    //                                 PriceListLine_PT."Cost of Material" := CurrencyExchangeRate_LT.ExchangeAmtLCYToFCY(WorkDate(), PriceListLine_PT."Currency Code",
    //                                                                                                             PriceListLine_PT."Cost of Material",
    //                                                                                                             CalcModel_LT."Currency Exchange Rate");
    //                         end;
    //                         if Item_LT."Routing No." <> '' then begin
    //                             PriceListLine_PT."Cost of Work per Minute" := CalcModel_LT."Cost of Work per Minute";
    //                             PriceListLine_PT."Run Time (min)" := CalcCostOfWork(PriceListLine_PT."Item No.");
    //                         end;
    //                         PriceListLine_PT."Cost of Work" := PriceListLine_PT."Cost of Work per Minute" * PriceListLine_PT."Run Time (min)";
    //                         PriceListLine_PT."Direct Unit Cost" := PriceListLine_PT."Cost of Material" + PriceListLine_PT."Cost of Work";
    //                     end;
    //                 CalcModel_LT."Calculation Type"::"Purchase Work":
    //                     begin
    //                         // Material kommt aus Kalkulationsstückliste
    //                         // Leistung wird eingegeben
    //                         if Item_LT."Production BOM No." <> '' then begin
    //                             PriceListLine_PT."Cost of Material" := CalcCostOfMaterials(PriceListLine_PT."Item No.");
    //                             if PriceListLine_PT."Currency Code" <> '' then
    //                                 PriceListLine_PT."Cost of Material" := CurrencyExchangeRate_LT.ExchangeAmtLCYToFCY(WorkDate(), PriceListLine_PT."Currency Code",
    //                                                                                                              PriceListLine_PT."Cost of Material",
    //                                                                                                              CalcModel_LT."Currency Exchange Rate");
    //                         end;
    //                         if Item_LT."Routing No." <> '' then begin
    //                             PriceListLine_PT."Cost of Work per Minute" := CalcModel_LT."Cost of Work per Minute";
    //                             PriceListLine_PT."Run Time (min)" := 0;
    //                         end;
    //                         PriceListLine_PT."Cost of Work" := PriceListLine_PT."Cost of Material" + (PriceListLine_PT."Cost of Work per Minute" *
    //                         PriceListLine_PT."Run Time (min)");
    //                         PriceListLine_PT."Direct Unit Cost" := PriceListLine_PT."Cost of Material" + PriceListLine_PT."Cost of Work";
    //                     end;
    //             end;

    //             PriceListLine_PT."Exchange Rate (Planned)" := CalcModel_LT."Currency Exchange Rate";
    //             PriceListLine_PT."Trader %" := CalcModel_LT."Trader %";
    //             PriceListLine_PT."Insurance %" := CalcModel_LT."Insurance %";
    //             PriceListLine_PT."Foreign Transport %" := CalcModel_LT."Foreign Transport %";
    //             PriceListLine_PT."Duty %" := CalcModel_LT."Duty %";
    //             PriceListLine_PT."Quota (LCY)" := CalcModel_LT."Quota (LCY)";
    //             PriceListLine_PT."National Transport %" := CalcModel_LT."National Transport %";
    //             PriceListLine_PT."Finishing (LCY)" := CalcModel_LT."Finishing (LCY)";
    //             PriceListLine_PT."Other Costs %" := CalcModel_LT."Other Costs %";
    //             PriceListLine_PT."Other Costs Description" := CalcModel_LT."Other Costs Description";
    //             PriceListLine_PT."Plan Profit Wholesalel %" := CalcModel_LT."Plan Profit Wholesalel %";
    //             PriceListLine_PT."Plan Surcharge Retail %" := CalcModel_LT."Plan Surcharge Retail %";
    //             PriceListLine_PT."Plan Profit Tetail DIS %>" := CalcModel_LT."Plan Profit Tetail DIS %>";
    //             PriceListLine_PT."Plan Surcharge Retail DIS %" := CalcModel_LT."Plan Surcharge Retail DIS %";
    //             PriceListLine_PT."Control Profit DIS %" := CalcModel_LT."Control Profit DIS %";
    //             PriceListLine_PT."Plan Profit DIS FOB %" := CalcModel_LT."Plan Profit DIS FOB %";
    //             PriceListLine_PT."Plan Profit DIS Non EU %" := CalcModel_LT."Plan Profit DIS Non EU %";
    //             PriceListLine_PT."Plan Profit DIS EU %" := CalcModel_LT."Plan Profit DIS EU %";

    //             if PriceListLine_PT."Currency Code" <> CalcModel_LT."Currency Code" then
    //                 PriceListLine_PT."Exchange Rate (Planned)" := 1;

    //             if PriceListLine_PT."Direct Unit Cost" <> 0 then begin
    //                 // Ausland
    //                 PriceListLine_PT."Pr. incl. Trader" := PriceListLine_PT."Direct Unit Cost" * (1 + PriceListLine_PT."Trader %" / 100);
    //                 TempAmount_L := PriceListLine_PT."Direct Unit Cost" * (PriceListLine_PT."Insurance %" / 100);
    //                 PriceListLine_PT."Pr. incl. Trader,Insuranc" := PriceListLine_PT."Pr. incl. Trader" + TempAmount_L;
    //                 PriceListLine_PT."Pr. incl. Trader,Insur. (LCY)" := CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
    //                                                                                               PriceListLine_PT."Currency Code",
    //                                                                                               PriceListLine_PT."Pr. incl. Trader,Insuranc",
    //                                                                                               1 / PriceListLine_PT."Exchange Rate (Planned)");
    //                 PriceListLine_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)" := PriceListLine_PT."Pr. incl. Trader,Insur. (LCY)"
    //                                                                     * (1 + PriceListLine_PT."Foreign Transport %" / 100);
    //                 PriceListLine_PT."Pr.inc.Trd,Ins,ForTr,Duty(LCY)" := PriceListLine_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)"
    //                                                                      * (1 + PriceListLine_PT."Duty %" / 100);
    //                 PriceListLine_PT."Pr. in State (LCY)" := PriceListLine_PT."Pr.inc.Trd,Ins,ForTr,Duty(LCY)" + PriceListLine_PT."Quota (LCY)";
    //                 // Inland
    //                 PriceListLine_PT."Pr.inState(LCY)inclNat.Trs." := PriceListLine_PT."Pr. in State (LCY)" * (1 + PriceListLine_PT."National Transport %" / 100);
    //                 PriceListLine_PT."Pr.inState(LCY)inclNat.Trs.,Fs" := PriceListLine_PT."Pr.inState(LCY)inclNat.Trs." + PriceListLine_PT."Finishing (LCY)";

    //                 TempAmount_L := PriceListLine_PT."Pr. in State (LCY)" * (PriceListLine_PT."Other Costs %" / 100);
    //                 PriceListLine_PT."Landed Cost (LCY)" := PriceListLine_PT."Pr.inState(LCY)inclNat.Trs.,Fs" + TempAmount_L;
    //                 PriceListLine_PT."Calc. Reseller Unit Price" := PriceListLine_PT."Landed Cost (LCY)" * 100
    //                                                                 / (100 - PriceListLine_PT."Plan Profit Wholesalel %");
    //                 PriceListLine_PT."RdCalc.ResellerUnitPrice" := Round(PriceListLine_PT."Landed Cost (LCY)" * 1
    //                                                                / (100 - PriceListLine_PT."Plan Profit Wholesalel %") * 100, 0.1);
    //                 if PriceListLine_PT."Man. Calc. Reseller Unit Price" <> 0 then
    //                     PriceListLine_PT."Reseller Unit Price" := PriceListLine_PT."Man. Calc. Reseller Unit Price"
    //                 else
    //                     PriceListLine_PT."Reseller Unit Price" := PriceListLine_PT."RdCalc.ResellerUnitPrice";

    //                 PriceListLine_PT."Price 21" := CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
    //                                                                                        PriceListLine_PT."Currency Code",
    //                                                                                        PriceListLine_PT."Pr. incl. Trader",
    //                                                                                        1 / PriceListLine_PT."Exchange Rate (Planned)");
    //                 PriceListLine_PT."Calc. DIS FOB" := Round(PriceListLine_PT."Price 21" * 100
    //                                                     / (100 - PriceListLine_PT."Plan Profit DIS FOB %"), 0.1);
    //                 PriceListLine_PT."Calc. DIS Non EU" := Round(PriceListLine_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)" * 100
    //                                                        / (100 - PriceListLine_PT."Plan Profit DIS Non EU %"), 0.1);
    //                 PriceListLine_PT."Calc. DIS EU" := Round(PriceListLine_PT."Pr. in State (LCY)" * 100
    //                                                    / (100 - PriceListLine_PT."Plan Profit DIS EU %"), 0.1);
    //                 PriceListLine_PT."DIS FOB" := PriceListLine_PT."Calc. DIS FOB";
    //                 PriceListLine_PT."DIS Non EU" := PriceListLine_PT."Calc. DIS Non EU";
    //                 PriceListLine_PT."DIS EU" := PriceListLine_PT."Calc. DIS EU";

    //                 PriceListLine_PT."Unit Price incl. Duty" := PriceListLine_PT."Landed Cost (LCY)";
    //                 PriceListLine_PT."Unit Price excl. Duty" := PriceListLine_PT."Landed Cost (LCY)"
    //                                                             - (PriceListLine_PT."Pr.inc.Trd,Ins,ForTr,Duty(LCY)"
    //                                                                - PriceListLine_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)");
    //                 // Weiterechnen nach manueller "Händler EK-Preis" -Eingabe
    //                 CalcStep2(PriceListLine_PT);
    //                 // Rückwärts:
    //                 CalcRetour(PriceListLine_PT);
    //             end;
    //         end;

    // end;

    // #obsolete [price-list-wholesale] #13219
    // procedure CalcStep2(var PriceListLine2_PT: Record "BET FN Price List Ln Whl Sale")
    // var
    //     ItemCat_LT: Record "Item Category";
    //     RoundPriceHead_LT: Record "BET FN Rounded Prices Header";
    //     RoundPriceLine_LT: Record "BET FN Rounded Prices Line";
    // begin
    //     ItemCat_LT.Get(PriceListLine2_PT."Item Category Code");

    //     PriceListLine2_PT."Calc. Gross Sales Price" := PriceListLine2_PT."Reseller Unit Price"
    //                                                    * (1 + PriceListLine2_PT."Plan Surcharge Retail %" / 100);
    //     PriceListLine2_PT."Retail rounded Price" := RoundPriceHead_LT.GetRoundedPrice(ItemCat_LT."BET FN Rounded Prices Code",
    //                                                                                   PriceListLine2_PT."Calc. Gross Sales Price");
    //     if PriceListLine2_PT."Retail rounded Price" <> 0 then begin
    //         // kleiner
    //         RoundPriceLine_LT.Reset();
    //         RoundPriceLine_LT.SetCurrentKey(RoundPriceLine_LT."Rounded Price Code", RoundPriceLine_LT."Price On Label");
    //         RoundPriceLine_LT.SetFilter(RoundPriceLine_LT."Price On Label", '<%1', PriceListLine2_PT."Retail rounded Price");
    //         if RoundPriceLine_LT.Find('+') then
    //             PriceListLine2_PT."Retail rounded Price (smaller)" := RoundPriceLine_LT."Price On Label"
    //         else
    //             PriceListLine2_PT."Retail rounded Price (smaller)" := 0;

    //         // größer
    //         RoundPriceLine_LT.SetFilter(RoundPriceLine_LT."Price On Label", '>%1', PriceListLine2_PT."Retail rounded Price");
    //         if RoundPriceLine_LT.Find('-') then
    //             PriceListLine2_PT."Retail rounded Price (bigger)" := RoundPriceLine_LT."Price On Label"
    //         else
    //             PriceListLine2_PT."Retail rounded Price (bigger)" := 0;
    //     end;
    //     PriceListLine2_PT."DIS Retail Price" := PriceListLine2_PT."Retail rounded Price"
    //                                             / (100 + PriceListLine2_PT."Plan Surcharge Retail DIS %") * 100;
    //     PriceListLine2_PT."DIS Retail/Whole Sale" := PriceListLine2_PT."DIS Retail Price"
    //                                                  * (100 - PriceListLine2_PT."Plan Profit Tetail DIS %>") / 100;
    //     PriceListLine2_PT."DIS Duty paid" := Round(PriceListLine2_PT."DIS Retail/Whole Sale", 0.1);
    //     PriceListLine2_PT."DIS Duty paiDIS Duty paid" := PriceListLine2_PT."DIS Duty paid"
    //                                                      / (100 + PriceListLine2_PT."Duty %") * 100;

    //     if PriceListLine2_PT."Recalc. Gross Sales Price" = 0 then
    //         PriceListLine2_PT."Recalc. Gross Sales Price" := PriceListLine2_PT."Retail rounded Price";

    //     if PriceListLine2_PT."Man. DIS FOB" <> 0 then
    //         PriceListLine2_PT."DIS FOB" := PriceListLine2_PT."Man. DIS FOB"
    //     else
    //         PriceListLine2_PT."DIS FOB" := PriceListLine2_PT."Calc. DIS FOB";

    //     if PriceListLine2_PT."Man. DIS Non EU" <> 0 then
    //         PriceListLine2_PT."DIS Non EU" := PriceListLine2_PT."Man. DIS Non EU"
    //     else
    //         PriceListLine2_PT."DIS Non EU" := PriceListLine2_PT."Calc. DIS Non EU";

    //     if PriceListLine2_PT."Man. DIS EU" <> 0 then
    //         PriceListLine2_PT."DIS EU" := PriceListLine2_PT."Man. DIS EU"
    //     else
    //         PriceListLine2_PT."DIS EU" := PriceListLine2_PT."Calc. DIS EU";

    //     // zusätzliche Aufschläge
    //     PriceListLine2_PT."Recalc. Surcharge 1" := Round(PriceListLine2_PT."Retail rounded Price (smaller)" / PriceListLine2_PT.
    //     "Reseller Unit Price" * 100 - 100, 1);
    //     PriceListLine2_PT."Recalc. Surcharge 3" := Round(PriceListLine2_PT."Retail rounded Price (bigger)" / PriceListLine2_PT.
    //     "Reseller Unit Price" * 100 - 100, 1);


    //     PriceListLine2_PT."Recalc. Surcharge 4" := -Round(PriceListLine2_PT."Price 21" / PriceListLine2_PT."DIS FOB" * 100 - 100, 1);
    //     PriceListLine2_PT."Recalc. Surcharge 5" := -Round(PriceListLine2_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)"
    //                                                      / PriceListLine2_PT."DIS Non EU" * 100 - 100, 1);
    //     PriceListLine2_PT."Recalc. Surcharge 6" := -Round(PriceListLine2_PT."Pr. in State (LCY)"
    //                                                      / PriceListLine2_PT."DIS EU" * 100 - 100, 1);
    // end;

    // procedure CalcRetour(var CalcBackLine_PT: Record "BET FN Price List Ln Whl Sale")
    // var
    //     CurrencyExchRate_LT: Record "Currency Exchange Rate";
    // begin
    //     CalcBackLine_PT."Recalc. Unit Cost (ACY)" := 0;
    //     CalcBackLine_PT."Recalc. Unit Cost incl. Trader" := 0;
    //     CalcBackLine_PT."Recalc.UC incl.Trader,Insur." := 0;
    //     CalcBackLine_PT."Recalc.UC incl.Trdr,Insur(LCY)" := 0;
    //     CalcBackLine_PT."Rc.UC incl.Trdr,Insur(LCY)F.Tr" := 0;
    //     CalcBackLine_PT."Rc.UCinclTrdrInsurLCYF.Tr,Duty" := 0;
    //     CalcBackLine_PT."Recalc. Unit Cost in State" := 0;
    //     CalcBackLine_PT."Rc.UCinState(LCY),inclNat.Tr." := 0;
    //     CalcBackLine_PT."Rc.UCinStateLCY,inclNat.Tr.,Fs" := 0;
    //     CalcBackLine_PT."Recalc. Unit Cost in House" := 0;
    //     CalcBackLine_PT."Recalc. Price 11" := 0;
    //     CalcBackLine_PT."Recalc. Resellers Unit Cost" := 0;
    //     CalcBackLine_PT."Recalc. Whole Sale Profit %" := 0;
    //     CalcBackLine_PT."Recalc. Price 14" := 0;
    //     CalcBackLine_PT."Recalc. Price 16" := 0;
    //     CalcBackLine_PT."Recalc. Price 17" := 0;
    //     CalcBackLine_PT."Recalc. Price 18" := 0;
    //     CalcBackLine_PT."Recalc. DIS Duty paid" := 0;
    //     CalcBackLine_PT."Recalc. DIS Duty unpaid" := 0;
    //     CalcBackLine_PT."Recalc. Price 21" := 0;
    //     CalcBackLine_PT."Recalc. Price 22" := 0;

    //     CalcBackLine_PT."Recalc. Resellers Unit Cost" := CalcBackLine_PT."Recalc. Gross Sales Price"
    //                                                      / (100 + CalcBackLine_PT."Plan Surcharge Retail %") * 100;
    //     CalcBackLine_PT."Recalc. Unit Cost in House" := CalcBackLine_PT."Recalc. Resellers Unit Cost"
    //                                                     * (100 - CalcBackLine_PT."Plan Profit Wholesalel %") / 100;
    //     CalcBackLine_PT."Rc.UCinStateLCY,inclNat.Tr.,Fs" := CalcBackLine_PT."Recalc. Unit Cost in House"
    //                                                         / (100 + CalcBackLine_PT."Other Costs %") * 100;
    //     CalcBackLine_PT."Rc.UCinState(LCY),inclNat.Tr." := CalcBackLine_PT."Rc.UCinStateLCY,inclNat.Tr.,Fs"
    //                                                     - CalcBackLine_PT."Finishing (LCY)";
    //     CalcBackLine_PT."Recalc. Unit Cost in State" := CalcBackLine_PT."Rc.UCinState(LCY),inclNat.Tr."
    //                                                     / (100 + CalcBackLine_PT."National Transport %") * 100;
    //     CalcBackLine_PT."Rc.UCinclTrdrInsurLCYF.Tr,Duty" := CalcBackLine_PT."Recalc. Unit Cost in State"
    //                                                      - CalcBackLine_PT."Quota (LCY)";
    //     CalcBackLine_PT."Rc.UC incl.Trdr,Insur(LCY)F.Tr" := CalcBackLine_PT."Rc.UCinclTrdrInsurLCYF.Tr,Duty"
    //                                                      / (100 + CalcBackLine_PT."Duty %") * 100;
    //     CalcBackLine_PT."Recalc.UC incl.Trdr,Insur(LCY)" := CalcBackLine_PT."Rc.UC incl.Trdr,Insur(LCY)F.Tr"
    //                                                      / (100 + CalcBackLine_PT."Foreign Transport %") * 100;
    //     CalcBackLine_PT."Recalc.UC incl.Trader,Insur." := CurrencyExchRate_LT.ExchangeAmtLCYToFCY(WorkDate(),
    //                                                                                 CalcBackLine_PT."Currency Code",
    //                                                                                 CalcBackLine_PT."Recalc.UC incl.Trdr,Insur(LCY)",
    //                                                                                 1 / CalcBackLine_PT."Exchange Rate (Planned)");
    //     CalcBackLine_PT."Recalc. Unit Cost incl. Trader" := CalcBackLine_PT."Recalc.UC incl.Trader,Insur."
    //                                                       / (100 + CalcBackLine_PT."Insurance %") * 100;
    //     CalcBackLine_PT."Recalc. Unit Cost (ACY)" := CalcBackLine_PT."Recalc. Unit Cost incl. Trader"
    //                                               / (100 + CalcBackLine_PT."Trader %") * 100;

    //     CalcBackLine_PT."Recalc. DIS Duty paid" := CalcBackLine_PT."Pr. in State (LCY)" * 100
    //                                             / (100 - CalcBackLine_PT."Control Profit DIS %");
    //     CalcBackLine_PT."Recalc. DIS Duty unpaid" := CalcBackLine_PT."Pr.inc.Trad,Ins.,For.Tr.(LCY)" * 100
    //                                               / (100 - CalcBackLine_PT."Control Profit DIS %");

    //     CalcBackLine_PT."Recalc. Surcharge 2" := Round(CalcBackLine_PT."Recalc. Gross Sales Price"
    //                                                 / CalcBackLine_PT."Reseller Unit Price" * 100 - 100, 1);
    //     // Großhandlesmarge kontrollgerechnet
    //     if CalcBackLine_PT."Recalc. Resellers Unit Cost" = 0 then
    //         CalcBackLine_PT."Recalc. Whole Sale Profit %" := 0
    //     else
    //         CalcBackLine_PT."Recalc. Whole Sale Profit %" := Round(100 - (CalcBackLine_PT."Landed Cost (LCY)" / CalcBackLine_PT."Recalc. Resellers Unit Cost") * 100);

    // end;

    // procedure CalcCostOfWork(ItemNo_P: Code[20]) MinutesToWork: Decimal
    // var
    //     RoutingHead_LT: Record "Routing Header";
    //     RoutingLine_LT: Record "Routing Line";
    //     ItemTab_LT: Record Item;
    // begin
    //     MinutesToWork := 0;
    //     if ItemTab_LT.Get(ItemNo_P) then begin
    //         if ItemTab_LT."Routing No." <> '' then begin
    //             if RoutingHead_LT.Get(ItemTab_LT."Routing No.") then begin
    //                 RoutingLine_LT.SetRange(RoutingLine_LT."Routing No.", RoutingHead_LT."No.");
    //                 if RoutingLine_LT.Find('-') then
    //                     repeat
    //                         MinutesToWork := MinutesToWork + RoutingLine_LT."Run Time";
    //                     until RoutingLine_LT.Next() = 0;
    //             end;
    //         end;
    //     end;
    // end;

    procedure CalcCostOfMaterials(ItemNo_P: Code[20]) CostOfMatMW: Decimal
    // var
    //     ItemTab_LT: Record Item;
    begin
        /*
        CostOfMatMW := 0;
        if ItemTab_LT.Get(ItemNo_P) then begin
          if ModelCalculationHead.Get(ItemTab_LT."No.") then begin
            ModelCalculationHead.CalcFields(ModelCalculationHead."Total BOM Amount (LCY) 1");
            CostOfMatMW := ModelCalculationHead."Total BOM Amount (LCY) 1";
          end;
        end;
        */

    end;
}

