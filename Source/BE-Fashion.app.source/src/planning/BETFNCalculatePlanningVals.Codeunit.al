/// <summary>
/// [planning]
/// Modules: 
/// </summary>
codeunit 5138636 "BET FN Calculate Planning Vals"
{
    // //### letzte Änderung
    // //###
    // //### 070731 : bei Berechnung ohne Beständen werden evtl. berechnete Bestände auf Limit gerechnet
    // //### 070806 : fixe Kalkulationen bei Eingabe von VK/EK Umsatz und VK/EK Limit nicht beu berechnen
    // //### 070918 : bei Aktualisierung der Kontrollbelege Bestände lassen!
    // //### 071123 : Zugänge und Umlagerungen mit beachten!
    // //### 071123 : Lageränderung
    // //### 090615 : Endbestand wird direkt ermittelt und nicht aus AB/Umsatz/We errechnet


    trigger OnRun()
    begin
    end;

    var
        PlanDoc_GT: Record "BET FN Planning Document";
        DepMatrix_GT: Record "BET FN Planning Document";
        BoolVar_G: Boolean;
        PricesMustBeGreaterThanZeroErr: Label 'Preise müssen größer als 0 sein.';
        PriceChangeMustNotBeZeroErr: Label 'Preisänderung %1 muß < 100 sein.', Comment = '%1';
        FixAmountMustNotBeZeroErr: Label 'Fixierte Menge %1 darf nicht 0 sein.', Comment = '%1';
        FixValueMustNotBeZeroErr: Label 'Fixierter Wert %1 darf nicht 0 sein.', Comment = '%1';
        NegativeInventoryNotPossibleErr: Label 'Negativer Bestand ist nicht zulässig.';
        FixPriceMustNotBeZeroErr: Label 'Fixierter Preis %1 darf nicht 0 sein.', Comment = '%1';

    [Scope('OnPrem')]
    procedure EnterFromViewTable(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    var
        PlanningOrderNotFoundErr: Label 'Planungsbeleg nicht gefunden.';
    begin
        PlanDoc_GT.Get(PlanView_RT."Planning Document No.");
        //### 13.04.07: Berechnungsvorschriften nicht mehr pro Ebene sondern pro Beleg:
        if not DepMatrix_GT.Get(PlanView_RT."Planning Document No.") then    //### DepMatrix = PlanDoc
            Error(PlanningOrderNotFoundErr);

        case PlanDoc_GT."Document Type" of
            PlanDoc_GT."Document Type"::"Planning Document":
                begin
                    StartCalculation(PlanView_RT, FieldNo_P, CurrFieldNo_P, PlanView_xRec_VP);
                end;
            PlanDoc_GT."Document Type"::"Control Document":
                begin
                    //StartCalculationControlDoc(PlanView_RT, FieldNoLoc_P, CurrFieldNoLoc_P, PlanView_xRec_VP);
                    StartCalculation(PlanView_RT, FieldNo_P, CurrFieldNo_P, PlanView_xRec_VP);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure StartCalculation(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    var
        EB_old_L: Decimal;
        EB_new_L: Decimal;
        TotalSalesAmount_L: Decimal;
        StartInventoryInsertNotAllowedErr: Label 'It is not allowed to insert start inventory here.';
    begin
        //### bei true: Berechnung von Umsatz, WE und EB je nach Einstellung im Beleg; false: Standard (WE)

        if FieldNo_P = CurrFieldNo_P then
            BoolVar_G := true
        else
            BoolVar_G := false;

        case FieldNo_P of
            //##########
            //### VK ###
            //##########
            2010:
                //### Plan VK Umsatz
                begin
                    CalcTotalPlanSalesAmount(PlanView_RT, true);
                    //### BEDAV ASH 160107 : %-Anteil neu berechnen (Basis: PlanCube)
                    //### 070806
                    //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                    case DepMatrix_GT."Sales Value (Margin)" of
                        DepMatrix_GT."Sales Value (Margin)"::"Cost Value":
                            //### EK Umsatz berechnen:
                            begin
                                //### berechne EK, VK PÄ aus Kalk und PÄ:
                                //### EK:
                                if PlanView_RT."Plan Sales Amount" <> 0 then begin
                                    BerechneEKausVKundSP(PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Calc. Sales %");
                                    //### BEDAV LINK 120326
                                end else
                                    ;
                                //IF "Plan Cost of Sales" <> 0 THEN
                                //  Error(Text008);
                                //### VK PÄ aus Kalk:
                                //### BEDAV LINK 120326:
                                BerechneVKausEKundSP(PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales incl. Disc. %");

                                PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
                                Berechne_VK_int(PlanView_RT);
                            end;

                        DepMatrix_GT."Sales Value (Margin)"::Margin:
                            begin
                                Berechne_PÄ_int(PlanView_RT, 2010);
                                if FieldNo_P = CurrFieldNo_P then
                                    VKBerechneAusUmsatz(PlanView_RT);
                                //### Änd. v. Umsatz: WE oder EB berechnen?
                                Berechne_VK_int(PlanView_RT);
                            end;
                    end;
                end;

            2011:
                //### Plan VK Umsatz Teuerung/Korrektur %
                begin
                    if PlanView_RT."Ref. Sales Amount" <> 0 then begin
                        PlanView_RT."Plan Sales Amount" := (PlanView_RT."Plan Sal. Am. Difference %" + 100) * PlanView_RT."Ref. Sales Amount" / 100;

                        StartCalculation(PlanView_RT, 2010, 2010, PlanView_xRec_VP);
                    end;
                end;

            2012:
                //### Plan VK Umsatz mit PÄ
                begin
                    Berechne_PÄ_int(PlanView_RT, 2012);
                    if BoolVar_G then
                        VKBerechneAusUmsatz(PlanView_RT);
                    //### bei PÄ nicht mehr EK berechnen, sondern _immer_ Kalkulation:
                    Berechne_WE_Kalk(PlanView_RT);
                end;
            //### BEDAV ASH 160107... : "Plan Sales Percentage" --> Umsatz neu berechnen und Umsatzeingabe simulieren
            2016:
                begin
                    TotalSalesAmount_L := CalcTotalPlanSalesAmount(PlanView_RT, false);
                    PlanView_RT."Plan Sales Amount" := TotalSalesAmount_L * PlanView_RT."Plan Sales Percentage" / 100;
                    StartCalculation(PlanView_RT, 2010, 2010, PlanView_xRec_VP);
                end;
            //### ...BEDAV ASH 160107
            2020:
                //### Plan VK Umsatz PÄ
                begin
                    Berechne_PÄ_int(PlanView_RT, 2020);
                    "PlanPÄ%"(PlanView_RT);
                    //### "Plan VK Umsatz PÄ %"  (aus pä + umsatz mit pä)
                    if BoolVar_G then
                        VKBerechneAusUmsatz(PlanView_RT);
                    //### bei PÄ nicht mehr EK berechnen, sondern _immer_ Kalkulation:
                    Berechne_WE_Kalk(PlanView_RT);
                end;

            2021:
                //### Plan VK Umsatz PÄ %
                begin
                    if PlanView_RT."Plan Sales Discount %" >= 100 then
                        Error(PriceChangeMustNotBeZeroErr, '%')
                    else begin
                        Berechne_PÄ_int(PlanView_RT, 2021);
                        PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
                        if BoolVar_G then
                            VKBerechneAusUmsatz(PlanView_RT);
                        //### bei PÄ nicht mehr EK berechnen, sondern _immer_ Kalkulation:
                        Berechne_WE_Kalk(PlanView_RT);
                    end;
                end;

            2030:
                //### Plan Anfangsbestand VK
                begin
                    if (CurrFieldNo_P = FieldNo_P) and
                       (PlanView_RT.Date <> 0D) and
                       (not PlanView_RT."First Month") then
                        Error(StartInventoryInsertNotAllowedErr);
                    Berechne_VK_int(PlanView_RT);
                end;

            2031:
                //###  Plan Endbestand VK
                begin
                    PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Closing Inv." - PlanView_RT."Plan Sales Init. Inv." + PlanView_RT."Plan Sales Amount" +
                                            PlanView_RT."Plan Sales Discount" + PlanView_RT."Plan Gross Sales Pr. Reduction";
                    // - "Plan VK Lageränderung";
                    Berechne_VK_int(PlanView_RT);
                end;

            2032:
                //### Plan Lageränderung VK
                begin
                    if (PlanView_RT."Plan Sales Init. Inv." + PlanView_RT."Plan Sales Inv. Change") > 0 then
                        PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Inv. Change" + PlanView_RT."Plan Sales Amount" + PlanView_RT."Plan Sales Discount" + PlanView_RT."Plan Gross Sales Pr. Reduction"
                    else
                        Error(NegativeInventoryNotPossibleErr);
                    Berechne_VK_int(PlanView_RT);
                end;

            2040:
                //### Plan BPA VK
                begin
                    Berechne_VK_int(PlanView_RT);
                end;

            2041:
                //### Plan BPA VK %
                begin
                    PlanView_RT."Plan Gross Sales Pr. Reduction" := PlanView_RT."Plan Sales Amount" * PlanView_RT."Plan Gross Sales Pr. Red. %" / 100;
                    Berechne_VK_int(PlanView_RT);
                end;

            2050:
                //### Plan WE (Limit) VK
                begin
                    if FieldNo_P = CurrFieldNo_P then begin
                        //### 070806 : Berechnung ohne Bestände
                        //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                        if PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand then begin
                            case DepMatrix_GT."Sales Value (Margin)" of
                                DepMatrix_GT."Sales Value (Margin)"::"Cost Value":
                                    //### EK Umsatz berechnen:
                                    begin
                                        //### berechne EK Limit, EK Umsatz, VK Umsatz, VK Umsatz mit PÄ, PÄ:
                                        //### EK Limit:
                                        if PlanView_RT."Plan Sales Am. Purchase" <> 0 then begin
                                            //### BEDAV LINK 120326:
                                            BerechneEKausVKundSP(PlanView_RT."Plan Cost Am. Purchase", PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Calc. Purchase %");
                                        end else
                                            if PlanView_RT."Plan Cost Am. Purchase" <> 0 then
                                                Error(FixValueMustNotBeZeroErr);
                                        //### EK Umsatz:
                                        PlanView_RT."Plan Cost of Sales" := PlanView_RT."Plan Cost Am. Purchase";
                                        //### VK Umsatz:
                                        if PlanView_RT."Plan Cost of Sales" <> 0 then begin
                                            //### BEDAV LINK 120326:
                                            BerechneVKausEKundSP(PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales %");
                                        end else
                                            if PlanView_RT."Plan Sales Amount" <> 0 then
                                                Error(FixValueMustNotBeZeroErr);
                                        //### VK PÄ aus Kalk:
                                        //### BEDAV LINK 120326:
                                        BerechneVKausEKundSP(PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales incl. Disc. %");
                                        PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
                                    end;
                                DepMatrix_GT."Sales Value (Margin)"::Margin:
                                    begin
                                        VKBerechneAusWE(PlanView_RT);
                                        Berechne_VK_int(PlanView_RT);
                                    end;
                            end;

                        end else begin
                            VKBerechneAusWE(PlanView_RT);
                            Berechne_VK_int(PlanView_RT);
                        end;
                    end;
                end;


            //##############
            //### Mengen ###
            //##############
            2110:
                //### Plan Menge Umsatz
                Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);

            2111:
                //### Plan Menge Umsatz Entw. %
                begin
                    if PlanView_RT."Ref. Qty. Sale" <> 0 then begin
                        //### nur wenn Vergleichsdaten vorhanden
                        PlanView_RT."Plan Qty. Sale" := PlanView_RT."Ref. Qty. Sale" + (PlanView_RT."Ref. Qty. Sale" * PlanView_RT."Plan Qty. Sale Diff. %" / 100);
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end else
                        PlanView_RT."Plan Qty. Sale Diff. %" := 0;
                end;

            2130:
                //### Plan Anfangsbestand Menge
                begin
                    if (CurrFieldNo_P = FieldNo_P) and
                       (PlanView_RT.Date <> 0D) and
                       (not PlanView_RT."First Month") then
                        Error(StartInventoryInsertNotAllowedErr);
                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                end;

            2131:
                //### Plan Menge Endbestand
                begin
                    PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Qty. Closing Inv." - PlanView_RT."Plan Qty. Init. Inv." + PlanView_RT."Plan Qty. Sale";
                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                end;

            2132:
                //### Plan Menge Lageränderung
                begin
                    if (PlanView_RT."Plan Qty. Init. Inv." + PlanView_RT."Plan Qty. Inv. Change") > 0 then
                        PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Qty. Inv. Change" + PlanView_RT."Plan Qty. Sale"
                    else
                        Error(NegativeInventoryNotPossibleErr);
                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                end;

            2133:
                //### Plan Menge Endbestand %
                begin
                    PlanView_RT."Plan Qty. Purchase" := (PlanView_RT."Plan Qty. Closing Inv. %" / 100 * PlanView_RT."Plan Qty. Sale")
                                                - PlanView_RT."Plan Qty. Init. Inv." + PlanView_RT."Plan Qty. Sale";
                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                end;

            2150:
                //### Plan Menge WE (Limit)
                begin
                    if BoolVar_G then begin
                        MengeBerechneAusWE(PlanView_RT);
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end;
                end;


            //##########
            //### EK ###
            //##########

            2210:
                //### Plan Umsatz EK
                begin
                    //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                    case DepMatrix_GT."Cost Value (Margin)" of
                        DepMatrix_GT."Cost Value (Margin)"::"Sales Value":
                            //### VK Umsatz berechnen:
                            begin
                                //### berechne VK, VK PÄ aus Kalk und PÄ:
                                //### VK:
                                if PlanView_RT."Plan Cost of Sales" <> 0 then begin
                                    //### BEDAV LINK 120326:
                                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales %");
                                end else
                                    ;
                                //IF "Plan Sales Amount" <> 0 THEN
                                //  Error(Text008);
                                //### VK PÄ aus Kalk:
                                //### BEDAV LINK 120326:
                                BerechneVKausEKundSP(PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales incl. Disc. %");
                                PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;

                        DepMatrix_GT."Cost Value (Margin)"::Margin:
                            begin
                                CheckValidityEK(PlanView_RT, PlanView_xRec_VP);
                                // ....
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;

                end;

            2230:
                //### Plan Anfangsbestand EK
                begin
                    if (CurrFieldNo_P = FieldNo_P) and
                       (PlanView_RT.Date <> 0D) and
                       (not PlanView_RT."First Month") then
                        Error(StartInventoryInsertNotAllowedErr);

                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                end;

            2231:
                //### Plan Endbestand EK
                begin
                    PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Cost Closing Inv." - PlanView_RT."Plan Cost Init. Inv." + PlanView_RT."Plan Cost of Sales";
                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                end;

            2232:
                //### Plan Lageränderung EK
                begin
                    //### wenn VK-Limit=0 und Kalk.>0 dann Fehlermeldung:
                    if (PlanView_RT."Plan Sales Am. Purchase" = 0) and (PlanView_RT."Plan Calc. Purchase %" > 0) then begin
                        Message(FixValueMustNotBeZeroErr);
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                    end;

                    if (PlanView_RT."Plan Cost Init. Inv." + PlanView_RT."Plan Cost Inv. Change") > 0 then
                        PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Cost Inv. Change" + PlanView_RT."Plan Cost of Sales"
                    else
                        Error(NegativeInventoryNotPossibleErr);
                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                end;

            2250:
                //### Plan WE (Limit) EK
                begin
                    if FieldNo_P = CurrFieldNo_P then begin
                        //### 070806 : Berechnung ohne Bestände
                        //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                        if PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand then begin
                            case DepMatrix_GT."Cost Value (Margin)" of
                                DepMatrix_GT."Cost Value (Margin)"::"Sales Value":
                                    //### EK Umsatz berechnen:
                                    begin
                                        //### berechne EK Umsatz, VK Limit, VK Umsatz, VK Umsatz mit PÄ, PÄ:
                                        //### EK Umsatz:
                                        PlanView_RT."Plan Cost of Sales" := PlanView_RT."Plan Cost Am. Purchase";
                                        //### VK Umsatz:
                                        if PlanView_RT."Plan Cost of Sales" <> 0 then begin
                                            //### BEDAV LINK 120326:
                                            BerechneVKausEKundSP(PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales %");
                                        end else
                                            if PlanView_RT."Plan Sales Amount" <> 0 then
                                                Error(FixValueMustNotBeZeroErr);
                                        //### VK PÄ aus Kalk:
                                        //### BEDAV LINK 120326:
                                        BerechneVKausEKundSP(PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales incl. Disc. %");
                                        PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
                                    end;
                                DepMatrix_GT."Sales Value (Margin)"::Margin:
                                    begin
                                        EKBerechneAusWE(PlanView_RT);
                                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                    end;
                            end;
                        end else begin
                            EKBerechneAusWE(PlanView_RT);
                            Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                        end;
                    end;
                end;


            //##############
            //### Preise ###
            //##############

            
            //#################
            //### VK-Preise ###
            //#################
            2310:
                //### Plan d. VKP Umsatz
                begin
                    if PlanView_RT."Plan S.Price Sales" <= 0 then
                        Error(PricesMustBeGreaterThanZeroErr);
                    //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                    if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Cost Value" then
                        //"Plan d.EKP Umsatz" := 100 * "Plan d.VKP Umsatz" / ("Plan Sp% Umsatz" + 100);
                        //### BEDAV LINK 120326:
                        BerechneEKausVKundSP(PlanView_RT."Plan P.Price Sales", PlanView_RT."Plan S.Price Sales", PlanView_RT."Plan Calc. Sales %");
                    case DepMatrix_GT."Sales Price" of
                        //### Berechne VK:
                        DepMatrix_GT."Sales Price"::"Sales Value":
                            begin
                                if PlanView_RT."Plan Qty. Sale" <> 0 then
                                    PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan S.Price Sales" * PlanView_RT."Plan Qty. Sale"
                                else
                                    if PlanView_RT."Plan Sales Amount" = 0 then
                                        PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan S.Price Sales" * PlanView_RT."Plan Qty. Sale"
                                    else
                                        Error(FixAmountMustNotBeZeroErr, '(VK Umsatz)');
                                //### bei Menge=0 und Wert<>0 : Fehlerm. (verhindert Überschreiben d. Wertes)
                                if BoolVar_G then
                                    VKBerechneAusUmsatz(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        //### Berechne Menge:
                        DepMatrix_GT."Unit Price"::Quantity:
                            begin
                                if PlanView_RT."Plan Sales Amount" <> 0 then
                                    PlanView_RT."Plan Qty. Sale" := PlanView_RT."Plan Sales Amount" / PlanView_RT."Plan S.Price Sales"
                                else
                                    if PlanView_RT."Plan Qty. Sale" <> 0 then
                                        Error(FixValueMustNotBeZeroErr, '(VK Umsatz)');
                                Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                            end;
                    end;
                end;

            2330:
                //### Plan d. VKP Limit
                begin
                    if PlanView_RT."Plan S.Price Purchase" <= 0 then
                        Error(PricesMustBeGreaterThanZeroErr);
                    //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                    if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Cost Value" then
                        //"Plan d.EKP WE (Limit)" := 100 * "Plan d.VKP WE (Limit)" / ("Plan Sp% WE (Limit)" + 100);
                        //### BEDAV LINK 120326:
                        BerechneEKausVKundSP(PlanView_RT."Plan P.Price Purchase", PlanView_RT."Plan S.Price Purchase", PlanView_RT."Plan Calc. Purchase %");

                    case DepMatrix_GT."Sales Price" of
                        DepMatrix_GT."Sales Price"::"Sales Value":
                            begin
                                if PlanView_RT."Plan Qty. Purchase" <> 0 then
                                    PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Qty. Purchase" * PlanView_RT."Plan S.Price Purchase"
                                else
                                    if PlanView_RT."Plan Sales Am. Purchase" <> 0 then
                                        Error(FixAmountMustNotBeZeroErr, '(VK WE Limit)');

                                if BoolVar_G then
                                    VKBerechneAusWE(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT."Sales Price"::Quantity:
                            begin
                                if PlanView_RT."Plan Sales Am. Purchase" <> 0 then
                                    PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Sales Am. Purchase" / PlanView_RT."Plan S.Price Purchase"
                                else
                                    if PlanView_RT."Plan Qty. Purchase" <> 0 then
                                        Error(FixValueMustNotBeZeroErr, '(VK WE Limit)');

                                Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                            end;
                    end;
                end;

            2340:
                //### Plan d. VKP Anfangsbestand
                begin
                    if PlanView_RT."Plan S.Price Init. Inv." <= 0 then
                        Error(PricesMustBeGreaterThanZeroErr);
                    //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                    if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Cost Value" then
                        //"Plan d.EKP Anfangsbestand" := 100 * "Plan d.VKP Anfangsbestand" / ("Plan Sp% Anfangsbestand" + 100);
                        //### BEDAV LINK 120326:
                        BerechneEKausVKundSP(PlanView_RT."Plan P.Price Init. Inv.", PlanView_RT."Plan S.Price Init. Inv.", PlanView_RT."Plan Calc. Init. Inv. %");

                    if (CurrFieldNo_P = FieldNo_P) and (not PlanView_RT."First Month") then
                        Error(StartInventoryInsertNotAllowedErr);
                    case DepMatrix_GT."Sales Price" of
                        DepMatrix_GT."Sales Price"::"Sales Value":
                            //### VKW
                            begin
                                if PlanView_RT."Plan Qty. Init. Inv." <> 0 then
                                    PlanView_RT."Plan Sales Init. Inv." := PlanView_RT."Plan S.Price Init. Inv." * PlanView_RT."Plan Qty. Init. Inv."
                                else
                                    if PlanView_RT."Plan Sales Init. Inv." <> 0 then
                                        Error(FixAmountMustNotBeZeroErr, '(VK Anfangsbestand)');
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT."Sales Price"::Quantity:
                            //### MENGE
                            begin
                                if PlanView_RT."Plan Sales Init. Inv." <> 0 then
                                    PlanView_RT."Plan Qty. Init. Inv." := PlanView_RT."Plan Sales Init. Inv." / PlanView_RT."Plan S.Price Init. Inv."
                                else
                                    if PlanView_RT."Plan Qty. Init. Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr, '(VK Anfangsbestand)');
                                Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                            end;
                    end;
                end;
            //#################
            //### EK-Preise ###
            //#################
            2410:
                //### Plan d. EKP Umsatz
                begin
                    if PlanView_RT."Plan P.Price Sales" <= 0 then
                        Error(PricesMustBeGreaterThanZeroErr);
                    //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                    if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Sales Value" then
                        //"Plan d.VKP Umsatz" := ("Plan Sp% Umsatz" * "Plan d.EKP Umsatz") / 100 + "Plan d.EKP Umsatz";
                        //### BEDAV LINK 120326:
                        BerechneVKausEKundSP(PlanView_RT."Plan S.Price Sales", PlanView_RT."Plan P.Price Sales", PlanView_RT."Plan Calc. Sales %");

                    if (CurrFieldNo_P = FieldNo_P) then
                        case DepMatrix_GT."Unit Price" of
                            DepMatrix_GT."Unit Price"::"Cost Value":
                                begin
                                    //### EKW
                                    if PlanView_RT."Plan Qty. Sale" <> 0 then
                                        PlanView_RT."Plan Cost of Sales" := PlanView_RT."Plan Qty. Sale" * PlanView_RT."Plan P.Price Sales"
                                    else
                                        if PlanView_RT."Plan Cost of Sales" <> 0 then
                                            Error(FixAmountMustNotBeZeroErr, '(EK Umsatz)');
                                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                end;
                            DepMatrix_GT."Unit Price"::Quantity:
                                //### MENGE
                                begin
                                    if PlanView_RT."Plan Cost of Sales" <> 0 then
                                        PlanView_RT."Plan Qty. Sale" := PlanView_RT."Plan Cost of Sales" / PlanView_RT."Plan P.Price Sales"
                                    else
                                        if PlanView_RT."Plan Qty. Sale" <> 0 then
                                            Error(FixValueMustNotBeZeroErr, '(EK Umsatz)');
                                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                end;
                        end;
                end;

            2430:
                //### Plan d.EKP WE (Limit)
                begin
                    if PlanView_RT."Plan P.Price Purchase" <= 0 then
                        Error(PricesMustBeGreaterThanZeroErr);
                    //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                    if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Sales Value" then
                        //"Plan d.VKP WE (Limit)" := ("Plan Sp% WE (Limit)" * "Plan d.EKP WE (Limit)") / 100 + "Plan d.EKP WE (Limit)";
                        //### BEDAV LINK 120326:
                        BerechneVKausEKundSP(PlanView_RT."Plan S.Price Purchase", PlanView_RT."Plan P.Price Purchase", PlanView_RT."Plan Calc. Purchase %");

                    if (CurrFieldNo_P = FieldNo_P) then
                        case DepMatrix_GT."Unit Price" of
                            DepMatrix_GT."Unit Price"::"Cost Value":
                                //### EKW
                                begin
                                    if PlanView_RT."Plan Qty. Purchase" <> 0 then
                                        PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Qty. Purchase" * PlanView_RT."Plan P.Price Purchase"
                                    else
                                        if PlanView_RT."Plan Cost Am. Purchase" <> 0 then
                                            Error(FixAmountMustNotBeZeroErr, '(EK WE Limit)');
                                    if BoolVar_G then
                                        EKBerechneAusWE(PlanView_RT);
                                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                end;
                            DepMatrix_GT."Unit Price"::Quantity:
                                //### MENGE
                                begin
                                    if PlanView_RT."Plan Cost Am. Purchase" <> 0 then
                                        PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Cost Am. Purchase" / PlanView_RT."Plan P.Price Purchase"
                                    else
                                        if PlanView_RT."Plan Qty. Purchase" <> 0 then
                                            Error(FixValueMustNotBeZeroErr, '(EK WE Limit)');
                                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                end;
                        end;
                    //case
                end;

            2440:
                //### Plan d. EKP Anfangsbestand
                begin
                    if PlanView_RT."Plan P.Price Init. Inv." <= 0 then
                        Error(PricesMustBeGreaterThanZeroErr);
                    //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                    if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Sales Value" then
                        //"Plan d.VKP Anfangsbestand" := ("Plan Sp% Anfangsbestand" * "Plan d.EKP Anfangsbestand") / 100 +
                        //                              "Plan d.EKP Anfangsbestand";
                        //### BEDAV LINK 120326:
                        BerechneVKausEKundSP(PlanView_RT."Plan S.Price Init. Inv.", PlanView_RT."Plan P.Price Init. Inv.", PlanView_RT."Plan Calc. Init. Inv. %");

                    if (CurrFieldNo_P = FieldNo_P) and (not PlanView_RT."First Month") then
                        Error(StartInventoryInsertNotAllowedErr);
                    case DepMatrix_GT."Unit Price" of
                        DepMatrix_GT."Unit Price"::"Cost Value":
                            begin
                                if PlanView_RT."Plan Qty. Init. Inv." <> 0 then
                                    PlanView_RT."Plan Cost Init. Inv." := PlanView_RT."Plan P.Price Init. Inv." * PlanView_RT."Plan Qty. Init. Inv."
                                else
                                    if PlanView_RT."Plan Cost Init. Inv." <> 0 then
                                        Error(FixAmountMustNotBeZeroErr, '(EK Anfangsbestand)');

                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                        DepMatrix_GT."Unit Price"::Quantity:
                            begin
                                if PlanView_RT."Plan Cost Init. Inv." <> 0 then
                                    PlanView_RT."Plan Qty. Init. Inv." := PlanView_RT."Plan Cost Init. Inv." / PlanView_RT."Plan P.Price Init. Inv."
                                else
                                    if PlanView_RT."Plan Qty. Init. Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr, '(EK Anfangsbestand)');

                                Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                            end;
                    end;
                end;


            //#######################
            //### Spannen / Kalk. ###
            //#######################
            
            2520:
                //### Plan Umsatz-Spanne
                begin
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            //### VK Umsatz berechnen:
                            begin
                                if PlanView_RT."Plan Cost of Sales" <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan VK Umsatz" := ("Plan Sp% Umsatz" * "Plan EK Umsatz") / 100 + "Plan EK Umsatz"
                                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales %")
                                else
                                    if PlanView_RT."Plan Sales Amount" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                if BoolVar_G then
                                    VKBerechneAusUmsatz(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":
                            //### EK Umsatz berechnen:
                            begin
                                if PlanView_RT."Plan Sales Amount" <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK Umsatz" := 100 * "Plan VK Umsatz" / ("Plan Sp% Umsatz" + 100)
                                    BerechneEKausVKundSP(PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Calc. Sales %")
                                else
                                    if PlanView_RT."Plan Cost of Sales" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;
                end;

            2530:
                //### Plan Umsatz-Spanne mit PÄ
                begin
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            begin
                                //### BEDAV LINK 120326:
                                //"Plan VK Umsatz mit PÄ" := ("Plan Sp% Umsatz mit PÄ" + 100) * "Plan EK Umsatz" / 100;
                                BerechneVKausEKundSP(PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales incl. Disc. %");

                                Berechne_PÄ_int(PlanView_RT, 2012);
                                if BoolVar_G then
                                    VKBerechneAusUmsatz(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":
                            begin
                                if (PlanView_RT."Plan Calc. Sales incl. Disc. %" + 100) <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK Umsatz" := "Plan VK Umsatz mit PÄ" /  ("Plan Sp% Umsatz mit PÄ" + 100) * 100;
                                    BerechneEKausVKundSP(PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Calc. Sales incl. Disc. %");

                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;
                end;

            2540:
                //### Plan WE-Spanne
                begin
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            begin
                                if PlanView_RT."Plan Cost Am. Purchase" <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan VK WE (Limit)" := ("Plan Sp% WE (Limit)" + 100) * "Plan EK WE (Limit)" / 100
                                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Cost Am. Purchase", PlanView_RT."Plan Calc. Purchase %")
                                else
                                    if PlanView_RT."Plan Sales Am. Purchase" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                if BoolVar_G then
                                    VKBerechneAusWE(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":
                            begin
                                if (PlanView_RT."Plan Sales Am. Purchase" <> 0) and
                                    ((PlanView_RT."Plan Calc. Purchase %" + 100) <> 0) then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK WE (Limit)" := "Plan VK WE (Limit)" /  ("Plan Sp% WE (Limit)" + 100) * 100
                                    BerechneEKausVKundSP(PlanView_RT."Plan Cost Am. Purchase", PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Calc. Purchase %")
                                else
                                    if PlanView_RT."Plan Cost Am. Purchase" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);

                                if BoolVar_G then
                                    EKBerechneAusWE(PlanView_RT);
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;
                end;

            2550:
                //### Plan Anfangsbestand-Spanne
                begin
                    if (CurrFieldNo_P = FieldNo_P) and (not PlanView_RT."First Month") then
                        Error(StartInventoryInsertNotAllowedErr);
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            //### VK berechnen
                            begin
                                if PlanView_RT."Plan Cost Init. Inv." <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan VK Anfangsbestand" := ("Plan Sp% Anfangsbestand" + 100) * "Plan EK Anfangsbestand" / 100
                                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Init. Inv.", PlanView_RT."Plan Cost Init. Inv.", PlanView_RT."Plan Calc. Init. Inv. %")
                                else
                                    if PlanView_RT."Plan Sales Init. Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":
                            //### EK berechnen
                            begin
                                if (PlanView_RT."Plan Sales Init. Inv." <> 0) and
                                   ((PlanView_RT."Plan Calc. Init. Inv. %" + 100) <> 0) then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK Anfangsbestand" := "Plan VK Anfangsbestand" / ("Plan Sp% Anfangsbestand" + 100) * 100
                                    BerechneEKausVKundSP(PlanView_RT."Plan Cost Init. Inv.", PlanView_RT."Plan Sales Init. Inv.", PlanView_RT."Plan Calc. Init. Inv. %")
                                else
                                    if PlanView_RT."Plan Cost Init. Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;
                end;


            2560:
                //### Plan Endbestand-Spanne
                begin
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            //### VK berechnen
                            begin
                                if PlanView_RT."Plan Cost Closing Inv." <> 0 then begin
                                    EB_old_L := PlanView_RT."Plan Sales Closing Inv.";
                                    //### BEDAV LINK 120326:
                                    //EB_new := ("Plan Sp% Endbestand" + 100) * "Plan EK Endbestand" / 100;
                                    BerechneVKausEKundSP(EB_new_L, PlanView_RT."Plan Cost Closing Inv.", PlanView_RT."Plan Calc. Closing Inv. %");

                                    PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Am. Purchase" - EB_old_L + EB_new_L;
                                end else
                                    if PlanView_RT."Plan Sales Closing Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                Berechne_VK_int(PlanView_RT);
                            end;

                        DepMatrix_GT.Margin::"Cost Value":
                            //### EK berechnen
                            begin
                                if (PlanView_RT."Plan Sales Closing Inv." <> 0) and
                                    ((PlanView_RT."Plan Calc. Closing Inv. %" + 100) <> 0) then begin
                                    EB_old_L := PlanView_RT."Plan Cost Closing Inv.";
                                    //### BEDAV LINK 120326:
                                    //EB_new := "Plan VK Endbestand" / ("Plan Sp% Endbestand" + 100) * 100;
                                    BerechneEKausVKundSP(EB_new_L, PlanView_RT."Plan Sales Closing Inv.", PlanView_RT."Plan Calc. Closing Inv. %");

                                    PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Cost Am. Purchase" - EB_old_L + EB_new_L;
                                end else
                                    if PlanView_RT."Plan Cost Closing Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr);

                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;
                end;
            // 4070:  //### Vorgabe Spanne
            //     begin
            //     end;
            11111111, 22222222:
                //### Berechne Alles  (für Bestandsaktualisierung)
                begin
                    BerechneVK(PlanView_RT, false, FieldNo_P);
                    //### 070918
                    BerechneEK(PlanView_RT, false);
                    BerechneMengen(PlanView_RT, false);
                    BerechneSpannen(PlanView_RT);
                    BerechnePreise(PlanView_RT);

                    PlanSpannegeplUmsatz(PlanView_RT);
                    //### "Plan Sp% Umsatz mit PÄ"
                    BerechneSonstigePreise(PlanView_RT);
                    // Preise: VK mit PÄ VK/EK Endbestand
                    //BerechneLUG(PlanView_RT);
                    exit;
                end;

            33333333:
                //### Berechne VJ Alles
                begin
                    VJBerechneAlles(PlanView_RT);
                    exit;
                end;

        end;
        // case
        BerechneVK(PlanView_RT, true, FieldNo_P);
        //### 070918
        BerechneEK(PlanView_RT, true);
        BerechneMengen(PlanView_RT, true);
        //### 070731
        //### wenn ohne Bestände gerechnet wird, dann eventuelle Bestände auf Limit rechnen:
        if PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand then begin
            PlanView_RT."Plan Sales Am. Purchase" -= PlanView_RT."Plan Sales Closing Inv.";
            PlanView_RT."Plan Cost Am. Purchase" -= PlanView_RT."Plan Cost Closing Inv.";
            PlanView_RT."Plan Qty. Purchase" -= PlanView_RT."Plan Qty. Closing Inv.";
            PlanView_RT."Plan Sales Closing Inv." := 0;
            PlanView_RT."Plan Cost Closing Inv." := 0;
            PlanView_RT."Plan Qty. Closing Inv." := 0;
            PlanView_RT."Plan Sales Inv. Change" := 0;
            PlanView_RT."Plan Cost Inv. Change" := 0;
            PlanView_RT."Plan Qty. Inv. Change" := 0;
            PlanView_RT."Plan Sales Avg. Inv." := 0;
            PlanView_RT."Plan Cost Avg. Inv." := 0;
            PlanView_RT."Plan Qty. Avg. Inv." := 0;
        end;

        BerechneSpannen(PlanView_RT);
        //### - bei automatischem Rechnen (Top-Down) muß das automatische Aufschlagen negativer
        //###   Endbestände auf das Limit unterbunden werden (wegen inkonsistenter Zahlen auf
        //###   unteren Ebenen
        //### - Fkt. max. 1 mal aufrufen wegen evtl. Endlosschleife)
        if (FieldNo_P < 10000) and (FieldNo_P = CurrFieldNo_P) and
           PlanDoc_GT."Correct Inventory" then
            // (08.06.07)
            SetzeEndbeständeNull(PlanView_RT, PlanView_xRec_VP);


        PlanSpannegeplUmsatz(PlanView_RT);   //### "Plan Sp% Umsatz mit PÄ"
        BerechneSonstigePreise(PlanView_RT);    // Preise: VK mit PÄ VK/EK Endbestand
    end;

    [Scope('OnPrem')]
    procedure StartCalculationControlDoc(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    begin
        //### separate Berechnung für Kontrollbeleg (Stand 26.06.09: nur EK-Werte)
        case FieldNo_P of
            //##########
            //### EK ###
            //##########
            //### Plan Umsatz EK:
            // 2210:
            //     begin
            //     end;
            //### Plan Anfangsbestand EK:
            2230:
                begin
                    if (CurrFieldNo_P = FieldNo_P) and
                       (PlanView_RT.Date <> 0D) and
                       (not PlanView_RT."First Month") then
                        Error('Anfangsbestand darf hier nicht eingegeben werden');
                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                end;
            //### Plan Endbestand EK:
            2231:
                begin
                    PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Cost Closing Inv." - PlanView_RT."Plan Cost Init. Inv." + PlanView_RT."Plan Cost of Sales";
                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                end;
        //### Plan Lageränderung EK:
        // 2232:
        //     begin
        //     end;
        //### Plan WE (Limit) EK:
        // 2250:
        //     begin
        //     end;
        end;


        PlanView_RT."Plan Cost Closing Inv." := PlanView_RT."Plan Cost Init. Inv." - PlanView_RT."Plan Cost of Sales" + PlanView_RT."Plan Cost Am. Purchase";
        //"Free Purchase Limit" := "Plan Cost Am. Purchase" - "Purch. Order Outst. Amt. Net.";    //### BEDAV ASH 141112: deaktiviert
        //### - bei automatischem Rechnen (Top-Down) muß das automatische Aufschlagen negativer
        //###   Endbestände auf das Limit unterbunden werden (wegen inkonsistenter Zahlen auf
        //###   unteren Ebenen
        //### - Fkt. max. 1 mal aufrufen wegen evtl. Endlosschleife)
        if (FieldNo_P < 10000) and (FieldNo_P = CurrFieldNo_P) and
           PlanDoc_GT."Correct Inventory" then
            // (08.06.07)
            SetzeEndbeständeNull(PlanView_RT, PlanView_xRec_VP);

    end;

    [Scope('OnPrem')]
    procedure BerechneVK(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean; FieldNo_P: Integer)
    begin
        PlanKorrekturVK(PlanView_RT);
        //### Korrektur %
        PlanView_RT."Plan Sales Inv. Change" := PlanView_RT."Plan Sales Am. Purchase" - PlanView_RT."Plan Sales Amount" - PlanView_RT."Plan Sales Discount" - PlanView_RT."Plan Gross Sales Pr. Reduction";

        if CalcClosingInv_P then
            PlanView_RT."Plan Sales Closing Inv." := PlanView_RT."Plan Sales Init. Inv." + PlanView_RT."Plan Sales Inv. Change";

        PlanView_RT."Plan Sales Avg. Inv." := (PlanView_RT."Plan Sales Init. Inv." + PlanView_RT."Plan Sales Closing Inv.") / 2;
        // 12.06.07
        //### wenn ohne Bestände gerechnet wird, dann müssen errechnete Bestände aufs Limit gerechnet werden:
        if PlanDoc_GT."Correct Inventory" and
           (PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand) and
           (FieldNo_P < 100000) then begin
            //### 070918
            PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Am. Purchase" - PlanView_RT."Plan Sales Closing Inv.";
            PlanView_RT."Plan Sales Inv. Change" := 0;
            PlanView_RT."Plan Sales Closing Inv." := 0;
            PlanView_RT."Plan Sales Avg. Inv." := 0;
        end;

        PlanView_RT."Plan Sal. Am. incl. Discount" := PlanView_RT."Plan Sales Amount" + PlanView_RT."Plan Sales Discount";
        if Round(PlanView_RT."Plan Sal. Am. incl. Discount", 0.01) <> 0 then
            PlanView_RT."Plan Sales Discount %" := PlanView_RT."Plan Sales Discount" * 100 / PlanView_RT."Plan Sal. Am. incl. Discount"
        else
            PlanView_RT."Plan Sales Discount %" := 0;
        PlanSpanneEndbestand(PlanView_RT);

        if Round(PlanView_RT."Plan Sales Amount", 0.01) <> 0 then
            PlanView_RT."Plan Gross Sales Pr. Red. %" := PlanView_RT."Plan Gross Sales Pr. Reduction" * 100 / PlanView_RT."Plan Sales Amount"
        else
            PlanView_RT."Plan Gross Sales Pr. Red. %" := 0;

    end;

    [Scope('OnPrem')]
    procedure BerechneEK(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean)
    begin
        PlanView_RT."Plan Cost Inv. Change" := PlanView_RT."Plan Cost Am. Purchase" - PlanView_RT."Plan Cost of Sales";

        if CalcClosingInv_P then
            PlanView_RT."Plan Cost Closing Inv." := PlanView_RT."Plan Cost Init. Inv." + PlanView_RT."Plan Cost Inv. Change";

        PlanView_RT."Plan Cost Avg. Inv." := (PlanView_RT."Plan Cost Init. Inv." + PlanView_RT."Plan Cost Closing Inv.") / 2;
        // 12.06.07
        PlanSpanneEndbestand(PlanView_RT);

    end;

    [Scope('OnPrem')]
    procedure BerechneMengen(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean)
    begin
        PlanView_RT."Plan Qty. Inv. Change" := PlanView_RT."Plan Qty. Purchase" - PlanView_RT."Plan Qty. Sale";

        if CalcClosingInv_P then
            PlanView_RT."Plan Qty. Closing Inv." := PlanView_RT."Plan Qty. Init. Inv." + PlanView_RT."Plan Qty. Inv. Change";

        PlanView_RT."Plan Qty. Avg. Inv." := (PlanView_RT."Plan Qty. Init. Inv." + PlanView_RT."Plan Qty. Closing Inv.") / 2;
        // 12.06.07
        if Round(PlanView_RT."Plan Qty. Sale", 1) <> 0 then
            PlanView_RT."Plan Qty. Closing Inv. %" := PlanView_RT."Plan Qty. Closing Inv." / PlanView_RT."Plan Qty. Sale" * 100
        else
            PlanView_RT."Plan Qty. Closing Inv. %" := 0;
        PlanKorrekturMenge(PlanView_RT);

    end;

    [Scope('OnPrem')]
    procedure BerechneSpannen(var PlanView_RT: Record "BET FN Planning View")
    begin
        //PlanSpannegeplUmsatz(PlanView_RT);   //### "Plan Sp% Umsatz mit PÄ"
        PlanSpanneerzUmsatz(PlanView_RT);    //### "Plan Sp% Umsatz"
        PlanSpanneBestand(PlanView_RT);      //### Plan Sp% (Anfangsbestand, Endbestand)
        PlanSpanneLimit(PlanView_RT);
        PlanSpanneEndbestand(PlanView_RT);
    end;

    [Scope('OnPrem')]
    procedure BerechnePreise(var PlanView_RT: Record "BET FN Planning View")
    begin
        //### VK-Preise berechnen
        if Round(PlanView_RT."Plan Qty. Sale", 1) <> 0 then begin
            PlanView_RT."Plan S.Price Sales" := PlanView_RT."Plan Sales Amount" / PlanView_RT."Plan Qty. Sale";
            PlanView_RT."Plan S.Price incl. Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" / PlanView_RT."Plan Qty. Sale";
        end
        else begin
            if Round(PlanView_RT."Plan S.Price Sales", 0.01) = 0 then
                PlanView_RT."Plan S.Price Sales" := 0;
            if Round(PlanView_RT."Plan S.Price incl. Discount", 0.01) = 0 then
                PlanView_RT."Plan S.Price incl. Discount" := 0;
        end;

        if Round(PlanView_RT."Plan Qty. Init. Inv.", 1) <> 0 then
            PlanView_RT."Plan S.Price Init. Inv." := PlanView_RT."Plan Sales Init. Inv." / PlanView_RT."Plan Qty. Init. Inv."
        else
            if Round(PlanView_RT."Plan S.Price Init. Inv.", 0.01) = 0 then
                PlanView_RT."Plan S.Price Init. Inv." := 0;

        if Round(PlanView_RT."Plan Qty. Purchase", 1) <> 0 then
            PlanView_RT."Plan S.Price Purchase" := PlanView_RT."Plan Sales Am. Purchase" / PlanView_RT."Plan Qty. Purchase"
        else
            if Round(PlanView_RT."Plan S.Price Purchase", 0.01) = 0 then
                PlanView_RT."Plan S.Price Purchase" := 0;

        if Round(PlanView_RT."Plan Qty. Closing Inv.", 1) <> 0 then
            PlanView_RT."Plan S.Price Closing Inv." := PlanView_RT."Plan Sales Closing Inv." / PlanView_RT."Plan Qty. Closing Inv."
        else
            if Round(PlanView_RT."Plan S.Price Closing Inv.", 0.01) = 0 then
                PlanView_RT."Plan S.Price Closing Inv." := 0;
        //### EK-Preise berechnen
        if Round(PlanView_RT."Plan Qty. Sale", 1) <> 0 then
            PlanView_RT."Plan P.Price Sales" := PlanView_RT."Plan Cost of Sales" / PlanView_RT."Plan Qty. Sale"
        else
            if Round(PlanView_RT."Plan P.Price Sales", 0.01) = 0 then
                PlanView_RT."Plan P.Price Sales" := 0;

        if Round(PlanView_RT."Plan Qty. Init. Inv.", 1) <> 0 then
            PlanView_RT."Plan P.Price Init. Inv." := PlanView_RT."Plan Cost Init. Inv." / PlanView_RT."Plan Qty. Init. Inv."
        else
            if Round(PlanView_RT."Plan P.Price Init. Inv.", 0.01) = 0 then
                PlanView_RT."Plan P.Price Init. Inv." := 0;

        if Round(PlanView_RT."Plan Qty. Purchase", 1) <> 0 then
            PlanView_RT."Plan P.Price Purchase" := PlanView_RT."Plan Cost Am. Purchase" / PlanView_RT."Plan Qty. Purchase"
        else
            if Round(PlanView_RT."Plan P.Price Purchase", 0.01) = 0 then
                PlanView_RT."Plan P.Price Purchase" := 0;


        if Round(PlanView_RT."Plan Qty. Closing Inv.", 1) <> 0 then
            PlanView_RT."Plan P.Price Closing Inv." := PlanView_RT."Plan Cost Closing Inv." / PlanView_RT."Plan Qty. Closing Inv."
        else
            if Round(PlanView_RT."Plan P.Price Closing Inv.", 0.01) = 0 then
                PlanView_RT."Plan P.Price Closing Inv." := 0;

    end;

    [Scope('OnPrem')]
    procedure "Berechne_PÄ_int"(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer)
    begin
        //### 3er Block PÄ...
        case FieldNo_P of
            2010:
                //--- Umsatz
                case DepMatrix_GT."CiP Sales Value" of
                    DepMatrix_GT."CiP Sales Value"::"Sales Value incl. CiP":
                        PlanView_RT."Plan Sal. Am. incl. Discount" := PlanView_RT."Plan Sales Amount" + PlanView_RT."Plan Sales Discount";
                    DepMatrix_GT."CiP Sales Value"::"Change in Prices":
                        begin
                            if PlanView_RT."Plan Sal. Am. incl. Discount" = 0 then
                                PlanView_RT."Plan Sal. Am. incl. Discount" := PlanView_RT."Plan Sales Amount";
                            PlanPÄVKausWert(PlanView_RT);
                            "PlanPÄ%"(PlanView_RT);
                        end;
                end;
            2012:
                //--- Umsatz incl. PÄ
                case DepMatrix_GT."CiP Sales Value incl. CiP" of
                    DepMatrix_GT."CiP Sales Value incl. CiP"::"Change in Prices":
                        // Preisänderung
                        begin
                            PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
                            "PlanPÄ%"(PlanView_RT);
                        end;
                    DepMatrix_GT."CiP Sales Value incl. CiP"::"Sales Value":
                        begin
                            // "Plan VK Umsatz"
                            PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Discount";
                        end;
                end;
            2020:
                //--- PÄ
                case DepMatrix_GT."CiP Change in Prices" of
                    DepMatrix_GT."CiP Change in Prices"::"Sales Value":
                        begin
                            PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Discount";
                        end;
                    DepMatrix_GT."CiP Change in Prices"::"Sales Value incl. CiP":
                        begin
                            PlanView_RT."Plan Sal. Am. incl. Discount" := PlanView_RT."Plan Sales Amount" + PlanView_RT."Plan Sales Discount";
                        end;
                end;
            2021:
                //--- PÄ %
                case DepMatrix_GT."CiP Change in Prices" of
                    DepMatrix_GT."CiP Change in Prices"::"Sales Value":
                        begin
                            PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan Sal. Am. incl. Discount" - (PlanView_RT."Plan Sales Discount %" * PlanView_RT."Plan Sal. Am. incl. Discount" / 100);
                        end;
                    DepMatrix_GT."CiP Change in Prices"::"Sales Value incl. CiP":
                        begin
                            PlanView_RT."Plan Sal. Am. incl. Discount" := (100 * PlanView_RT."Plan Sales Amount") / (100 - PlanView_RT."Plan Sales Discount %");
                        end;
                end;
        end; // case
    end;

    [Scope('OnPrem')]
    procedure Berechne_VK_int(var PlanView_RT: Record "BET FN Planning View")
    begin
        //### VK-Umsatz => EK vs. Spanne, Menge vs. Preis (bei Preis od. Spanne ändert sich nichts)
        //### jetzt je nach Abhängigkeit den EK-Block oder die Spannen berechnen
        case DepMatrix_GT."Sales Value (Margin)" of
            DepMatrix_GT."Sales Value (Margin)"::"Cost Value":
                begin
                    //### EK berechnen
                    if (PlanView_RT."Plan Calc. Sales %" + 100) <> 0 then
                        //### BEDAV LINK 120326:
                        //"Plan EK Umsatz" := 100 * "Plan VK Umsatz" / ("Plan Sp% Umsatz" + 100)
                        BerechneEKausVKundSP(PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Calc. Sales %")
                    else
                        PlanView_RT."Plan Cost of Sales" := 0;
                    if (PlanView_RT."Plan Calc. Init. Inv. %" + 100) <> 0 then
                        //### BEDAV LINK 120326:
                        //"Plan EK Anfangsbestand" := 100 * "Plan VK Anfangsbestand" / ("Plan Sp% Anfangsbestand" + 100)
                        BerechneEKausVKundSP(PlanView_RT."Plan Cost Init. Inv.", PlanView_RT."Plan Sales Init. Inv.", PlanView_RT."Plan Calc. Init. Inv. %")
                    else
                        PlanView_RT."Plan Cost Init. Inv." := 0;
                    if (PlanView_RT."Plan Calc. Purchase %" + 100) <> 0 then
                        //### BEDAV LINK 120326:
                        //"Plan EK WE (Limit)" := 100 * "Plan VK WE (Limit)" / ("Plan Sp% WE (Limit)" + 100)
                        BerechneEKausVKundSP(PlanView_RT."Plan Cost Am. Purchase", PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Calc. Purchase %")
                    else
                        PlanView_RT."Plan Cost Am. Purchase" := 0;
                end;
            DepMatrix_GT."Sales Value (Margin)"::Margin:
                begin
                    BerechneSpannen(PlanView_RT);
                end;
        //### Spannen berechnen
        end;
        //### jetzt je nach Abhängigkeit Preise oder Mengen berechnen
        case DepMatrix_GT."Sales Value" of
            DepMatrix_GT."Sales Value"::Quantity:
                begin

                    if PlanView_RT."Plan S.Price Sales" <> 0 then
                        PlanView_RT."Plan Qty. Sale" := PlanView_RT."Plan Sales Amount" / PlanView_RT."Plan S.Price Sales"
                    else
                        PlanView_RT."Plan Qty. Sale" := 0;
                    if PlanView_RT."Plan S.Price Init. Inv." <> 0 then
                        PlanView_RT."Plan Qty. Init. Inv." := PlanView_RT."Plan Sales Init. Inv." / PlanView_RT."Plan S.Price Init. Inv."
                    else
                        PlanView_RT."Plan Qty. Init. Inv." := 0;
                    if PlanView_RT."Plan S.Price Purchase" <> 0 then
                        PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Sales Am. Purchase" / PlanView_RT."Plan S.Price Purchase"
                    else
                        PlanView_RT."Plan Qty. Purchase" := 0;
                end;

            DepMatrix_GT."Sales Value"::"Sales Price":
                BerechnePreise(PlanView_RT);
        end;

    end;

    [Scope('OnPrem')]
    procedure Berechne_EK_int(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View")
    begin
        case DepMatrix_GT."Cost Value (Margin)" of
            DepMatrix_GT."Cost Value (Margin)"::"Sales Value":
                begin
                    //### VK berechnen
                    //### BEDAV LINK 120326...
                    //"Plan VK Umsatz" := ("Plan Sp% Umsatz" + 100) * "Plan EK Umsatz" / 100;
                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Cost of Sales", PlanView_RT."Plan Calc. Sales %");
                    //"Plan VK Anfangsbestand" := ("Plan Sp% Anfangsbestand" + 100) * "Plan EK Anfangsbestand" / 100;
                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Init. Inv.", PlanView_RT."Plan Cost Init. Inv.", PlanView_RT."Plan Calc. Init. Inv. %");
                    //"Plan VK WE (Limit)" := ("Plan Sp% WE (Limit)" + 100) * "Plan EK WE (Limit)" / 100;
                    BerechneVKausEKundSP(PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Cost Am. Purchase", PlanView_RT."Plan Calc. Purchase %");
                    //### ...BEDAV LINK 120326
                end;
            DepMatrix_GT."Cost Value (Margin)"::Margin:
                BerechneSpannen(PlanView_RT);
        //### Spannen berechnen
        end;

        case DepMatrix_GT."Cost Value" of
            DepMatrix_GT."Cost Value"::Quantity:
                begin
                    //### Mengen
                    if PlanView_RT."Plan P.Price Sales" <> 0 then
                        PlanView_RT."Plan Qty. Sale" := PlanView_RT."Plan Cost of Sales" / PlanView_RT."Plan P.Price Sales"
                    else
                        PlanView_RT."Plan Qty. Sale" := 0;
                    if PlanView_RT."Plan P.Price Init. Inv." <> 0 then
                        PlanView_RT."Plan Qty. Init. Inv." := PlanView_RT."Plan Cost Init. Inv." / PlanView_RT."Plan P.Price Init. Inv."
                    else
                        PlanView_RT."Plan Qty. Init. Inv." := 0;
                    if PlanView_RT."Plan P.Price Purchase" <> 0 then
                        PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Cost Am. Purchase" / PlanView_RT."Plan P.Price Purchase"
                    else
                        PlanView_RT."Plan Qty. Purchase" := 0;
                end;

            DepMatrix_GT."Cost Value"::"Unit Price":
                BerechnePreise(PlanView_RT);
        //### Preise berechnen
        end;

    end;

    [Scope('OnPrem')]
    procedure Berechne_Mengen_int(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View"; FieldNo_P: Integer)
    begin
        case DepMatrix_GT.Quantity of
            DepMatrix_GT.Quantity::Values:
                begin
                    //### EK/VK berechnen
                    //### Prüfung: wenn Preise fix und 0, dann darf EK/VK nicht überschrieben werden!
                    //### EK:
                    if (PlanView_RT."Plan P.Price Sales" = 0) and (PlanView_RT."Plan Cost of Sales" <> 0) then begin
                        Message(FixPriceMustNotBeZeroErr, '(EK-Umsatz)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan P.Price Init. Inv." = 0) and (PlanView_RT."Plan Cost Init. Inv." <> 0) then begin
                        Message(FixPriceMustNotBeZeroErr, '(EK-Anfangsbestand)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan P.Price Purchase" = 0) and (PlanView_RT."Plan Cost Am. Purchase" <> 0) then begin
                        Message(FixPriceMustNotBeZeroErr, '(EK-Limit)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    //### VK:
                    if (PlanView_RT."Plan S.Price Sales" = 0) and (PlanView_RT."Plan Sales Amount" <> 0) then begin
                        Message(FixPriceMustNotBeZeroErr, '(VK-Umsatz)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan S.Price Init. Inv." = 0) and (PlanView_RT."Plan Sales Init. Inv." <> 0) then begin
                        Message(FixPriceMustNotBeZeroErr, '(VK-Anfangsbestand)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan S.Price Purchase" = 0) and (PlanView_RT."Plan Sales Am. Purchase" <> 0) then begin
                        Message(FixPriceMustNotBeZeroErr, '(VK-Limit)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;

                    PlanView_RT."Plan Cost of Sales" := PlanView_RT."Plan Qty. Sale" * PlanView_RT."Plan P.Price Sales";
                    PlanView_RT."Plan Cost Init. Inv." := PlanView_RT."Plan Qty. Init. Inv." * PlanView_RT."Plan P.Price Init. Inv.";
                    PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Qty. Purchase" * PlanView_RT."Plan P.Price Purchase";
                    PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan Qty. Sale" * PlanView_RT."Plan S.Price Sales";
                    PlanView_RT."Plan Sales Init. Inv." := PlanView_RT."Plan Qty. Init. Inv." * PlanView_RT."Plan S.Price Init. Inv.";
                    PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Qty. Purchase" * PlanView_RT."Plan S.Price Purchase";
                end;

            DepMatrix_GT.Quantity::Prices:
                begin
                    //### Prüfung: wenn Werte fix und 0, dann dürfen Preise (EK/VK) nicht überschrieben werden!
                    //### VK:
                    if (PlanView_RT."Plan Sales Amount" = 0) and (PlanView_RT."Plan S.Price Sales" <> 0) and (FieldNo_P = 2110) then begin
                        Message(FixValueMustNotBeZeroErr, '(VK-Umsatz)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan Sales Init. Inv." = 0) and (PlanView_RT."Plan S.Price Init. Inv." <> 0) and (FieldNo_P = 2130) then begin
                        Message(FixValueMustNotBeZeroErr, '(VK-Anfangsbestand)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan Sales Am. Purchase" = 0) and (PlanView_RT."Plan S.Price Purchase" <> 0) and (FieldNo_P = 2150) then begin
                        Message(FixValueMustNotBeZeroErr, '(VK-Limit)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    //### EK:
                    if (PlanView_RT."Plan Cost of Sales" = 0) and (PlanView_RT."Plan P.Price Sales" <> 0) and (FieldNo_P = 2110) then begin
                        Message(FixValueMustNotBeZeroErr, '(EK-Umsatz)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan Cost Init. Inv." = 0) and (PlanView_RT."Plan P.Price Init. Inv." <> 0) and (FieldNo_P = 2130) then begin
                        Message(FixValueMustNotBeZeroErr, '(EK-Anfangsbestand)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;
                    if (PlanView_RT."Plan Cost Am. Purchase" = 0) and (PlanView_RT."Plan P.Price Purchase" <> 0) and (FieldNo_P = 2150) then begin
                        Message(FixValueMustNotBeZeroErr, '(EK-Limit)');
                        RecReset(PlanView_RT, PlanView_xRec_VP);
                        exit;
                    end;

                    BerechnePreise(PlanView_RT);
                    //### Preise berechnen
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure "SetzeEndbeständeNull"(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View")
    begin
        if PlanView_RT."Plan Qty. Closing Inv." < 0 then begin
            //### Menge
            PlanView_RT."Plan Qty. Purchase" := PlanView_RT."Plan Qty. Purchase" - PlanView_RT."Plan Qty. Closing Inv.";
            StartCalculation(PlanView_RT, 2150, 0, PlanView_xRec_VP);
            // sim. Eingabe von Menge Limit
        end;
        if PlanView_RT."Plan Cost Closing Inv." < 0 then begin
            //### EK
            PlanView_RT."Plan Cost Am. Purchase" := PlanView_RT."Plan Cost Am. Purchase" - PlanView_RT."Plan Cost Closing Inv.";
            StartCalculation(PlanView_RT, 2250, 0, PlanView_xRec_VP);
            // sim. Eingabe von EK Limit
        end;
        if PlanView_RT."Plan Sales Closing Inv." < 0 then begin
            PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Am. Purchase" - PlanView_RT."Plan Sales Closing Inv.";
            StartCalculation(PlanView_RT, 2050, 0, PlanView_xRec_VP);
            // sim. Eingabe von VK Limit
        end;
        //### nochmal Preise berechnen:
        BerechnePreise(PlanView_RT);

    end;

    [Scope('OnPrem')]
    procedure VKBerechneAusUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin
        if PlanDoc_GT."Correct Inventory" then begin
            //###  WE oder Bestand neu berechnen?
            case PlanDoc_GT."Fixed Value" of
                PlanDoc_GT."Fixed Value"::WE:
                    ;
                // WE fest, AB berechnen (-> EB berechnen)
                // ... Standard
                PlanDoc_GT."Fixed Value"::Bestand:          // Bestand fest, WE berechnen
                    PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Closing Inv." - PlanView_RT."Plan Sales Init. Inv." + PlanView_RT."Plan Sales Amount" +
                                            PlanView_RT."Plan Gross Sales Pr. Reduction" + PlanView_RT."Plan Sales Discount";

                PlanDoc_GT."Fixed Value"::Umsatz:          // Umsatz fest, WE berechnen
                    PlanView_RT."Plan Sales Am. Purchase" := PlanView_RT."Plan Sales Closing Inv." - PlanView_RT."Plan Sales Init. Inv." + PlanView_RT."Plan Sales Amount" +
                                            PlanView_RT."Plan Gross Sales Pr. Reduction" + PlanView_RT."Plan Sales Discount";
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure VKBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin
        case PlanDoc_GT."Fixed Value" of
            PlanDoc_GT."Fixed Value"::Umsatz:
                PlanView_RT."Plan Sales Closing Inv." := PlanView_RT."Plan Sales Init. Inv." - PlanView_RT."Plan Sales Amount" + PlanView_RT."Plan Sales Am. Purchase" -
                                        PlanView_RT."Plan Sales Discount" - PlanView_RT."Plan Gross Sales Pr. Reduction";
            PlanDoc_GT."Fixed Value"::Bestand:
                PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan Sales Am. Purchase" - PlanView_RT."Plan Sales Closing Inv." + PlanView_RT."Plan Sales Init. Inv." -
                                    PlanView_RT."Plan Sales Discount" - PlanView_RT."Plan Gross Sales Pr. Reduction";

            PlanDoc_GT."Fixed Value"::WE:
                // WE fest, WE berechnen
                PlanView_RT."Plan Sales Amount" := PlanView_RT."Plan Sales Am. Purchase" - PlanView_RT."Plan Sales Closing Inv." + PlanView_RT."Plan Sales Init. Inv." -
                                    PlanView_RT."Plan Sales Discount" - PlanView_RT."Plan Gross Sales Pr. Reduction";
        end;
    end;

    [Scope('OnPrem')]
    procedure EKBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin
        case PlanDoc_GT."Fixed Value" of
            PlanDoc_GT."Fixed Value"::Umsatz:
                PlanView_RT."Plan Cost Closing Inv." := PlanView_RT."Plan Cost Init. Inv." - PlanView_RT."Plan Cost of Sales" + PlanView_RT."Plan Cost Am. Purchase";
            PlanDoc_GT."Fixed Value"::Bestand:
                PlanView_RT."Plan Cost of Sales" := PlanView_RT."Plan Cost Am. Purchase" - PlanView_RT."Plan Cost Closing Inv." + PlanView_RT."Plan Cost Init. Inv.";

            PlanDoc_GT."Fixed Value"::WE:
                PlanView_RT."Plan Cost of Sales" := PlanView_RT."Plan Cost Am. Purchase" - PlanView_RT."Plan Cost Closing Inv." + PlanView_RT."Plan Cost Init. Inv.";
        end;
    end;

    [Scope('OnPrem')]
    procedure MengeBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin
        case PlanDoc_GT."Fixed Value" of
            PlanDoc_GT."Fixed Value"::Umsatz:
                PlanView_RT."Plan Qty. Closing Inv." := PlanView_RT."Plan Qty. Init. Inv." - PlanView_RT."Plan Qty. Sale" + PlanView_RT."Plan Qty. Purchase";
            PlanDoc_GT."Fixed Value"::Bestand:
                PlanView_RT."Plan Qty. Sale" := PlanView_RT."Plan Qty. Purchase" - PlanView_RT."Plan Qty. Closing Inv." + PlanView_RT."Plan Qty. Init. Inv.";

            PlanDoc_GT."Fixed Value"::WE:
                PlanView_RT."Plan Qty. Sale" := PlanView_RT."Plan Qty. Purchase" - PlanView_RT."Plan Qty. Closing Inv." + PlanView_RT."Plan Qty. Init. Inv.";
        end;
    end;

    [Scope('OnPrem')]
    procedure PlanKorrekturVK(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Ref. Sales Amount", 0.01) <> 0 then
            PlanView_RT."Plan Sal. Am. Difference %" := (PlanView_RT."Plan Sales Amount" - PlanView_RT."Ref. Sales Amount") / PlanView_RT."Ref. Sales Amount" * 100
        else
            PlanView_RT."Plan Sal. Am. Difference %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanKorrekturMenge(var PlanView_RT: Record "BET FN Planning View")
    begin
        if PlanDoc_GT."Document Type" = PlanDoc_GT."Document Type"::"Planning Document" then begin
            if Round(PlanView_RT."Ref. Qty. Sale", 0.01) <> 0 then
                PlanView_RT."Plan Qty. Sale Diff. %" := (PlanView_RT."Plan Qty. Sale" - PlanView_RT."Ref. Qty. Sale") / PlanView_RT."Ref. Qty. Sale" * 100
            else
                PlanView_RT."Plan Qty. Sale Diff. %" := 0;
        end else begin
            if Round(PlanView_RT."Plan Qty. Sale", 0.01) <> 0 then
                PlanView_RT."Plan Qty. Sale Diff. %" := (PlanView_RT."Ref. Qty. Sale" - PlanView_RT."Plan Qty. Sale") / PlanView_RT."Plan Qty. Sale" * 100
            else
                PlanView_RT."Plan Qty. Sale Diff. %" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure "PlanPÄVKausWert"(var PlanView_RT: Record "BET FN Planning View")
    begin
        PlanView_RT."Plan Sales Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" - PlanView_RT."Plan Sales Amount";
    end;

    [Scope('OnPrem')]
    procedure "PlanPÄ%"(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Sal. Am. incl. Discount", 0.01) <> 0 then
            PlanView_RT."Plan Sales Discount %" := PlanView_RT."Plan Sales Discount" / PlanView_RT."Plan Sal. Am. incl. Discount" * 100
        else
            PlanView_RT."Plan Sales Discount %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneerzUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Cost of Sales", 0.01) <> 0 then
            //### BEDAV LINK 120326:
            //"Plan Sp% Umsatz" := ("Plan VK Umsatz" - "Plan EK Umsatz") / "Plan EK Umsatz" * 100
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Sales %", PlanView_RT."Plan Sales Amount", PlanView_RT."Plan Cost of Sales")
        else
            if Round(PlanView_RT."Plan Sales Amount", 0.01) <> 0 then
                PlanView_RT."Plan Calc. Sales %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpannegeplUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Cost of Sales", 0.01) <> 0 then
            //### BEDAV LINK 120326:
            //"Plan Sp% Umsatz mit PÄ" := ("Plan VK Umsatz mit PÄ" - "Plan EK Umsatz") / "Plan EK Umsatz" * 100
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Sales incl. Disc. %", PlanView_RT."Plan Sal. Am. incl. Discount", PlanView_RT."Plan Cost of Sales")
        else
            if Round(PlanView_RT."Plan Sal. Am. incl. Discount", 0.01) <> 0 then
                PlanView_RT."Plan Calc. Sales incl. Disc. %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneLimit(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Cost Am. Purchase", 0.01) <> 0 then
            //### BEDAV LINK 120326:
            //"Plan Sp% WE (Limit)" := ("Plan VK WE (Limit)" - "Plan EK WE (Limit)") / "Plan EK WE (Limit)" * 100
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Purchase %", PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Cost Am. Purchase")
        else
            if Round(PlanView_RT."Plan Sales Am. Purchase", 0.01) <> 0 then
                PlanView_RT."Plan Calc. Purchase %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneBestand(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Cost Closing Inv.", 0.01) <> 0 then
            //### BEDAV LINK 120326:
            //"Plan Sp% Endbestand" := ("Plan VK Endbestand" - "Plan EK Endbestand") / "Plan EK Endbestand" * 100
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Closing Inv. %", PlanView_RT."Plan Sales Closing Inv.", PlanView_RT."Plan Cost Closing Inv.")
        else
            if Round(PlanView_RT."Plan Sales Closing Inv.", 0.01) <> 0 then
                PlanView_RT."Plan Calc. Closing Inv. %" := 0;

        if Round(PlanView_RT."Plan Cost Init. Inv.", 0.01) <> 0 then
            //### BEDAV LINK 120326:
            //"Plan Sp% Anfangsbestand" := ("Plan VK Anfangsbestand" - "Plan EK Anfangsbestand") / "Plan EK Anfangsbestand" * 100
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Init. Inv. %", PlanView_RT."Plan Sales Init. Inv.", PlanView_RT."Plan Cost Init. Inv.")
        else
            if Round(PlanView_RT."Plan Sales Init. Inv.", 0.01) <> 0 then
                PlanView_RT."Plan Calc. Init. Inv. %" := 0;

    end;

    [Scope('OnPrem')]
    procedure PlanSpanneEndbestand(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Cost Closing Inv.", 0.01) <> 0 then
            //### BEDAV LINK 120326:
            //"Plan Sp% Endbestand" := ("Plan VK Endbestand" - "Plan EK Endbestand") / "Plan EK Endbestand" * 100
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Closing Inv. %", PlanView_RT."Plan Sales Closing Inv.", PlanView_RT."Plan Cost Closing Inv.")
        else
            //IF Round("Plan VK Endbestand", 0.01) <> 0 THEN
            PlanView_RT."Plan Calc. Closing Inv. %" := 0;
    end;

    [Scope('OnPrem')]
    procedure BerechneLUG(var PlanView_RT: Record "BET FN Planning View")
    begin
        //### LUG nur nach EK
        if Round(PlanView_RT."Plan Cost Avg. Inv.", 0.01) <> 0 then
            PlanView_RT."Plan Inv. Turnover" := PlanView_RT."Plan Cost of Sales" / PlanView_RT."Plan Cost Avg. Inv."
        else
            PlanView_RT."Plan Inv. Turnover" := 0;

        if PlanView_RT."Plan Inv. Turnover" < 0 then
            PlanView_RT."Plan Inv. Turnover" := 0;

    end;

    [Scope('OnPrem')]
    procedure VJBerechneAlles(var PlanView_RT: Record "BET FN Planning View")
    begin
        PlanKorrekturVK(PlanView_RT);
        PlanKorrekturMenge(PlanView_RT);
        //### 071123
        //### 090615
        /*
          "Vgl. EK Endbestand" := "Vgl. EK Anfangsbestand" + "Vgl. EK WE (Limit)" - "Vgl. EK Umsatz";
          "Vgl. VK Endbestand" := "Vgl. VK Anfangsbestand"
                                  + "Vgl. VK WE (Limit)"
                                  - "Vgl. VK Umsatz"
                                  - "Vgl. VK BPA"
                                  - "Vgl. VK Umsatz PÄ";

          "Vgl. Menge Endbestand" := "Vgl. Menge Anfangsbestand" + "Vgl. Menge WE (Limit)" - "Vgl. Menge Umsatz";
        */
        //### 071123
        PlanView_RT."Ref. Cost Inv. Change" := PlanView_RT."Ref. Cost Closing Inv." - PlanView_RT."Ref. Cost Init. Inv.";
        PlanView_RT."Ref. Sales Inv. Change" := PlanView_RT."Ref. Sales Closing Inv." - PlanView_RT."Ref. Sales Init. Inv.";
        PlanView_RT."Ref. Qty. Inv. Change" := PlanView_RT."Ref. Qty. Closing Inv." - PlanView_RT."Ref. Qty. Init. Inv.";

        if PlanView_RT."Ref. Qty. Sale" <> 0 then
            PlanView_RT."Ref. Qty. Closing Inv. %" := PlanView_RT."Ref. Qty. Closing Inv." / PlanView_RT."Ref. Qty. Sale" * 100
        else
            PlanView_RT."Ref. Qty. Closing Inv. %" := 0;
        //#### ALT ####
        PlanView_RT."Ref. Cost Avg. Inv." := (PlanView_RT."Ref. Cost Init. Inv." + PlanView_RT."Ref. Cost Closing Inv.") / 2;
        PlanView_RT."Ref. Sales Avg. Inv." := (PlanView_RT."Ref. Sales Init. Inv." + PlanView_RT."Ref. Sales Closing Inv.") / 2;
        PlanView_RT."Ref. Qty. Avg. Inv." := (PlanView_RT."Ref. Qty. Init. Inv." + PlanView_RT."Ref. Qty. Closing Inv.") / 2;

        if PlanView_RT."Ref. Qty. Sale" <> 0 then
            PlanView_RT."Ref. S.Price Sales" := PlanView_RT."Ref. Sales Amount" / PlanView_RT."Ref. Qty. Sale"
        else
            PlanView_RT."Ref. S.Price Sales" := 0;

        if PlanView_RT."Ref. Qty. Sale" <> 0 then
            PlanView_RT."Ref. S.Price incl. Discount" := (PlanView_RT."Ref. Sales Amount" + PlanView_RT."Ref. Sales Discount") / PlanView_RT."Ref. Qty. Sale"
        else
            PlanView_RT."Ref. S.Price incl. Discount" := 0;

        if PlanView_RT."Ref. Qty. Sale" <> 0 then
            PlanView_RT."Ref. P.Price Sales" := PlanView_RT."Ref. Cost of Sales" / PlanView_RT."Ref. Qty. Sale"
        else
            PlanView_RT."Ref. P.Price Sales" := 0;

        if PlanView_RT."Ref. Qty. Purchase" <> 0 then
            PlanView_RT."Ref. P.Price Purchase" := PlanView_RT."Ref. Cost Am. Purchase" / PlanView_RT."Ref. Qty. Purchase"
        else
            PlanView_RT."Ref. P.Price Purchase" := 0;

        if PlanView_RT."Ref. Qty. Purchase" <> 0 then
            PlanView_RT."Ref. S.Price Purchase" := PlanView_RT."Ref. Sales Am. Purchase" / PlanView_RT."Ref. Qty. Purchase"
        else
            PlanView_RT."Ref. S.Price Purchase" := 0;

        if PlanView_RT."Ref. Qty. Closing Inv." <> 0 then
            PlanView_RT."Ref. P.Price Closing Inv." := PlanView_RT."Ref. Cost Closing Inv." / PlanView_RT."Ref. Qty. Closing Inv."
        else
            PlanView_RT."Ref. P.Price Closing Inv." := 0;

        if PlanView_RT."Ref. Qty. Closing Inv." <> 0 then
            PlanView_RT."Ref. S.Price Closing Inv." := PlanView_RT."Ref. Sales Closing Inv." / PlanView_RT."Ref. Qty. Closing Inv."
        else
            PlanView_RT."Ref. S.Price Closing Inv." := 0;

        if PlanView_RT."Ref. Qty. Init. Inv." <> 0 then
            PlanView_RT."Ref. P.Price Init. Inv." := PlanView_RT."Ref. Cost Init. Inv." / PlanView_RT."Ref. Qty. Init. Inv."
        else
            PlanView_RT."Ref. P.Price Init. Inv." := 0;

        if PlanView_RT."Ref. Qty. Init. Inv." <> 0 then
            PlanView_RT."Ref. S.Price Init. Inv." := PlanView_RT."Ref. Sales Init. Inv." / PlanView_RT."Ref. Qty. Init. Inv."
        else
            PlanView_RT."Ref. S.Price Init. Inv." := 0;

        if PlanView_RT."Ref. Sales Amount" <> 0 then
            PlanView_RT."Ref. Sales Discount %" := PlanView_RT."Ref. Sales Discount" / PlanView_RT."Ref. Sales Amount" * 100
        else
            PlanView_RT."Ref. Sales Discount %" := 0;

        if PlanView_RT."Ref. Cost of Sales" <> 0 then
            //### BEDAV LINK 120326:
            //"Vgl. Sp% Umsatz" := ("Vgl. VK Umsatz" - "Vgl. EK Umsatz") / "Vgl. EK Umsatz" * 100
            BerechneSPausVKundEK(PlanView_RT."Ref. Calc. Sales %", PlanView_RT."Ref. Sales Amount", PlanView_RT."Ref. Cost of Sales")
        else
            PlanView_RT."Ref. Calc. Sales %" := 0;

        if PlanView_RT."Ref. Cost of Sales" <> 0 then
            //### BEDAV LINK 120326:
            //"Vgl. Sp% Umsatz mit PÄ" := ("Vgl. VK Umsatz" + "Vgl. VK Umsatz PÄ" - "Vgl. EK Umsatz") / "Vgl. EK Umsatz" * 100
            BerechneSPausVKundEK(PlanView_RT."Ref. Calc. Sales incl. Disc. %", PlanView_RT."Ref. Sales Amount" + PlanView_RT."Ref. Sales Discount", PlanView_RT."Ref. Cost of Sales")
        else
            PlanView_RT."Ref. Calc. Sales incl. Disc. %" := 0;

        if PlanView_RT."Ref. Cost Am. Purchase" <> 0 then
            //### BEDAV LINK 120326:
            //"Vgl. Sp% WE (Limit)" := ("Vgl. VK WE (Limit)" - "Vgl. EK WE (Limit)") / "Vgl. EK WE (Limit)" * 100
            BerechneSPausVKundEK(PlanView_RT."Ref. Calc. Purchase %", PlanView_RT."Ref. Sales Am. Purchase", PlanView_RT."Ref. Cost Am. Purchase")
        else
            PlanView_RT."Ref. Calc. Purchase %" := 0;

        if PlanView_RT."Ref. Cost Closing Inv." <> 0 then
            //### BEDAV LINK 120326:
            //"Vgl. Sp% Endbestand" := ("Vgl. VK Endbestand" - "Vgl. EK Endbestand") / "Vgl. EK Endbestand" * 100
            BerechneSPausVKundEK(PlanView_RT."Ref. Calc. Closing Inv. %", PlanView_RT."Ref. Sales Closing Inv.", PlanView_RT."Ref. Cost Closing Inv.")
        else
            PlanView_RT."Ref. Calc. Closing Inv. %" := 0;

        if PlanView_RT."Ref. Cost Init. Inv." <> 0 then
            //### BEDAV LINK 120326:
            //"Vgl. Sp% Anfangsbestand" := ("Vgl. VK Anfangsbestand" - "Vgl. EK Anfangsbestand") / "Vgl. EK Anfangsbestand" * 100
            BerechneSPausVKundEK(PlanView_RT."Ref. Calc. Init. Inv. %", PlanView_RT."Ref. Sales Init. Inv.", PlanView_RT."Ref. Cost Init. Inv.")
        else
            PlanView_RT."Ref. Calc. Init. Inv. %" := 0;
        //### NEU (26.01.07)
        if PlanView_RT."Ref. Sales Amount" <> 0 then
            PlanView_RT."Ref. Gross Sales Pr. Red. %" := PlanView_RT."Ref. Gross Sales Pr. Reduction" * 100 / PlanView_RT."Ref. Sales Amount"
        else
            PlanView_RT."Ref. Gross Sales Pr. Red. %" := 0;
        //### LUG nur nach EK
        if Round(PlanView_RT."Ref. Cost Avg. Inv.", 0.01) <> 0 then
            PlanView_RT."Ref. Inv. Turnover" := PlanView_RT."Ref. Cost of Sales" / PlanView_RT."Ref. Cost Avg. Inv."
        else
            PlanView_RT."Ref. Inv. Turnover" := 0;
        if PlanView_RT."Ref. Inv. Turnover" < 0 then
            PlanView_RT."Ref. Inv. Turnover" := 0;


    end;

    [Scope('OnPrem')]
    procedure BerechneSonstigePreise(var PlanView_RT: Record "BET FN Planning View")
    begin
        if Round(PlanView_RT."Plan Qty. Sale", 1) <> 0 then
            PlanView_RT."Plan S.Price incl. Discount" := PlanView_RT."Plan Sal. Am. incl. Discount" / PlanView_RT."Plan Qty. Sale"
        else
            PlanView_RT."Plan S.Price incl. Discount" := 0;
        if Round(PlanView_RT."Plan Qty. Closing Inv.", 1) <> 0 then begin
            PlanView_RT."Plan S.Price Closing Inv." := PlanView_RT."Plan Sales Closing Inv." / PlanView_RT."Plan Qty. Closing Inv.";
            PlanView_RT."Plan P.Price Closing Inv." := PlanView_RT."Plan Cost Closing Inv." / PlanView_RT."Plan Qty. Closing Inv.";
        end else begin
            PlanView_RT."Plan S.Price Closing Inv." := 0;
            PlanView_RT."Plan P.Price Closing Inv." := 0;
        end;

    end;

    [Scope('OnPrem')]
    procedure RecReset(var RecView_RT: Record "BET FN Planning View"; xRecView_PT: Record "BET FN Planning View")
    begin
        RecView_RT := xRecView_PT;
        RecView_RT.Modify();
        exit;
    end;

    [Scope('OnPrem')]
    procedure Berechne_WE_Kalk(var PlanView_RT: Record "BET FN Planning View")
    begin
        if (Round(PlanView_RT."Plan Cost Am. Purchase", 0.01) <> 0) and
               (Round(PlanView_RT."Plan Sales Am. Purchase", 0.01) <> 0) then
            //### BEDAV LINK 120326:
            //"Plan Sp% WE (Limit)" := ("Plan VK WE (Limit)" - "Plan EK WE (Limit)") / "Plan EK WE (Limit)" * 100;
            BerechneSPausVKundEK(PlanView_RT."Plan Calc. Purchase %", PlanView_RT."Plan Sales Am. Purchase", PlanView_RT."Plan Cost Am. Purchase");
    end;

    [Scope('OnPrem')]
    procedure CheckValidityEK(var PlanView_PT: Record "BET FN Planning View"; PlanView_xRec_PT: Record "BET FN Planning View")
    begin
        if DepMatrix_GT."Cost Value (Margin)" = DepMatrix_GT."Cost Value (Margin)"::Margin then begin
            //### wenn VK-Umsatz=0 und Kalk.>0 dann Fehlermeldung:
            if (PlanView_PT."Plan Sales Amount" = 0) and (PlanView_PT."Plan Calc. Sales %" > 0) then begin
                //error(Text008);
                Message(FixValueMustNotBeZeroErr);
                RecReset(PlanView_PT, PlanView_xRec_PT);
            end;
        end;
        //...
    end;

    [Scope('OnPrem')]
    procedure BerechneEKausVKundSP(var EK_R: Decimal; VK_P: Decimal; SP_P: Decimal)
    begin
        //### BEDAV LINK 120326...
        if PlanDoc_GT."Calculation Type" = PlanDoc_GT."Calculation Type"::Calculation then begin
            if (SP_P + 100) <> 0 then
                EK_R := 100 * VK_P / (SP_P + 100)   //### Aufschlag
            else
                EK_R := 0;
        end else begin
            EK_R := VK_P * (100 - SP_P) / 100;  //### Abschlag/Spanne
        end;
        //### ...BEDAV LINK 120326
    end;

    [Scope('OnPrem')]
    procedure BerechneVKausEKundSP(var VK_R: Decimal; EK_P: Decimal; SP_P: Decimal)
    begin
        //### BEDAV LINK 120326...
        if PlanDoc_GT."Calculation Type" = PlanDoc_GT."Calculation Type"::Calculation then
            VK_R := (SP_P + 100) * EK_P / 100
        else begin
            if (100 - SP_P) <> 0 then
                VK_R := EK_P / (100 - SP_P) * 100
            else
                VK_R := 0;
        end;
        //### ...BEDAV LINK 120326
    end;

    [Scope('OnPrem')]
    procedure BerechneSPausVKundEK(var SP_R: Decimal; VK_P: Decimal; EK_P: Decimal)
    begin
        //### BEDAV LINK 120326...
        if PlanDoc_GT."Calculation Type" = PlanDoc_GT."Calculation Type"::Calculation then begin
            if EK_P <> 0 then
                SP_R := (VK_P - EK_P) / EK_P * 100
            else
                SP_R := 0
        end else begin
            if VK_P <> 0 then
                SP_R := (VK_P - EK_P) / VK_P * 100
            else
                SP_R := 0;
        end;
        //### ...BEDAV LINK 120326
    end;

    [Scope('OnPrem')]
    procedure SetPlanDoc(PlanDoc_PT: Record "BET FN Planning Document")
    begin
        //### BEDAV LINK 120326 : für separaten Aufruf der Kalkulationsberechnungen aus Masken:
        PlanDoc_GT := PlanDoc_PT;
    end;

    [Scope('OnPrem')]
    procedure CalcTotalPlanSalesAmount(var PlanView_RT: Record "BET FN Planning View"; UpdatePercentage_P: Boolean): Decimal
    var
        PlanCube_LT: Record "BET FN Planning Value Cube";
        i_L: Integer;
    begin
        //### BEDAV ASH 160107... : Berechnung des zugehörigen VJ-Gesamtumsatzes für eine Viewzeile
        //### - Zeile mit Datum --> alle zugehörigen Cubezeilen )
        //### - Ziele ohne Datum --> alle zugehörigen Cubezeilen ohne Filter auf akt. Ebenenindex

        PlanCube_LT.Reset();
        PlanCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanCube_LT.SetRange("Planning Document No.", PlanView_RT."Planning Document No.");

        i_L := 0;

        //### bei Datumsebene einen Ebenenindex zusätzlich filtern (Index der Viewzeile):
        if PlanView_RT.Date <> 0D then
            i_L := 1;

        if PlanView_RT."Planning Document Level" > (1 - i_L) then
            PlanCube_LT.SetRange("Index 1", PlanView_RT."Index 1");
        if PlanView_RT."Planning Document Level" > (2 - i_L) then
            PlanCube_LT.SetRange("Index 2", PlanView_RT."Index 2");
        if PlanView_RT."Planning Document Level" > (3 - i_L) then
            PlanCube_LT.SetRange("Index 3", PlanView_RT."Index 3");
        if PlanView_RT."Planning Document Level" > (4 - i_L) then
            PlanCube_LT.SetRange("Index 4", PlanView_RT."Index 4");
        if PlanView_RT."Planning Document Level" > (5 - i_L) then
            PlanCube_LT.SetRange("Index 5", PlanView_RT."Index 5");

        PlanCube_LT.CalcSums("Plan Sales Amount");

        //### optional gleich ins Rec zurückschreiben:
        if UpdatePercentage_P then begin
            if PlanCube_LT."Plan Sales Amount" <> 0 then
                PlanView_RT."Plan Sales Percentage" := PlanView_RT."Plan Sales Amount" / PlanCube_LT."Plan Sales Amount" * 100
            else
                PlanView_RT."Plan Sales Percentage" := 0;
        end;

        exit(PlanCube_LT."Plan Sales Amount");
        //### ...BEDAV ASH 160107
    end;

    [Scope('OnPrem')]
    procedure CalcClosingInventory(var PlanView_RT: Record "BET FN Planning View")
    begin
        //### Berechnung Endbestände EK, VK, Menge

        PlanView_RT."Plan Sales Closing Inv." := PlanView_RT."Plan Sales Init. Inv."
                                                 - PlanView_RT."Plan Sales Amount"
                                                 - PlanView_RT."Plan Sales Discount"
                                                 - PlanView_RT."Plan Gross Sales Pr. Reduction"
                                                 + PlanView_RT."Plan Sales Am. Purchase";

        PlanView_RT."Plan Cost Closing Inv." := PlanView_RT."Plan Cost Init. Inv."
                                                - PlanView_RT."Plan Cost of Sales"
                                                + PlanView_RT."Plan Cost Am. Purchase";

        PlanView_RT."Plan Qty. Closing Inv." := PlanView_RT."Plan Qty. Init. Inv."
                                                - PlanView_RT."Plan Qty. Sale"
                                                + PlanView_RT."Plan Qty. Purchase";
    end;
}

