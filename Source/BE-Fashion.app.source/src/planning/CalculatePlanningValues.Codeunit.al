codeunit 5138636 "Calculate Planning Values"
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
        PlanDoc_GT: Record "Planning Document";
        DepMatrix_GT: Record "Planning Document";
        BoolVar_G: Boolean;
        PricesMustBeGreaterThanZeroErr: Label 'Preise müssen größer als 0 sein.';
        PriceChangeMustNotBeZeroErr: Label 'Preisänderung %1 muß < 100 sein.', Comment = '%1';
        FixAmountMustNotBeZeroErr: Label 'Fixierte Menge %1 darf nicht 0 sein.', Comment = '%1';
        FixValueMustNotBeZeroErr: Label 'Fixierter Wert %1 darf nicht 0 sein.', Comment = '%1';
        NegativeInventoryNotPossibleErr: Label 'Negativer Bestand ist nicht zulässig.';
        FixPriceMustNotBeZeroErr: Label 'Fixierter Preis %1 darf nicht 0 sein.', Comment = '%1';

    [Scope('OnPrem')]
    procedure EnterFromViewTable(var PlanView_RT: Record "Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "Planning View")
    var
        PlanningOrderNotFoundErr: Label 'Planungsbeleg nicht gefunden.';
    begin
        PlanDoc_GT.Get(PlanView_RT."Planning Document No.");
        //### 13.04.07: Berechnungsvorschriften nicht mehr pro Ebene sondern pro Beleg:
        if not DepMatrix_GT.Get(PlanView_RT."Planning Document No.") then    //### DepMatrix = PlanDoc
            Error(PlanningOrderNotFoundErr);

        case PlanDoc_GT."Document Type" of
            PlanDoc_GT."Document Type"::"Planning Document":
                StartCalculation(PlanView_RT, FieldNo_P, CurrFieldNo_P, PlanView_xRec_VP);
            PlanDoc_GT."Document Type"::"Control Document":
                //StartCalculationControlDoc(PlanView_RT, FieldNoLoc_P, CurrFieldNoLoc_P, PlanView_xRec_VP);
                StartCalculation(PlanView_RT, FieldNo_P, CurrFieldNo_P, PlanView_xRec_VP);
        end;
    end;

    [Scope('OnPrem')]
    procedure StartCalculation(var PlanView_RT: Record "Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "Planning View")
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

        with PlanView_RT do begin
            case FieldNo_P of

                //##########
                //### VK ###
                //##########

                2010:  //### Plan VK Umsatz
                    begin
                        CalcTotalPlanSalesAmount(PlanView_RT, true);   //### BEDAV ASH 160107 : %-Anteil neu berechnen (Basis: PlanCube)

                        //### 070806
                        //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                        case DepMatrix_GT."Sales Value (Margin)" of
                            DepMatrix_GT."Sales Value (Margin)"::"Cost Value":       //### EK Umsatz berechnen:
                                begin
                                    //### berechne EK, VK PÄ aus Kalk und PÄ:
                                    //### EK:
                                    if "Plan Sales Amount" <> 0 then
                                        BerechneEKausVKundSP("Plan Cost of Sales", "Plan Sales Amount", "Plan Calc. Sales %")  //### BEDAV LINK 120326
                                    else
                                        ;
                                    //IF "Plan Cost of Sales" <> 0 THEN
                                    //  ERROR(Text008);

                                    //### VK PÄ aus Kalk:
                                    //### BEDAV LINK 120326:
                                    BerechneVKausEKundSP("Plan Sal. Am. incl. Discount", "Plan Cost of Sales", "Plan Calc. Sales incl. Disc. %");

                                    "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
                                    Berechne_VK_int(PlanView_RT);
                                end;

                            DepMatrix_GT."Sales Value (Margin)"::Margin:
                                begin
                                    Berechne_PÄ_int(PlanView_RT, 2010);
                                    if FieldNo_P = CurrFieldNo_P then
                                        VKBerechneAusUmsatz(PlanView_RT);   //### Änd. v. Umsatz: WE oder EB berechnen?
                                    Berechne_VK_int(PlanView_RT);
                                end;
                        end;
                    end;

                2011:  //### Plan VK Umsatz Teuerung/Korrektur %
                    if "Ref. Sales Amount" <> 0 then begin
                        "Plan Sales Amount" := ("Plan Sal. Am. Difference %" + 100) * "Ref. Sales Amount" / 100;

                        StartCalculation(PlanView_RT, 2010, 2010, PlanView_xRec_VP);
                    end;

                2012:  //### Plan VK Umsatz mit PÄ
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


                2020:  //### Plan VK Umsatz PÄ
                    begin
                        Berechne_PÄ_int(PlanView_RT, 2020);
                        "PlanPÄ%"(PlanView_RT);           //### "Plan VK Umsatz PÄ %"  (aus pä + umsatz mit pä)
                        if BoolVar_G then
                            VKBerechneAusUmsatz(PlanView_RT);
                        //### bei PÄ nicht mehr EK berechnen, sondern _immer_ Kalkulation:
                        Berechne_WE_Kalk(PlanView_RT);
                    end;

                2021:  //### Plan VK Umsatz PÄ %
                    if "Plan Sales Discount %" >= 100 then
                        Error(PriceChangeMustNotBeZeroErr, '%')
                    else begin
                        Berechne_PÄ_int(PlanView_RT, 2021);
                        "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
                        if BoolVar_G then
                            VKBerechneAusUmsatz(PlanView_RT);
                        //### bei PÄ nicht mehr EK berechnen, sondern _immer_ Kalkulation:
                        Berechne_WE_Kalk(PlanView_RT);
                    end;

                2030:  //### Plan Anfangsbestand VK
                    begin
                        if (CurrFieldNo_P = FieldNo_P) and
                           (Date <> 0D) and
                           (not "First Month") then
                            Error(StartInventoryInsertNotAllowedErr);
                        Berechne_VK_int(PlanView_RT);
                    end;

                2031:  //###  Plan Endbestand VK
                    begin
                        "Plan Sales Am. Purchase" := "Plan Sales Closing Inv." - "Plan Sales Init. Inv." + "Plan Sales Amount" +
                                                "Plan Sales Discount" + "Plan Gross Sales Pr. Reduction"; // - "Plan VK Lageränderung";
                        Berechne_VK_int(PlanView_RT);
                    end;

                2032: //### Plan Lageränderung VK
                    begin
                        if ("Plan Sales Init. Inv." + "Plan Sales Inv. Change") > 0 then
                            "Plan Sales Am. Purchase" := "Plan Sales Inv. Change" + "Plan Sales Amount" + "Plan Sales Discount" + "Plan Gross Sales Pr. Reduction"
                        else
                            Error(NegativeInventoryNotPossibleErr);
                        Berechne_VK_int(PlanView_RT);
                    end;

                2040:  //### Plan BPA VK
                    Berechne_VK_int(PlanView_RT);

                2041:  //### Plan BPA VK %
                    begin
                        "Plan Gross Sales Pr. Reduction" := "Plan Sales Amount" * "Plan Gross Sales Pr. Red. %" / 100;
                        Berechne_VK_int(PlanView_RT);
                    end;

                2050:  //### Plan WE (Limit) VK
                    if FieldNo_P = CurrFieldNo_P then
                        //### 070806 : Berechnung ohne Bestände
                        //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                        if PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand then
                            case DepMatrix_GT."Sales Value (Margin)" of
                                DepMatrix_GT."Sales Value (Margin)"::"Cost Value":       //### EK Umsatz berechnen:
                                    begin
                                        //### berechne EK Limit, EK Umsatz, VK Umsatz, VK Umsatz mit PÄ, PÄ:
                                        //### EK Limit:
                                        if "Plan Sales Am. Purchase" <> 0 then
                                            //### BEDAV LINK 120326:
                                            BerechneEKausVKundSP("Plan Cost Am. Purchase", "Plan Sales Am. Purchase", "Plan Calc. Purchase %")
                                        else
                                            if "Plan Cost Am. Purchase" <> 0 then
                                                Error(FixValueMustNotBeZeroErr);
                                        //### EK Umsatz:
                                        "Plan Cost of Sales" := "Plan Cost Am. Purchase";
                                        //### VK Umsatz:
                                        if "Plan Cost of Sales" <> 0 then
                                            //### BEDAV LINK 120326:
                                            BerechneVKausEKundSP("Plan Sales Amount", "Plan Cost of Sales", "Plan Calc. Sales %")
                                        else
                                            if "Plan Sales Amount" <> 0 then
                                                Error(FixValueMustNotBeZeroErr);
                                        //### VK PÄ aus Kalk:
                                        //### BEDAV LINK 120326:
                                        BerechneVKausEKundSP("Plan Sal. Am. incl. Discount", "Plan Cost of Sales", "Plan Calc. Sales incl. Disc. %");
                                        "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
                                    end;
                                DepMatrix_GT."Sales Value (Margin)"::Margin:
                                    begin
                                        VKBerechneAusWE(PlanView_RT);
                                        Berechne_VK_int(PlanView_RT);
                                    end;
                            end

                        else begin
                            VKBerechneAusWE(PlanView_RT);
                            Berechne_VK_int(PlanView_RT);
                        end;


                //##############
                //### Mengen ###
                //##############

                2110:  //### Plan Menge Umsatz
                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);

                2111:  //### Plan Menge Umsatz Entw. %
                    if "Ref. Qty. Sale" <> 0 then begin  //### nur wenn Vergleichsdaten vorhanden
                        "Plan Qty. Sale" := "Ref. Qty. Sale" + ("Ref. Qty. Sale" * "Plan Qty. Sale Diff. %" / 100);
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end else
                        "Plan Qty. Sale Diff. %" := 0;
                    
                2130:  //### Plan Anfangsbestand Menge
                    begin
                        if (CurrFieldNo_P = FieldNo_P) and
                           (Date <> 0D) and
                           (not "First Month") then
                            Error(StartInventoryInsertNotAllowedErr);
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end;

                2131:  //### Plan Menge Endbestand
                    begin
                        "Plan Qty. Purchase" := "Plan Qty. Closing Inv." - "Plan Qty. Init. Inv." + "Plan Qty. Sale";
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end;

                2132:  //### Plan Menge Lageränderung
                    begin
                        if ("Plan Qty. Init. Inv." + "Plan Qty. Inv. Change") > 0 then
                            "Plan Qty. Purchase" := "Plan Qty. Inv. Change" + "Plan Qty. Sale"
                        else
                            Error(NegativeInventoryNotPossibleErr);
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end;

                2133:  //### Plan Menge Endbestand %
                    begin
                        "Plan Qty. Purchase" := ("Plan Qty. Closing Inv. %" / 100 * "Plan Qty. Sale")
                                                    - "Plan Qty. Init. Inv." + "Plan Qty. Sale";
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end;

                2150:  //### Plan Menge WE (Limit)
                    if BoolVar_G then begin
                        MengeBerechneAusWE(PlanView_RT);
                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                    end;


                //##########
                //### EK ###
                //##########

                2210:  //### Plan Umsatz EK
                    //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                    case DepMatrix_GT."Cost Value (Margin)" of
                        DepMatrix_GT."Cost Value (Margin)"::"Sales Value":       //### VK Umsatz berechnen:
                            begin
                                //### berechne VK, VK PÄ aus Kalk und PÄ:
                                //### VK:
                                if "Plan Cost of Sales" <> 0 then
                                    //### BEDAV LINK 120326:
                                    BerechneVKausEKundSP("Plan Sales Amount", "Plan Cost of Sales", "Plan Calc. Sales %")
                                else
                                    ;
                                //IF "Plan Sales Amount" <> 0 THEN
                                //  ERROR(Text008);

                                //### VK PÄ aus Kalk:
                                //### BEDAV LINK 120326:
                                BerechneVKausEKundSP("Plan Sal. Am. incl. Discount", "Plan Cost of Sales", "Plan Calc. Sales incl. Disc. %");
                                "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;

                        DepMatrix_GT."Cost Value (Margin)"::Margin:
                            begin
                                CheckValidityEK(PlanView_RT, PlanView_xRec_VP);   // ....
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;

                2230:  //### Plan Anfangsbestand EK
                    begin
                        if (CurrFieldNo_P = FieldNo_P) and
                           (Date <> 0D) and
                           (not "First Month") then
                            Error(StartInventoryInsertNotAllowedErr);

                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                    end;

                2231: //### Plan Endbestand EK
                    begin
                        "Plan Cost Am. Purchase" := "Plan Cost Closing Inv." - "Plan Cost Init. Inv." + "Plan Cost of Sales";
                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                    end;

                2232:  //### Plan Lageränderung EK
                    begin
                        //### wenn VK-Limit=0 und Kalk.>0 dann Fehlermeldung:
                        if ("Plan Sales Am. Purchase" = 0) and ("Plan Calc. Purchase %" > 0) then begin
                            Message(FixValueMustNotBeZeroErr);
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                        end;

                        if ("Plan Cost Init. Inv." + "Plan Cost Inv. Change") > 0 then
                            "Plan Cost Am. Purchase" := "Plan Cost Inv. Change" + "Plan Cost of Sales"
                        else
                            Error(NegativeInventoryNotPossibleErr);
                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                    end;

                2250:  //### Plan WE (Limit) EK

                    if FieldNo_P = CurrFieldNo_P then
                        //### 070806 : Berechnung ohne Bestände
                        //### wenn Kalkulation fix ist, dann PÄ aus Kalk. neu berechnen!
                        if PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand then
                            case DepMatrix_GT."Cost Value (Margin)" of
                                DepMatrix_GT."Cost Value (Margin)"::"Sales Value":       //### EK Umsatz berechnen:
                                    begin
                                        //### berechne EK Umsatz, VK Limit, VK Umsatz, VK Umsatz mit PÄ, PÄ:
                                        //### EK Umsatz:
                                        "Plan Cost of Sales" := "Plan Cost Am. Purchase";

                                        //### VK Umsatz:
                                        if "Plan Cost of Sales" <> 0 then
                                            //### BEDAV LINK 120326:
                                            BerechneVKausEKundSP("Plan Sales Amount", "Plan Cost of Sales", "Plan Calc. Sales %")
                                        else
                                            if "Plan Sales Amount" <> 0 then
                                                Error(FixValueMustNotBeZeroErr);
                                        //### VK PÄ aus Kalk:
                                        //### BEDAV LINK 120326:
                                        BerechneVKausEKundSP("Plan Sal. Am. incl. Discount", "Plan Cost of Sales", "Plan Calc. Sales incl. Disc. %");
                                        "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
                                    end;
                                DepMatrix_GT."Sales Value (Margin)"::Margin:
                                    begin
                                        EKBerechneAusWE(PlanView_RT);
                                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                    end;
                            end

                        else begin
                            EKBerechneAusWE(PlanView_RT);
                            Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                        end;


                //##############
                //### Preise ###
                //##############


                //#################
                //### VK-Preise ###
                //#################

                2310:  //### Plan d. VKP Umsatz
                    begin
                        if "Plan S.Price Sales" <= 0 then
                            Error(PricesMustBeGreaterThanZeroErr);

                        //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                        if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Cost Value" then
                            //"Plan d.EKP Umsatz" := 100 * "Plan d.VKP Umsatz" / ("Plan Sp% Umsatz" + 100);
                            //### BEDAV LINK 120326:
                            BerechneEKausVKundSP("Plan P.Price Sales", "Plan S.Price Sales", "Plan Calc. Sales %");
                        case DepMatrix_GT."Sales Price" of
                            //### Berechne VK:
                            DepMatrix_GT."Sales Price"::"Sales Value":
                                begin
                                    if "Plan Qty. Sale" <> 0 then
                                        "Plan Sales Amount" := "Plan S.Price Sales" * "Plan Qty. Sale"
                                    else
                                        if "Plan Sales Amount" = 0 then
                                            "Plan Sales Amount" := "Plan S.Price Sales" * "Plan Qty. Sale"
                                        else
                                            Error(FixAmountMustNotBeZeroErr, '(VK Umsatz)');    //### bei Menge=0 und Wert<>0 : Fehlerm. (verhindert Überschreiben d. Wertes)
                                    if BoolVar_G then
                                        VKBerechneAusUmsatz(PlanView_RT);
                                    Berechne_VK_int(PlanView_RT);
                                end;

                            //### Berechne Menge:
                            DepMatrix_GT."Unit Price"::Quantity:
                                begin
                                    if "Plan Sales Amount" <> 0 then
                                        "Plan Qty. Sale" := "Plan Sales Amount" / "Plan S.Price Sales"
                                    else
                                        if "Plan Qty. Sale" <> 0 then
                                            Error(FixValueMustNotBeZeroErr, '(VK Umsatz)');
                                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                end;
                        end;
                    end;

                2330:  //### Plan d. VKP Limit
                    begin
                        if "Plan S.Price Purchase" <= 0 then
                            Error(PricesMustBeGreaterThanZeroErr);

                        //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                        if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Cost Value" then
                            //"Plan d.EKP WE (Limit)" := 100 * "Plan d.VKP WE (Limit)" / ("Plan Sp% WE (Limit)" + 100);
                            //### BEDAV LINK 120326:
                            BerechneEKausVKundSP("Plan P.Price Purchase", "Plan S.Price Purchase", "Plan Calc. Purchase %");

                        case DepMatrix_GT."Sales Price" of
                            DepMatrix_GT."Sales Price"::"Sales Value":
                                begin
                                    if "Plan Qty. Purchase" <> 0 then
                                        "Plan Sales Am. Purchase" := "Plan Qty. Purchase" * "Plan S.Price Purchase"
                                    else
                                        if "Plan Sales Am. Purchase" <> 0 then
                                            Error(FixAmountMustNotBeZeroErr, '(VK WE Limit)');

                                    if BoolVar_G then
                                        VKBerechneAusWE(PlanView_RT);
                                    Berechne_VK_int(PlanView_RT);
                                end;
                            DepMatrix_GT."Sales Price"::Quantity:
                                begin
                                    if "Plan Sales Am. Purchase" <> 0 then
                                        "Plan Qty. Purchase" := "Plan Sales Am. Purchase" / "Plan S.Price Purchase"
                                    else
                                        if "Plan Qty. Purchase" <> 0 then
                                            Error(FixValueMustNotBeZeroErr, '(VK WE Limit)');

                                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                end;
                        end;
                    end;

                2340:  //### Plan d. VKP Anfangsbestand
                    begin
                        if "Plan S.Price Init. Inv." <= 0 then
                            Error(PricesMustBeGreaterThanZeroErr);

                        //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                        if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Cost Value" then
                            //"Plan d.EKP Anfangsbestand" := 100 * "Plan d.VKP Anfangsbestand" / ("Plan Sp% Anfangsbestand" + 100);
                            //### BEDAV LINK 120326:
                            BerechneEKausVKundSP("Plan P.Price Init. Inv.", "Plan S.Price Init. Inv.", "Plan Calc. Init. Inv. %");

                        if (CurrFieldNo_P = FieldNo_P) and (not "First Month") then
                            Error(StartInventoryInsertNotAllowedErr);
                        case DepMatrix_GT."Sales Price" of
                            DepMatrix_GT."Sales Price"::"Sales Value":        //### VKW
                                begin
                                    if "Plan Qty. Init. Inv." <> 0 then
                                        "Plan Sales Init. Inv." := "Plan S.Price Init. Inv." * "Plan Qty. Init. Inv."
                                    else
                                        if "Plan Sales Init. Inv." <> 0 then
                                            Error(FixAmountMustNotBeZeroErr, '(VK Anfangsbestand)');
                                    Berechne_VK_int(PlanView_RT);
                                end;
                            DepMatrix_GT."Sales Price"::Quantity:            //### MENGE
                                begin
                                    if "Plan Sales Init. Inv." <> 0 then
                                        "Plan Qty. Init. Inv." := "Plan Sales Init. Inv." / "Plan S.Price Init. Inv."
                                    else
                                        if "Plan Qty. Init. Inv." <> 0 then
                                            Error(FixValueMustNotBeZeroErr, '(VK Anfangsbestand)');
                                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                end;
                        end;
                    end;

                //#################
                //### EK-Preise ###
                //#################

                2410:  //### Plan d. EKP Umsatz
                    begin
                        if "Plan P.Price Sales" <= 0 then
                            Error(PricesMustBeGreaterThanZeroErr);

                        //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                        if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Sales Value" then
                            //"Plan d.VKP Umsatz" := ("Plan Sp% Umsatz" * "Plan d.EKP Umsatz") / 100 + "Plan d.EKP Umsatz";
                            //### BEDAV LINK 120326:
                            BerechneVKausEKundSP("Plan S.Price Sales", "Plan P.Price Sales", "Plan Calc. Sales %");

                        if (CurrFieldNo_P = FieldNo_P) then
                            case DepMatrix_GT."Unit Price" of
                                DepMatrix_GT."Unit Price"::"Cost Value":
                                    begin                                           //### EKW
                                        if "Plan Qty. Sale" <> 0 then
                                            "Plan Cost of Sales" := "Plan Qty. Sale" * "Plan P.Price Sales"
                                        else
                                            if "Plan Cost of Sales" <> 0 then
                                                Error(FixAmountMustNotBeZeroErr, '(EK Umsatz)');
                                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                    end;
                                DepMatrix_GT."Unit Price"::Quantity:              //### MENGE
                                    begin
                                        if "Plan Cost of Sales" <> 0 then
                                            "Plan Qty. Sale" := "Plan Cost of Sales" / "Plan P.Price Sales"
                                        else
                                            if "Plan Qty. Sale" <> 0 then
                                                Error(FixValueMustNotBeZeroErr, '(EK Umsatz)');
                                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                    end;
                            end;
                    end;

                2430:  //### Plan d.EKP WE (Limit)
                    begin
                        if "Plan P.Price Purchase" <= 0 then
                            Error(PricesMustBeGreaterThanZeroErr);

                        //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                        if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Sales Value" then
                            //"Plan d.VKP WE (Limit)" := ("Plan Sp% WE (Limit)" * "Plan d.EKP WE (Limit)") / 100 + "Plan d.EKP WE (Limit)";
                            //### BEDAV LINK 120326:
                            BerechneVKausEKundSP("Plan S.Price Purchase", "Plan P.Price Purchase", "Plan Calc. Purchase %");

                        if (CurrFieldNo_P = FieldNo_P) then
                            case DepMatrix_GT."Unit Price" of
                                DepMatrix_GT."Unit Price"::"Cost Value":          //### EKW
                                    begin
                                        if "Plan Qty. Purchase" <> 0 then
                                            "Plan Cost Am. Purchase" := "Plan Qty. Purchase" * "Plan P.Price Purchase"
                                        else
                                            if "Plan Cost Am. Purchase" <> 0 then
                                                Error(FixAmountMustNotBeZeroErr, '(EK WE Limit)');
                                        if BoolVar_G then
                                            EKBerechneAusWE(PlanView_RT);
                                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                    end;
                                DepMatrix_GT."Unit Price"::Quantity:              //### MENGE
                                    begin
                                        if "Plan Cost Am. Purchase" <> 0 then
                                            "Plan Qty. Purchase" := "Plan Cost Am. Purchase" / "Plan P.Price Purchase"
                                        else
                                            if "Plan Qty. Purchase" <> 0 then
                                                Error(FixValueMustNotBeZeroErr, '(EK WE Limit)');
                                        Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                    end;
                            end; //case
                    end;

                2440:  //### Plan d. EKP Anfangsbestand
                    begin
                        if "Plan P.Price Init. Inv." <= 0 then
                            Error(PricesMustBeGreaterThanZeroErr);

                        //### über Kalk. den VK-Preis berechnen (wenn Kalk fest) :
                        if DepMatrix_GT.Margin = DepMatrix_GT.Margin::"Sales Value" then
                            //"Plan d.VKP Anfangsbestand" := ("Plan Sp% Anfangsbestand" * "Plan d.EKP Anfangsbestand") / 100 +
                            //                              "Plan d.EKP Anfangsbestand";
                            //### BEDAV LINK 120326:
                            BerechneVKausEKundSP("Plan S.Price Init. Inv.", "Plan P.Price Init. Inv.", "Plan Calc. Init. Inv. %");

                        if (CurrFieldNo_P = FieldNo_P) and (not "First Month") then
                            Error(StartInventoryInsertNotAllowedErr);
                        case DepMatrix_GT."Unit Price" of
                            DepMatrix_GT."Unit Price"::"Cost Value":
                                begin
                                    if "Plan Qty. Init. Inv." <> 0 then
                                        "Plan Cost Init. Inv." := "Plan P.Price Init. Inv." * "Plan Qty. Init. Inv."
                                    else
                                        if "Plan Cost Init. Inv." <> 0 then
                                            Error(FixAmountMustNotBeZeroErr, '(EK Anfangsbestand)');

                                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                end;
                            DepMatrix_GT."Unit Price"::Quantity:
                                begin
                                    if "Plan Cost Init. Inv." <> 0 then
                                        "Plan Qty. Init. Inv." := "Plan Cost Init. Inv." / "Plan P.Price Init. Inv."
                                    else
                                        if "Plan Qty. Init. Inv." <> 0 then
                                            Error(FixValueMustNotBeZeroErr, '(EK Anfangsbestand)');

                                    Berechne_Mengen_int(PlanView_RT, PlanView_xRec_VP, CurrFieldNo_P);
                                end;
                        end;
                    end;


                //#######################
                //### Spannen / Kalk. ###
                //#######################

                2520:  //### Plan Umsatz-Spanne
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":       //### VK Umsatz berechnen:
                            begin
                                if "Plan Cost of Sales" <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan VK Umsatz" := ("Plan Sp% Umsatz" * "Plan EK Umsatz") / 100 + "Plan EK Umsatz"
                                    BerechneVKausEKundSP("Plan Sales Amount", "Plan Cost of Sales", "Plan Calc. Sales %")
                                else
                                    if "Plan Sales Amount" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                if BoolVar_G then
                                    VKBerechneAusUmsatz(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":        //### EK Umsatz berechnen:
                            begin
                                if "Plan Sales Amount" <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK Umsatz" := 100 * "Plan VK Umsatz" / ("Plan Sp% Umsatz" + 100)
                                    BerechneEKausVKundSP("Plan Cost of Sales", "Plan Sales Amount", "Plan Calc. Sales %")
                                else
                                    if "Plan Cost of Sales" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;

                2530:  //### Plan Umsatz-Spanne mit PÄ
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            begin
                                //### BEDAV LINK 120326:
                                //"Plan VK Umsatz mit PÄ" := ("Plan Sp% Umsatz mit PÄ" + 100) * "Plan EK Umsatz" / 100;
                                BerechneVKausEKundSP("Plan Sal. Am. incl. Discount", "Plan Cost of Sales", "Plan Calc. Sales incl. Disc. %");

                                Berechne_PÄ_int(PlanView_RT, 2012);
                                if BoolVar_G then
                                    VKBerechneAusUmsatz(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":
                            begin
                                if ("Plan Calc. Sales incl. Disc. %" + 100) <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK Umsatz" := "Plan VK Umsatz mit PÄ" /  ("Plan Sp% Umsatz mit PÄ" + 100) * 100;
                                    BerechneEKausVKundSP("Plan Cost of Sales", "Plan Sal. Am. incl. Discount", "Plan Calc. Sales incl. Disc. %");

                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;

                2540:  //### Plan WE-Spanne
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":
                            begin
                                if "Plan Cost Am. Purchase" <> 0 then
                                    //### BEDAV LINK 120326:
                                    //"Plan VK WE (Limit)" := ("Plan Sp% WE (Limit)" + 100) * "Plan EK WE (Limit)" / 100
                                    BerechneVKausEKundSP("Plan Sales Am. Purchase", "Plan Cost Am. Purchase", "Plan Calc. Purchase %")
                                else
                                    if "Plan Sales Am. Purchase" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                if BoolVar_G then
                                    VKBerechneAusWE(PlanView_RT);
                                Berechne_VK_int(PlanView_RT);
                            end;
                        DepMatrix_GT.Margin::"Cost Value":
                            begin
                                if ("Plan Sales Am. Purchase" <> 0) and
                                    (("Plan Calc. Purchase %" + 100) <> 0) then
                                    //### BEDAV LINK 120326:
                                    //"Plan EK WE (Limit)" := "Plan VK WE (Limit)" /  ("Plan Sp% WE (Limit)" + 100) * 100
                                    BerechneEKausVKundSP("Plan Cost Am. Purchase", "Plan Sales Am. Purchase", "Plan Calc. Purchase %")
                                else
                                    if "Plan Cost Am. Purchase" <> 0 then
                                        Error(FixValueMustNotBeZeroErr);

                                if BoolVar_G then
                                    EKBerechneAusWE(PlanView_RT);
                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;

                2550:  //### Plan Anfangsbestand-Spanne
                    begin
                        if (CurrFieldNo_P = FieldNo_P) and (not "First Month") then
                            Error(StartInventoryInsertNotAllowedErr);
                        case DepMatrix_GT.Margin of
                            DepMatrix_GT.Margin::"Sales Value":      //### VK berechnen
                                begin
                                    if "Plan Cost Init. Inv." <> 0 then
                                        //### BEDAV LINK 120326:
                                        //"Plan VK Anfangsbestand" := ("Plan Sp% Anfangsbestand" + 100) * "Plan EK Anfangsbestand" / 100
                                        BerechneVKausEKundSP("Plan Sales Init. Inv.", "Plan Cost Init. Inv.", "Plan Calc. Init. Inv. %")
                                    else
                                        if "Plan Sales Init. Inv." <> 0 then
                                            Error(FixValueMustNotBeZeroErr);
                                    Berechne_VK_int(PlanView_RT);
                                end;
                            DepMatrix_GT.Margin::"Cost Value":       //### EK berechnen
                                begin
                                    if ("Plan Sales Init. Inv." <> 0) and
                                       (("Plan Calc. Init. Inv. %" + 100) <> 0) then
                                        //### BEDAV LINK 120326:
                                        //"Plan EK Anfangsbestand" := "Plan VK Anfangsbestand" / ("Plan Sp% Anfangsbestand" + 100) * 100
                                        BerechneEKausVKundSP("Plan Cost Init. Inv.", "Plan Sales Init. Inv.", "Plan Calc. Init. Inv. %")
                                    else
                                        if "Plan Cost Init. Inv." <> 0 then
                                            Error(FixValueMustNotBeZeroErr);
                                    Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                                end;
                        end;
                    end;


                2560:  //### Plan Endbestand-Spanne
                    case DepMatrix_GT.Margin of
                        DepMatrix_GT.Margin::"Sales Value":      //### VK berechnen
                            begin
                                if "Plan Cost Closing Inv." <> 0 then begin
                                    EB_old_L := "Plan Sales Closing Inv.";
                                    //### BEDAV LINK 120326:
                                    //EB_new := ("Plan Sp% Endbestand" + 100) * "Plan EK Endbestand" / 100;
                                    BerechneVKausEKundSP(EB_new_L, "Plan Cost Closing Inv.", "Plan Calc. Closing Inv. %");

                                    "Plan Sales Am. Purchase" := "Plan Sales Am. Purchase" - EB_old_L + EB_new_L;
                                end else
                                    if "Plan Sales Closing Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr);
                                Berechne_VK_int(PlanView_RT);
                            end;

                        DepMatrix_GT.Margin::"Cost Value":       //### EK berechnen
                            begin
                                if ("Plan Sales Closing Inv." <> 0) and
                                    (("Plan Calc. Closing Inv. %" + 100) <> 0) then begin
                                    EB_old_L := "Plan Cost Closing Inv.";
                                    //### BEDAV LINK 120326:
                                    //EB_new := "Plan VK Endbestand" / ("Plan Sp% Endbestand" + 100) * 100;
                                    BerechneEKausVKundSP(EB_new_L, "Plan Sales Closing Inv.", "Plan Calc. Closing Inv. %");

                                    "Plan Cost Am. Purchase" := "Plan Cost Am. Purchase" - EB_old_L + EB_new_L;
                                end else
                                    if "Plan Cost Closing Inv." <> 0 then
                                        Error(FixValueMustNotBeZeroErr);

                                Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                            end;
                    end;

                // 4070:  //### Vorgabe Spanne
                //     begin
                //     end;

                11111111, 22222222:         //### Berechne Alles  (für Bestandsaktualisierung)
                    begin
                        BerechneVK(PlanView_RT, false, FieldNo_P);  //### 070918
                        BerechneEK(PlanView_RT, false);
                        BerechneMengen(PlanView_RT, false);
                        BerechneSpannen(PlanView_RT);
                        BerechnePreise(PlanView_RT);

                        PlanSpannegeplUmsatz(PlanView_RT);   //### "Plan Sp% Umsatz mit PÄ"
                        BerechneSonstigePreise(PlanView_RT);    // Preise: VK mit PÄ VK/EK Endbestand
                                                                //BerechneLUG(PlanView_RT);
                        exit;
                    end;

                33333333: //### Berechne VJ Alles
                    begin
                        VJBerechneAlles(PlanView_RT);
                        exit;
                    end;

            end;  // case

            BerechneVK(PlanView_RT, true, FieldNo_P);     //### 070918
            BerechneEK(PlanView_RT, true);
            BerechneMengen(PlanView_RT, true);

            //### 070731
            //### wenn ohne Bestände gerechnet wird, dann eventuelle Bestände auf Limit rechnen:
            if PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand then begin
                "Plan Sales Am. Purchase" -= "Plan Sales Closing Inv.";
                "Plan Cost Am. Purchase" -= "Plan Cost Closing Inv.";
                "Plan Qty. Purchase" -= "Plan Qty. Closing Inv.";
                "Plan Sales Closing Inv." := 0;
                "Plan Cost Closing Inv." := 0;
                "Plan Qty. Closing Inv." := 0;
                "Plan Sales Inv. Change" := 0;
                "Plan Cost Inv. Change" := 0;
                "Plan Qty. Inv. Change" := 0;
                "Plan Sales Avg. Inv." := 0;
                "Plan Cost Avg. Inv." := 0;
                "Plan Qty. Avg. Inv." := 0;
            end;

            BerechneSpannen(PlanView_RT);

            //### - bei automatischem Rechnen (Top-Down) muß das automatische Aufschlagen negativer
            //###   Endbestände auf das Limit unterbunden werden (wegen inkonsistenter Zahlen auf
            //###   unteren Ebenen
            //### - Fkt. max. 1 mal aufrufen wegen evtl. Endlosschleife)
            if (FieldNo_P < 10000) and (FieldNo_P = CurrFieldNo_P) and
               PlanDoc_GT."Correct Inventory" then     // (08.06.07)
                SetzeEndbeständeNull(PlanView_RT, PlanView_xRec_VP);

        end;

        PlanSpannegeplUmsatz(PlanView_RT);   //### "Plan Sp% Umsatz mit PÄ"
        BerechneSonstigePreise(PlanView_RT);    // Preise: VK mit PÄ VK/EK Endbestand
    end;

    [Scope('OnPrem')]
    procedure StartCalculationControlDoc(var PlanView_RT: Record "Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "Planning View")
    begin
        //### separate Berechnung für Kontrollbeleg (Stand 26.06.09: nur EK-Werte)

        with PlanView_RT do begin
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
                           (Date <> 0D) and
                           (not "First Month") then
                            Error('Anfangsbestand darf hier nicht eingegeben werden');
                        Berechne_EK_int(PlanView_RT, PlanView_xRec_VP);
                    end;

                //### Plan Endbestand EK:
                2231:
                    begin
                        "Plan Cost Am. Purchase" := "Plan Cost Closing Inv." - "Plan Cost Init. Inv." + "Plan Cost of Sales";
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


            "Plan Cost Closing Inv." := "Plan Cost Init. Inv." - "Plan Cost of Sales" + "Plan Cost Am. Purchase";

            //"Free Purchase Limit" := "Plan Cost Am. Purchase" - "Purch. Order Outst. Amt. Net.";    //### BEDAV ASH 141112: deaktiviert

            //### - bei automatischem Rechnen (Top-Down) muß das automatische Aufschlagen negativer
            //###   Endbestände auf das Limit unterbunden werden (wegen inkonsistenter Zahlen auf
            //###   unteren Ebenen
            //### - Fkt. max. 1 mal aufrufen wegen evtl. Endlosschleife)
            if (FieldNo_P < 10000) and (FieldNo_P = CurrFieldNo_P) and
               PlanDoc_GT."Correct Inventory" then     // (08.06.07)
                SetzeEndbeständeNull(PlanView_RT, PlanView_xRec_VP);

        end;
    end;

    [Scope('OnPrem')]
    procedure BerechneVK(var PlanView_RT: Record "Planning View"; CalcClosingInv_P: Boolean; FieldNo_P: Integer)
    begin
        with PlanView_RT do begin
            PlanKorrekturVK(PlanView_RT);        //### Korrektur %

            "Plan Sales Inv. Change" := "Plan Sales Am. Purchase" - "Plan Sales Amount" - "Plan Sales Discount" - "Plan Gross Sales Pr. Reduction";

            if CalcClosingInv_P then
                "Plan Sales Closing Inv." := "Plan Sales Init. Inv." + "Plan Sales Inv. Change";

            "Plan Sales Avg. Inv." := ("Plan Sales Init. Inv." + "Plan Sales Closing Inv.") / 2;   // 12.06.07

            //### wenn ohne Bestände gerechnet wird, dann müssen errechnete Bestände aufs Limit gerechnet werden:
            if PlanDoc_GT."Correct Inventory" and
               (PlanDoc_GT."Fixed Value" = PlanDoc_GT."Fixed Value"::Bestand) and
               (FieldNo_P < 100000) then begin     //### 070918
                "Plan Sales Am. Purchase" := "Plan Sales Am. Purchase" - "Plan Sales Closing Inv.";
                "Plan Sales Inv. Change" := 0;
                "Plan Sales Closing Inv." := 0;
                "Plan Sales Avg. Inv." := 0;
            end;

            "Plan Sal. Am. incl. Discount" := "Plan Sales Amount" + "Plan Sales Discount";
            if Round("Plan Sal. Am. incl. Discount", 0.01) <> 0 then
                "Plan Sales Discount %" := "Plan Sales Discount" * 100 / "Plan Sal. Am. incl. Discount"
            else
                "Plan Sales Discount %" := 0;
            PlanSpanneEndbestand(PlanView_RT);

            if Round("Plan Sales Amount", 0.01) <> 0 then
                "Plan Gross Sales Pr. Red. %" := "Plan Gross Sales Pr. Reduction" * 100 / "Plan Sales Amount"
            else
                "Plan Gross Sales Pr. Red. %" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure BerechneEK(var PlanView_RT: Record "Planning View"; CalcClosingInv_P: Boolean)
    begin
        with PlanView_RT do begin
            "Plan Cost Inv. Change" := "Plan Cost Am. Purchase" - "Plan Cost of Sales";

            if CalcClosingInv_P then
                "Plan Cost Closing Inv." := "Plan Cost Init. Inv." + "Plan Cost Inv. Change";

            "Plan Cost Avg. Inv." := ("Plan Cost Init. Inv." + "Plan Cost Closing Inv.") / 2;    // 12.06.07

            PlanSpanneEndbestand(PlanView_RT);
        end;
    end;

    [Scope('OnPrem')]
    procedure BerechneMengen(var PlanView_RT: Record "Planning View"; CalcClosingInv_P: Boolean)
    begin
        with PlanView_RT do begin
            "Plan Qty. Inv. Change" := "Plan Qty. Purchase" - "Plan Qty. Sale";

            if CalcClosingInv_P then
                "Plan Qty. Closing Inv." := "Plan Qty. Init. Inv." + "Plan Qty. Inv. Change";

            "Plan Qty. Avg. Inv." := ("Plan Qty. Init. Inv." + "Plan Qty. Closing Inv.") / 2;    // 12.06.07

            if Round("Plan Qty. Sale", 1) <> 0 then
                "Plan Qty. Closing Inv. %" := "Plan Qty. Closing Inv." / "Plan Qty. Sale" * 100
            else
                "Plan Qty. Closing Inv. %" := 0;
            PlanKorrekturMenge(PlanView_RT);
        end;
    end;

    [Scope('OnPrem')]
    procedure BerechneSpannen(var PlanView_RT: Record "Planning View")
    begin
        //PlanSpannegeplUmsatz(PlanView_RT);   //### "Plan Sp% Umsatz mit PÄ"
        PlanSpanneerzUmsatz(PlanView_RT);    //### "Plan Sp% Umsatz"
        PlanSpanneBestand(PlanView_RT);      //### Plan Sp% (Anfangsbestand, Endbestand)
        PlanSpanneLimit(PlanView_RT);
        PlanSpanneEndbestand(PlanView_RT);
    end;

    [Scope('OnPrem')]
    procedure BerechnePreise(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do begin
            //### VK-Preise berechnen
            if Round("Plan Qty. Sale", 1) <> 0 then begin
                "Plan S.Price Sales" := "Plan Sales Amount" / "Plan Qty. Sale";
                "Plan S.Price incl. Discount" := "Plan Sal. Am. incl. Discount" / "Plan Qty. Sale";
            end
            else begin
                if Round("Plan S.Price Sales", 0.01) = 0 then
                    "Plan S.Price Sales" := 0;
                if Round("Plan S.Price incl. Discount", 0.01) = 0 then
                    "Plan S.Price incl. Discount" := 0;
            end;

            if Round("Plan Qty. Init. Inv.", 1) <> 0 then
                "Plan S.Price Init. Inv." := "Plan Sales Init. Inv." / "Plan Qty. Init. Inv."
            else
                if Round("Plan S.Price Init. Inv.", 0.01) = 0 then
                    "Plan S.Price Init. Inv." := 0;

            if Round("Plan Qty. Purchase", 1) <> 0 then
                "Plan S.Price Purchase" := "Plan Sales Am. Purchase" / "Plan Qty. Purchase"
            else
                if Round("Plan S.Price Purchase", 0.01) = 0 then
                    "Plan S.Price Purchase" := 0;

            if Round("Plan Qty. Closing Inv.", 1) <> 0 then
                "Plan S.Price Closing Inv." := "Plan Sales Closing Inv." / "Plan Qty. Closing Inv."
            else
                if Round("Plan S.Price Closing Inv.", 0.01) = 0 then
                    "Plan S.Price Closing Inv." := 0;


            //### EK-Preise berechnen
            if Round("Plan Qty. Sale", 1) <> 0 then
                "Plan P.Price Sales" := "Plan Cost of Sales" / "Plan Qty. Sale"
            else
                if Round("Plan P.Price Sales", 0.01) = 0 then
                    "Plan P.Price Sales" := 0;

            if Round("Plan Qty. Init. Inv.", 1) <> 0 then
                "Plan P.Price Init. Inv." := "Plan Cost Init. Inv." / "Plan Qty. Init. Inv."
            else
                if Round("Plan P.Price Init. Inv.", 0.01) = 0 then
                    "Plan P.Price Init. Inv." := 0;

            if Round("Plan Qty. Purchase", 1) <> 0 then
                "Plan P.Price Purchase" := "Plan Cost Am. Purchase" / "Plan Qty. Purchase"
            else
                if Round("Plan P.Price Purchase", 0.01) = 0 then
                    "Plan P.Price Purchase" := 0;


            if Round("Plan Qty. Closing Inv.", 1) <> 0 then
                "Plan P.Price Closing Inv." := "Plan Cost Closing Inv." / "Plan Qty. Closing Inv."
            else
                if Round("Plan P.Price Closing Inv.", 0.01) = 0 then
                    "Plan P.Price Closing Inv." := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure "Berechne_PÄ_int"(var PlanView_RT: Record "Planning View"; FieldNo_P: Integer)
    begin
        //### 3er Block PÄ...
        with PlanView_RT do
            case FieldNo_P of
                2010:  //--- Umsatz
                    case DepMatrix_GT."CiP Sales Value" of
                        DepMatrix_GT."CiP Sales Value"::"Sales Value incl. CiP":
                            "Plan Sal. Am. incl. Discount" := "Plan Sales Amount" + "Plan Sales Discount";
                        DepMatrix_GT."CiP Sales Value"::"Change in Prices":
                            begin
                                if "Plan Sal. Am. incl. Discount" = 0 then
                                    "Plan Sal. Am. incl. Discount" := "Plan Sales Amount";
                                PlanPÄVKausWert(PlanView_RT);
                                "PlanPÄ%"(PlanView_RT);
                            end;
                    end;
                2012:  //--- Umsatz incl. PÄ
                    case DepMatrix_GT."CiP Sales Value incl. CiP" of
                        DepMatrix_GT."CiP Sales Value incl. CiP"::"Change in Prices":    // Preisänderung
                            begin
                                "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
                                "PlanPÄ%"(PlanView_RT);
                            end;
                        DepMatrix_GT."CiP Sales Value incl. CiP"::"Sales Value":     // "Plan VK Umsatz"
                            "Plan Sales Amount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Discount";
                    end;
                2020:  //--- PÄ
                    case DepMatrix_GT."CiP Change in Prices" of
                        DepMatrix_GT."CiP Change in Prices"::"Sales Value":
                            "Plan Sales Amount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Discount";
                        DepMatrix_GT."CiP Change in Prices"::"Sales Value incl. CiP":
                            "Plan Sal. Am. incl. Discount" := "Plan Sales Amount" + "Plan Sales Discount";
                    end;
                2021:  //--- PÄ %
                    case DepMatrix_GT."CiP Change in Prices" of
                        DepMatrix_GT."CiP Change in Prices"::"Sales Value":
                            "Plan Sales Amount" := "Plan Sal. Am. incl. Discount" - ("Plan Sales Discount %" * "Plan Sal. Am. incl. Discount" / 100);
                        DepMatrix_GT."CiP Change in Prices"::"Sales Value incl. CiP":
                            "Plan Sal. Am. incl. Discount" := (100 * "Plan Sales Amount") / (100 - "Plan Sales Discount %");
                    end;
            end; // case
    end;

    [Scope('OnPrem')]
    procedure Berechne_VK_int(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do begin
            //### VK-Umsatz => EK vs. Spanne, Menge vs. Preis (bei Preis od. Spanne ändert sich nichts)
            //### jetzt je nach Abhängigkeit den EK-Block oder die Spannen berechnen
            case DepMatrix_GT."Sales Value (Margin)" of
                DepMatrix_GT."Sales Value (Margin)"::"Cost Value":
                    begin        //### EK berechnen

                        if ("Plan Calc. Sales %" + 100) <> 0 then
                            //### BEDAV LINK 120326:
                            //"Plan EK Umsatz" := 100 * "Plan VK Umsatz" / ("Plan Sp% Umsatz" + 100)
                            BerechneEKausVKundSP("Plan Cost of Sales", "Plan Sales Amount", "Plan Calc. Sales %")
                        else
                            "Plan Cost of Sales" := 0;
                        if ("Plan Calc. Init. Inv. %" + 100) <> 0 then
                            //### BEDAV LINK 120326:
                            //"Plan EK Anfangsbestand" := 100 * "Plan VK Anfangsbestand" / ("Plan Sp% Anfangsbestand" + 100)
                            BerechneEKausVKundSP("Plan Cost Init. Inv.", "Plan Sales Init. Inv.", "Plan Calc. Init. Inv. %")
                        else
                            "Plan Cost Init. Inv." := 0;
                        if ("Plan Calc. Purchase %" + 100) <> 0 then
                            //### BEDAV LINK 120326:
                            //"Plan EK WE (Limit)" := 100 * "Plan VK WE (Limit)" / ("Plan Sp% WE (Limit)" + 100)
                            BerechneEKausVKundSP("Plan Cost Am. Purchase", "Plan Sales Am. Purchase", "Plan Calc. Purchase %")
                        else
                            "Plan Cost Am. Purchase" := 0;
                    end;
                DepMatrix_GT."Sales Value (Margin)"::Margin:
                    BerechneSpannen(PlanView_RT);              //### Spannen berechnen
            end;
            //### jetzt je nach Abhängigkeit Preise oder Mengen berechnen
            case DepMatrix_GT."Sales Value" of
                DepMatrix_GT."Sales Value"::Quantity:
                    begin

                        if "Plan S.Price Sales" <> 0 then
                            "Plan Qty. Sale" := "Plan Sales Amount" / "Plan S.Price Sales"
                        else
                            "Plan Qty. Sale" := 0;
                        if "Plan S.Price Init. Inv." <> 0 then
                            "Plan Qty. Init. Inv." := "Plan Sales Init. Inv." / "Plan S.Price Init. Inv."
                        else
                            "Plan Qty. Init. Inv." := 0;
                        if "Plan S.Price Purchase" <> 0 then
                            "Plan Qty. Purchase" := "Plan Sales Am. Purchase" / "Plan S.Price Purchase"
                        else
                            "Plan Qty. Purchase" := 0;
                    end;

                DepMatrix_GT."Sales Value"::"Sales Price":
                    BerechnePreise(PlanView_RT);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure Berechne_EK_int(var PlanView_RT: Record "Planning View"; PlanView_xRec_VP: Record "Planning View")
    begin
        with PlanView_RT do begin
            case DepMatrix_GT."Cost Value (Margin)" of
                DepMatrix_GT."Cost Value (Margin)"::"Sales Value":
                    begin    //### VK berechnen

                        //### BEDAV LINK 120326...
                        //"Plan VK Umsatz" := ("Plan Sp% Umsatz" + 100) * "Plan EK Umsatz" / 100;
                        BerechneVKausEKundSP("Plan Sales Amount", "Plan Cost of Sales", "Plan Calc. Sales %");

                        //"Plan VK Anfangsbestand" := ("Plan Sp% Anfangsbestand" + 100) * "Plan EK Anfangsbestand" / 100;
                        BerechneVKausEKundSP("Plan Sales Init. Inv.", "Plan Cost Init. Inv.", "Plan Calc. Init. Inv. %");

                        //"Plan VK WE (Limit)" := ("Plan Sp% WE (Limit)" + 100) * "Plan EK WE (Limit)" / 100;
                        BerechneVKausEKundSP("Plan Sales Am. Purchase", "Plan Cost Am. Purchase", "Plan Calc. Purchase %");
                        //### ...BEDAV LINK 120326
                    end;
                DepMatrix_GT."Cost Value (Margin)"::Margin:
                    BerechneSpannen(PlanView_RT);           //### Spannen berechnen
            end;

            case DepMatrix_GT."Cost Value" of
                DepMatrix_GT."Cost Value"::Quantity:
                    begin                  //### Mengen

                        if "Plan P.Price Sales" <> 0 then
                            "Plan Qty. Sale" := "Plan Cost of Sales" / "Plan P.Price Sales"
                        else
                            "Plan Qty. Sale" := 0;
                        if "Plan P.Price Init. Inv." <> 0 then
                            "Plan Qty. Init. Inv." := "Plan Cost Init. Inv." / "Plan P.Price Init. Inv."
                        else
                            "Plan Qty. Init. Inv." := 0;
                        if "Plan P.Price Purchase" <> 0 then
                            "Plan Qty. Purchase" := "Plan Cost Am. Purchase" / "Plan P.Price Purchase"
                        else
                            "Plan Qty. Purchase" := 0;
                    end;

                DepMatrix_GT."Cost Value"::"Unit Price":
                    BerechnePreise(PlanView_RT);          //### Preise berechnen
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure Berechne_Mengen_int(var PlanView_RT: Record "Planning View"; PlanView_xRec_VP: Record "Planning View"; FieldNo_P: Integer)
    begin
        with PlanView_RT do
            case DepMatrix_GT.Quantity of
                DepMatrix_GT.Quantity::Values:
                    begin      //### EK/VK berechnen

                        //### Prüfung: wenn Preise fix und 0, dann darf EK/VK nicht überschrieben werden!
                        //### EK:
                        if ("Plan P.Price Sales" = 0) and ("Plan Cost of Sales" <> 0) then begin
                            Message(FixPriceMustNotBeZeroErr, '(EK-Umsatz)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan P.Price Init. Inv." = 0) and ("Plan Cost Init. Inv." <> 0) then begin
                            Message(FixPriceMustNotBeZeroErr, '(EK-Anfangsbestand)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan P.Price Purchase" = 0) and ("Plan Cost Am. Purchase" <> 0) then begin
                            Message(FixPriceMustNotBeZeroErr, '(EK-Limit)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        //### VK:
                        if ("Plan S.Price Sales" = 0) and ("Plan Sales Amount" <> 0) then begin
                            Message(FixPriceMustNotBeZeroErr, '(VK-Umsatz)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan S.Price Init. Inv." = 0) and ("Plan Sales Init. Inv." <> 0) then begin
                            Message(FixPriceMustNotBeZeroErr, '(VK-Anfangsbestand)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan S.Price Purchase" = 0) and ("Plan Sales Am. Purchase" <> 0) then begin
                            Message(FixPriceMustNotBeZeroErr, '(VK-Limit)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;

                        "Plan Cost of Sales" := "Plan Qty. Sale" * "Plan P.Price Sales";
                        "Plan Cost Init. Inv." := "Plan Qty. Init. Inv." * "Plan P.Price Init. Inv.";
                        "Plan Cost Am. Purchase" := "Plan Qty. Purchase" * "Plan P.Price Purchase";
                        "Plan Sales Amount" := "Plan Qty. Sale" * "Plan S.Price Sales";
                        "Plan Sales Init. Inv." := "Plan Qty. Init. Inv." * "Plan S.Price Init. Inv.";
                        "Plan Sales Am. Purchase" := "Plan Qty. Purchase" * "Plan S.Price Purchase";
                    end;

                DepMatrix_GT.Quantity::Prices:
                    begin
                        //### Prüfung: wenn Werte fix und 0, dann dürfen Preise (EK/VK) nicht überschrieben werden!
                        //### VK:
                        if ("Plan Sales Amount" = 0) and ("Plan S.Price Sales" <> 0) and (FieldNo_P = 2110) then begin
                            Message(FixValueMustNotBeZeroErr, '(VK-Umsatz)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan Sales Init. Inv." = 0) and ("Plan S.Price Init. Inv." <> 0) and (FieldNo_P = 2130) then begin
                            Message(FixValueMustNotBeZeroErr, '(VK-Anfangsbestand)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan Sales Am. Purchase" = 0) and ("Plan S.Price Purchase" <> 0) and (FieldNo_P = 2150) then begin
                            Message(FixValueMustNotBeZeroErr, '(VK-Limit)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;

                        //### EK:
                        if ("Plan Cost of Sales" = 0) and ("Plan P.Price Sales" <> 0) and (FieldNo_P = 2110) then begin
                            Message(FixValueMustNotBeZeroErr, '(EK-Umsatz)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan Cost Init. Inv." = 0) and ("Plan P.Price Init. Inv." <> 0) and (FieldNo_P = 2130) then begin
                            Message(FixValueMustNotBeZeroErr, '(EK-Anfangsbestand)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;
                        if ("Plan Cost Am. Purchase" = 0) and ("Plan P.Price Purchase" <> 0) and (FieldNo_P = 2150) then begin
                            Message(FixValueMustNotBeZeroErr, '(EK-Limit)');
                            RecReset(PlanView_RT, PlanView_xRec_VP);
                            exit;
                        end;

                        BerechnePreise(PlanView_RT);         //### Preise berechnen
                    end;
            end;
    end;

    [Scope('OnPrem')]
    procedure "SetzeEndbeständeNull"(var PlanView_RT: Record "Planning View"; PlanView_xRec_VP: Record "Planning View")
    begin
        with PlanView_RT do begin
            if "Plan Qty. Closing Inv." < 0 then begin         //### Menge
                "Plan Qty. Purchase" := "Plan Qty. Purchase" - "Plan Qty. Closing Inv.";
                StartCalculation(PlanView_RT, 2150, 0, PlanView_xRec_VP);      // sim. Eingabe von Menge Limit
            end;
            if "Plan Cost Closing Inv." < 0 then begin           //### EK
                "Plan Cost Am. Purchase" := "Plan Cost Am. Purchase" - "Plan Cost Closing Inv.";
                StartCalculation(PlanView_RT, 2250, 0, PlanView_xRec_VP);      // sim. Eingabe von EK Limit
            end;
            if "Plan Sales Closing Inv." < 0 then begin
                "Plan Sales Am. Purchase" := "Plan Sales Am. Purchase" - "Plan Sales Closing Inv.";
                StartCalculation(PlanView_RT, 2050, 0, PlanView_xRec_VP);      // sim. Eingabe von VK Limit
            end;

            //### nochmal Preise berechnen:
            BerechnePreise(PlanView_RT);
        end;
    end;

    [Scope('OnPrem')]
    procedure VKBerechneAusUmsatz(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            //### Limit nur rechnen, wenn Option 'Korrigiere Bestände' aktiv ist:
            if PlanDoc_GT."Correct Inventory" then

                //###  WE oder Bestand neu berechnen?
                case PlanDoc_GT."Fixed Value" of
                    PlanDoc_GT."Fixed Value"::WE:
                        ;              // WE fest, AB berechnen (-> EB berechnen)
                                       // ... Standard
                    PlanDoc_GT."Fixed Value"::Bestand:          // Bestand fest, WE berechnen
                        "Plan Sales Am. Purchase" := "Plan Sales Closing Inv." - "Plan Sales Init. Inv." + "Plan Sales Amount" +
                                                "Plan Gross Sales Pr. Reduction" + "Plan Sales Discount";

                    PlanDoc_GT."Fixed Value"::Umsatz:          // Umsatz fest, WE berechnen
                        "Plan Sales Am. Purchase" := "Plan Sales Closing Inv." - "Plan Sales Init. Inv." + "Plan Sales Amount" +
                                                "Plan Gross Sales Pr. Reduction" + "Plan Sales Discount";
                end;
    end;

    [Scope('OnPrem')]
    procedure VKBerechneAusWE(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            //### Bestand oder Umsatz neu berechnen:
            case PlanDoc_GT."Fixed Value" of
                PlanDoc_GT."Fixed Value"::Umsatz:
                    "Plan Sales Closing Inv." := "Plan Sales Init. Inv." - "Plan Sales Amount" + "Plan Sales Am. Purchase" -
                                            "Plan Sales Discount" - "Plan Gross Sales Pr. Reduction";
                PlanDoc_GT."Fixed Value"::Bestand:
                    "Plan Sales Amount" := "Plan Sales Am. Purchase" - "Plan Sales Closing Inv." + "Plan Sales Init. Inv." -
                                        "Plan Sales Discount" - "Plan Gross Sales Pr. Reduction";

                PlanDoc_GT."Fixed Value"::WE:          // WE fest, WE berechnen
                    "Plan Sales Amount" := "Plan Sales Am. Purchase" - "Plan Sales Closing Inv." + "Plan Sales Init. Inv." -
                                        "Plan Sales Discount" - "Plan Gross Sales Pr. Reduction";
            end;
    end;

    [Scope('OnPrem')]
    procedure EKBerechneAusWE(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            //### Bestand oder Umsatz neu berechnen:
            case PlanDoc_GT."Fixed Value" of
                PlanDoc_GT."Fixed Value"::Umsatz:
                    "Plan Cost Closing Inv." := "Plan Cost Init. Inv." - "Plan Cost of Sales" + "Plan Cost Am. Purchase";
                PlanDoc_GT."Fixed Value"::Bestand:
                    "Plan Cost of Sales" := "Plan Cost Am. Purchase" - "Plan Cost Closing Inv." + "Plan Cost Init. Inv.";

                PlanDoc_GT."Fixed Value"::WE:
                    "Plan Cost of Sales" := "Plan Cost Am. Purchase" - "Plan Cost Closing Inv." + "Plan Cost Init. Inv.";
            end;
    end;

    [Scope('OnPrem')]
    procedure MengeBerechneAusWE(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            //### Bestand oder Umsatz neu berechnen:
            case PlanDoc_GT."Fixed Value" of
                PlanDoc_GT."Fixed Value"::Umsatz:
                    "Plan Qty. Closing Inv." := "Plan Qty. Init. Inv." - "Plan Qty. Sale" + "Plan Qty. Purchase";
                PlanDoc_GT."Fixed Value"::Bestand:
                    "Plan Qty. Sale" := "Plan Qty. Purchase" - "Plan Qty. Closing Inv." + "Plan Qty. Init. Inv.";

                PlanDoc_GT."Fixed Value"::WE:
                    "Plan Qty. Sale" := "Plan Qty. Purchase" - "Plan Qty. Closing Inv." + "Plan Qty. Init. Inv.";
            end;
    end;

    [Scope('OnPrem')]
    procedure PlanKorrekturVK(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            //IF Belegart = Belegart::Planung THEN BEGIN
            if Round("Ref. Sales Amount", 0.01) <> 0 then
                "Plan Sal. Am. Difference %" := ("Plan Sales Amount" - "Ref. Sales Amount") / "Ref. Sales Amount" * 100
            else
                "Plan Sal. Am. Difference %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanKorrekturMenge(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if PlanDoc_GT."Document Type" = PlanDoc_GT."Document Type"::"Planning Document" then
                if Round("Ref. Qty. Sale", 0.01) <> 0 then
                    "Plan Qty. Sale Diff. %" := ("Plan Qty. Sale" - "Ref. Qty. Sale") / "Ref. Qty. Sale" * 100
                else
                    "Plan Qty. Sale Diff. %" := 0
            else
                if Round("Plan Qty. Sale", 0.01) <> 0 then
                    "Plan Qty. Sale Diff. %" := ("Ref. Qty. Sale" - "Plan Qty. Sale") / "Plan Qty. Sale" * 100
                else
                    "Plan Qty. Sale Diff. %" := 0;
    end;

    [Scope('OnPrem')]
    procedure "PlanPÄVKausWert"(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            "Plan Sales Discount" := "Plan Sal. Am. incl. Discount" - "Plan Sales Amount";
    end;

    [Scope('OnPrem')]
    procedure "PlanPÄ%"(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if Round("Plan Sal. Am. incl. Discount", 0.01) <> 0 then
                "Plan Sales Discount %" := "Plan Sales Discount" / "Plan Sal. Am. incl. Discount" * 100
            else
                "Plan Sales Discount %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneerzUmsatz(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if Round("Plan Cost of Sales", 0.01) <> 0 then
                //### BEDAV LINK 120326:
                //"Plan Sp% Umsatz" := ("Plan VK Umsatz" - "Plan EK Umsatz") / "Plan EK Umsatz" * 100
                BerechneSPausVKundEK("Plan Calc. Sales %", "Plan Sales Amount", "Plan Cost of Sales")
            else
                if Round("Plan Sales Amount", 0.01) <> 0 then
                    "Plan Calc. Sales %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpannegeplUmsatz(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if Round("Plan Cost of Sales", 0.01) <> 0 then
                //### BEDAV LINK 120326:
                //"Plan Sp% Umsatz mit PÄ" := ("Plan VK Umsatz mit PÄ" - "Plan EK Umsatz") / "Plan EK Umsatz" * 100
                BerechneSPausVKundEK("Plan Calc. Sales incl. Disc. %", "Plan Sal. Am. incl. Discount", "Plan Cost of Sales")
            else
                if Round("Plan Sal. Am. incl. Discount", 0.01) <> 0 then
                    "Plan Calc. Sales incl. Disc. %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneLimit(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if Round("Plan Cost Am. Purchase", 0.01) <> 0 then
                //### BEDAV LINK 120326:
                //"Plan Sp% WE (Limit)" := ("Plan VK WE (Limit)" - "Plan EK WE (Limit)") / "Plan EK WE (Limit)" * 100
                BerechneSPausVKundEK("Plan Calc. Purchase %", "Plan Sales Am. Purchase", "Plan Cost Am. Purchase")
            else
                if Round("Plan Sales Am. Purchase", 0.01) <> 0 then
                    "Plan Calc. Purchase %" := 0;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneBestand(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do begin
            if Round("Plan Cost Closing Inv.", 0.01) <> 0 then
                //### BEDAV LINK 120326:
                //"Plan Sp% Endbestand" := ("Plan VK Endbestand" - "Plan EK Endbestand") / "Plan EK Endbestand" * 100
                BerechneSPausVKundEK("Plan Calc. Closing Inv. %", "Plan Sales Closing Inv.", "Plan Cost Closing Inv.")
            else
                if Round("Plan Sales Closing Inv.", 0.01) <> 0 then
                    "Plan Calc. Closing Inv. %" := 0;

            if Round("Plan Cost Init. Inv.", 0.01) <> 0 then
                //### BEDAV LINK 120326:
                //"Plan Sp% Anfangsbestand" := ("Plan VK Anfangsbestand" - "Plan EK Anfangsbestand") / "Plan EK Anfangsbestand" * 100
                BerechneSPausVKundEK("Plan Calc. Init. Inv. %", "Plan Sales Init. Inv.", "Plan Cost Init. Inv.")
            else
                if Round("Plan Sales Init. Inv.", 0.01) <> 0 then
                    "Plan Calc. Init. Inv. %" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure PlanSpanneEndbestand(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if Round("Plan Cost Closing Inv.", 0.01) <> 0 then
                //### BEDAV LINK 120326:
                //"Plan Sp% Endbestand" := ("Plan VK Endbestand" - "Plan EK Endbestand") / "Plan EK Endbestand" * 100
                BerechneSPausVKundEK("Plan Calc. Closing Inv. %", "Plan Sales Closing Inv.", "Plan Cost Closing Inv.")
            else
                //IF ROUND("Plan VK Endbestand", 0.01) <> 0 THEN
                "Plan Calc. Closing Inv. %" := 0;
    end;

    [Scope('OnPrem')]
    procedure BerechneLUG(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do begin
            //### LUG nur nach EK
            if Round("Plan Cost Avg. Inv.", 0.01) <> 0 then
                "Plan Inv. Turnover" := "Plan Cost of Sales" / "Plan Cost Avg. Inv."
            else
                "Plan Inv. Turnover" := 0;

            if "Plan Inv. Turnover" < 0 then
                "Plan Inv. Turnover" := 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure VJBerechneAlles(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do begin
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
            "Ref. Cost Inv. Change" := "Ref. Cost Closing Inv." - "Ref. Cost Init. Inv.";
            "Ref. Sales Inv. Change" := "Ref. Sales Closing Inv." - "Ref. Sales Init. Inv.";
            "Ref. Qty. Inv. Change" := "Ref. Qty. Closing Inv." - "Ref. Qty. Init. Inv.";

            if "Ref. Qty. Sale" <> 0 then
                "Ref. Qty. Closing Inv. %" := "Ref. Qty. Closing Inv." / "Ref. Qty. Sale" * 100
            else
                "Ref. Qty. Closing Inv. %" := 0;


            //#### ALT ####
            "Ref. Cost Avg. Inv." := ("Ref. Cost Init. Inv." + "Ref. Cost Closing Inv.") / 2;
            "Ref. Sales Avg. Inv." := ("Ref. Sales Init. Inv." + "Ref. Sales Closing Inv.") / 2;
            "Ref. Qty. Avg. Inv." := ("Ref. Qty. Init. Inv." + "Ref. Qty. Closing Inv.") / 2;

            if "Ref. Qty. Sale" <> 0 then
                "Ref. S.Price Sales" := "Ref. Sales Amount" / "Ref. Qty. Sale"
            else
                "Ref. S.Price Sales" := 0;

            if "Ref. Qty. Sale" <> 0 then
                "Ref. S.Price incl. Discount" := ("Ref. Sales Amount" + "Ref. Sales Discount") / "Ref. Qty. Sale"
            else
                "Ref. S.Price incl. Discount" := 0;

            if "Ref. Qty. Sale" <> 0 then
                "Ref. P.Price Sales" := "Ref. Cost of Sales" / "Ref. Qty. Sale"
            else
                "Ref. P.Price Sales" := 0;

            if "Ref. Qty. Purchase" <> 0 then
                "Ref. P.Price Purchase" := "Ref. Cost Am. Purchase" / "Ref. Qty. Purchase"
            else
                "Ref. P.Price Purchase" := 0;

            if "Ref. Qty. Purchase" <> 0 then
                "Ref. S.Price Purchase" := "Ref. Sales Am. Purchase" / "Ref. Qty. Purchase"
            else
                "Ref. S.Price Purchase" := 0;

            if "Ref. Qty. Closing Inv." <> 0 then
                "Ref. P.Price Closing Inv." := "Ref. Cost Closing Inv." / "Ref. Qty. Closing Inv."
            else
                "Ref. P.Price Closing Inv." := 0;

            if "Ref. Qty. Closing Inv." <> 0 then
                "Ref. S.Price Closing Inv." := "Ref. Sales Closing Inv." / "Ref. Qty. Closing Inv."
            else
                "Ref. S.Price Closing Inv." := 0;

            if "Ref. Qty. Init. Inv." <> 0 then
                "Ref. P.Price Init. Inv." := "Ref. Cost Init. Inv." / "Ref. Qty. Init. Inv."
            else
                "Ref. P.Price Init. Inv." := 0;

            if "Ref. Qty. Init. Inv." <> 0 then
                "Ref. S.Price Init. Inv." := "Ref. Sales Init. Inv." / "Ref. Qty. Init. Inv."
            else
                "Ref. S.Price Init. Inv." := 0;

            if "Ref. Sales Amount" <> 0 then
                "Ref. Sales Discount %" := "Ref. Sales Discount" / "Ref. Sales Amount" * 100
            else
                "Ref. Sales Discount %" := 0;

            if "Ref. Cost of Sales" <> 0 then
                //### BEDAV LINK 120326:
                //"Vgl. Sp% Umsatz" := ("Vgl. VK Umsatz" - "Vgl. EK Umsatz") / "Vgl. EK Umsatz" * 100
                BerechneSPausVKundEK("Ref. Calc. Sales %", "Ref. Sales Amount", "Ref. Cost of Sales")
            else
                "Ref. Calc. Sales %" := 0;

            if "Ref. Cost of Sales" <> 0 then
                //### BEDAV LINK 120326:
                //"Vgl. Sp% Umsatz mit PÄ" := ("Vgl. VK Umsatz" + "Vgl. VK Umsatz PÄ" - "Vgl. EK Umsatz") / "Vgl. EK Umsatz" * 100
                BerechneSPausVKundEK("Ref. Calc. Sales incl. Disc. %", "Ref. Sales Amount" + "Ref. Sales Discount", "Ref. Cost of Sales")
            else
                "Ref. Calc. Sales incl. Disc. %" := 0;

            if "Ref. Cost Am. Purchase" <> 0 then
                //### BEDAV LINK 120326:
                //"Vgl. Sp% WE (Limit)" := ("Vgl. VK WE (Limit)" - "Vgl. EK WE (Limit)") / "Vgl. EK WE (Limit)" * 100
                BerechneSPausVKundEK("Ref. Calc. Purchase %", "Ref. Sales Am. Purchase", "Ref. Cost Am. Purchase")
            else
                "Ref. Calc. Purchase %" := 0;

            if "Ref. Cost Closing Inv." <> 0 then
                //### BEDAV LINK 120326:
                //"Vgl. Sp% Endbestand" := ("Vgl. VK Endbestand" - "Vgl. EK Endbestand") / "Vgl. EK Endbestand" * 100
                BerechneSPausVKundEK("Ref. Calc. Closing Inv. %", "Ref. Sales Closing Inv.", "Ref. Cost Closing Inv.")
            else
                "Ref. Calc. Closing Inv. %" := 0;

            if "Ref. Cost Init. Inv." <> 0 then
                //### BEDAV LINK 120326:
                //"Vgl. Sp% Anfangsbestand" := ("Vgl. VK Anfangsbestand" - "Vgl. EK Anfangsbestand") / "Vgl. EK Anfangsbestand" * 100
                BerechneSPausVKundEK("Ref. Calc. Init. Inv. %", "Ref. Sales Init. Inv.", "Ref. Cost Init. Inv.")
            else
                "Ref. Calc. Init. Inv. %" := 0;

            //### NEU (26.01.07)
            if "Ref. Sales Amount" <> 0 then
                "Ref. Gross Sales Pr. Red. %" := "Ref. Gross Sales Pr. Reduction" * 100 / "Ref. Sales Amount"
            else
                "Ref. Gross Sales Pr. Red. %" := 0;

            //### LUG nur nach EK
            if Round("Ref. Cost Avg. Inv.", 0.01) <> 0 then
                "Ref. Inv. Turnover" := "Ref. Cost of Sales" / "Ref. Cost Avg. Inv."
            else
                "Ref. Inv. Turnover" := 0;
            if "Ref. Inv. Turnover" < 0 then
                "Ref. Inv. Turnover" := 0;
        end;

    end;

    [Scope('OnPrem')]
    procedure BerechneSonstigePreise(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do begin
            if Round("Plan Qty. Sale", 1) <> 0 then
                "Plan S.Price incl. Discount" := "Plan Sal. Am. incl. Discount" / "Plan Qty. Sale"
            else
                "Plan S.Price incl. Discount" := 0;
            if Round("Plan Qty. Closing Inv.", 1) <> 0 then begin
                "Plan S.Price Closing Inv." := "Plan Sales Closing Inv." / "Plan Qty. Closing Inv.";
                "Plan P.Price Closing Inv." := "Plan Cost Closing Inv." / "Plan Qty. Closing Inv.";
            end else begin
                "Plan S.Price Closing Inv." := 0;
                "Plan P.Price Closing Inv." := 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure RecReset(var RecView_RT: Record "Planning View"; xRecView_PT: Record "Planning View")
    begin
        RecView_RT := xRecView_PT;
        RecView_RT.Modify();
        exit;
    end;

    [Scope('OnPrem')]
    procedure Berechne_WE_Kalk(var PlanView_RT: Record "Planning View")
    begin
        with PlanView_RT do
            if (Round("Plan Cost Am. Purchase", 0.01) <> 0) and
               (Round("Plan Sales Am. Purchase", 0.01) <> 0) then
                //### BEDAV LINK 120326:
                //"Plan Sp% WE (Limit)" := ("Plan VK WE (Limit)" - "Plan EK WE (Limit)") / "Plan EK WE (Limit)" * 100;
                BerechneSPausVKundEK("Plan Calc. Purchase %", "Plan Sales Am. Purchase", "Plan Cost Am. Purchase");
    end;

    [Scope('OnPrem')]
    procedure CheckValidityEK(var PlanView_PT: Record "Planning View"; PlanView_xRec_PT: Record "Planning View")
    begin
        with PlanView_PT do
            if DepMatrix_GT."Cost Value (Margin)" = DepMatrix_GT."Cost Value (Margin)"::Margin then
                //### wenn VK-Umsatz=0 und Kalk.>0 dann Fehlermeldung:
                if ("Plan Sales Amount" = 0) and ("Plan Calc. Sales %" > 0) then begin
                    //error(Text008);
                    Message(FixValueMustNotBeZeroErr);
                    RecReset(PlanView_PT, PlanView_xRec_PT);
                end;

            //...

    end;

    [Scope('OnPrem')]
    procedure BerechneEKausVKundSP(var EK_R: Decimal; VK_P: Decimal; SP_P: Decimal)
    begin
        //### BEDAV LINK 120326...
        if PlanDoc_GT."Calculation Type" = PlanDoc_GT."Calculation Type"::Calculation then
            if (SP_P + 100) <> 0 then
                EK_R := 100 * VK_P / (SP_P + 100)   //### Aufschlag
            else
                EK_R := 0
        else
            EK_R := VK_P * (100 - SP_P) / 100;  //### Abschlag/Spanne
        //### ...BEDAV LINK 120326
    end;

    [Scope('OnPrem')]
    procedure BerechneVKausEKundSP(var VK_R: Decimal; EK_P: Decimal; SP_P: Decimal)
    begin
        //### BEDAV LINK 120326...
        if PlanDoc_GT."Calculation Type" = PlanDoc_GT."Calculation Type"::Calculation then
            VK_R := (SP_P + 100) * EK_P / 100
        else
            if (100 - SP_P) <> 0 then
                VK_R := EK_P / (100 - SP_P) * 100
            else
                VK_R := 0;
        //### ...BEDAV LINK 120326
    end;

    [Scope('OnPrem')]
    procedure BerechneSPausVKundEK(var SP_R: Decimal; VK_P: Decimal; EK_P: Decimal)
    begin
        //### BEDAV LINK 120326...
        if PlanDoc_GT."Calculation Type" = PlanDoc_GT."Calculation Type"::Calculation then
            if EK_P <> 0 then
                SP_R := (VK_P - EK_P) / EK_P * 100
            else
                SP_R := 0
        else
            if VK_P <> 0 then
                SP_R := (VK_P - EK_P) / VK_P * 100
            else
                SP_R := 0;
        //### ...BEDAV LINK 120326
    end;

    [Scope('OnPrem')]
    procedure SetPlanDoc(PlanDoc_PT: Record "Planning Document")
    begin
        //### BEDAV LINK 120326 : für separaten Aufruf der Kalkulationsberechnungen aus Masken:
        PlanDoc_GT := PlanDoc_PT;
    end;

    [Scope('OnPrem')]
    procedure CalcTotalPlanSalesAmount(var PlanView_RT: Record "Planning View"; UpdatePercentage_P: Boolean): Decimal
    var
        PlanCube_LT: Record "Planning Value Cube";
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
        if UpdatePercentage_P then
            if PlanCube_LT."Plan Sales Amount" <> 0 then
                PlanView_RT."Plan Sales Percentage" := PlanView_RT."Plan Sales Amount" / PlanCube_LT."Plan Sales Amount" * 100
            else
                PlanView_RT."Plan Sales Percentage" := 0;

        exit(PlanCube_LT."Plan Sales Amount");
        //### ...BEDAV ASH 160107
    end;

    [Scope('OnPrem')]
    procedure CalcClosingInventory(var PlanView_RT: Record "Planning View")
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

