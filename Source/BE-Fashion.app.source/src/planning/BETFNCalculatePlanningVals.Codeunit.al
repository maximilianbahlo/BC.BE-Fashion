/// <summary>
/// [planning]
/// Modules: 
/// </summary>
codeunit 5138636 "BET FN Calculate Planning Vals"
{


    var

    /// <summary>
    /// EnterFromViewTable.
    /// </summary>
    /// <param name="BETFNPlanningView">VAR Record "BET FN Planning View".</param>
    /// <param name="FieldNo_P">Integer.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    /// <param name="xBETFNPlanningView">Record "BET FN Planning View".</param>
    procedure EnterFromViewTable(var BETFNPlanningView: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo: Integer; xBETFNPlanningView: Record "BET FN Planning View")
    var
        BETFNPlanningDocument: Record "BET FN Planning Document";
        IsHandled: Boolean;
    begin
        OnBeforeStartCalculation(BETFNPlanningView, xBETFNPlanningView, CurrFieldNo, IsHandled);
        if IsHandled then
            exit;

        BETFNPlanningDocument.Get(BETFNPlanningView."Planning Document No.");

        if CurrFieldNo in [BETFNPlanningView.FieldNo("Plan Limit 1 %"), BETFNPlanningView.FieldNo("Plan Limit 2 %"),
                            BETFNPlanningView.FieldNo("Plan Limit 3 %"), BETFNPlanningView.FieldNo("Plan Limit 4 %")] then
            CheckTotalLimitPercentage(BETFNPlanningView);

        ProcessCalculation(BETFNPlanningDocument, BETFNPlanningView, xBETFNPlanningView, CurrFieldNo);


    end;

    local procedure ProcessCalculation(BETFNPlanningDocument: Record "BET FN Planning Document"; var BETFNPlanningView: Record "BET FN Planning View"; xBETFNPlanningView: Record "BET FN Planning View"; CurrFieldNo: Integer)
    var
        BETFNPlanningType: Record "BET FN Planning Type";
    begin
        BETFNPlanningType.Get(BETFNPlanningDocument."Planning Type");

        case BETFNPlanningType."Type of Calculation" of
            // kundenspezifische Berechnungen:
            BETFNPlanningType."Type of Calculation"::" ":
                ;

            // Umsatzplanung (Umsatz (VJ, Plan, Ist)):
            BETFNPlanningType."Type of Calculation"::SalesPlan:
                StartCalculationSalesPlan(BETFNPlanningDocument, BETFNPlanningView, xBETFNPlanningView, CurrFieldNo);

            // Limitplanung (Umsatz, Abschriften, Kalkulation, Bestände, WE, etc.)
            BETFNPlanningType."Type of Calculation"::PurchasePlan:
                StartCalculationPurchasePlan(BETFNPlanningDocument, BETFNPlanningView, xBETFNPlanningView, CurrFieldNo);

            // Auftragseingänge (Menge + VK-Wert, Plan/VJ/Ist):
            BETFNPlanningType."Type of Calculation"::SalesOrderPlan:
                ;

            // reine Mengenplanung (AB, Absatz, Einkauf, EB, über DS-Preise die entsprechenden Werte in EK/VK ermitteln):
            BETFNPlanningType."Type of Calculation"::Quantity:
                ;

        end;
    end;

    /// <summary>
    /// StartCalculationPurchasePlan.
    /// </summary>
    /// <param name="BETFNPlanningDocument">Record "BET FN Planning Document".</param>
    /// <param name="BETFNPlanningView">VAR Record "BET FN Planning View".</param>
    /// <param name="xBETFNPlanningView">Record "BET FN Planning View".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure StartCalculationPurchasePlan(BETFNPlanningDocument: Record "BET FN Planning Document"; var BETFNPlanningView: Record "BET FN Planning View"; xBETFNPlanningView: Record "BET FN Planning View"; CurrFieldNo: Integer)
    var
        BETFNPlanningViewTotal: Record "BET FN Planning View";
    begin
        // Berechnungen für Limitplanung (Umsatz, Abschriften, WE, Spannen, EK-Limit)
        case CurrFieldNo of
            // Eingabe VK-Umsatz: %-Anteil und Abschriftenbetrag aktualisieren
            BETFNPlanningView.FieldNo("Plan Sales Amount"):
                begin
                    // Umsatzanteil:
                    CalcTotalAmounts(BETFNPlanningView, BETFNPlanningViewTotal, BETFNPlanningView.FieldNo("Plan Sales Amount"));

                    // Abschrift anpassen:
                    if ((100 - BETFNPlanningView."Plan Gross Sales Pr. Red. %") / 100) <> 0 then
                        BETFNPlanningView."Plan Gross Sales Pr. Reduction" := (BETFNPlanningView."Plan Sales Amount" / ((100 - BETFNPlanningView."Plan Gross Sales Pr. Red. %") / 100)) - BETFNPlanningView."Plan Sales Amount"
                    else
                        BETFNPlanningView."Plan Gross Sales Pr. Reduction" := 0;
                end;

            // Eingabe Umsatzanteil: Umsatz neu berechnen und Umsatzeingabe simulieren
            BETFNPlanningView.FieldNo("Plan Sales Percentage"):
                begin
                    CalcTotalAmounts(BETFNPlanningView, BETFNPlanningViewTotal, BETFNPlanningView.FieldNo("Plan Sales Amount"));
                    BETFNPlanningView."Plan Sales Amount" := BETFNPlanningViewTotal."Plan Sales Amount" * BETFNPlanningView."Plan Sales Percentage" / 100;
                    StartCalculationPurchasePlan(BETFNPlanningDocument, BETFNPlanningView, xBETFNPlanningView, BETFNPlanningView.FieldNo("Plan Sales Amount"));
                    exit;
                end;

            // Eingabe Plan Abschrift %: Abschriftswert neu berechnen
            BETFNPlanningView.FieldNo("Plan Gross Sales Pr. Red. %"):
                if ((100 - BETFNPlanningView."Plan Gross Sales Pr. Red. %") / 100) <> 0 then
                    BETFNPlanningView."Plan Gross Sales Pr. Reduction" := (BETFNPlanningView."Plan Sales Amount" / ((100 - BETFNPlanningView."Plan Gross Sales Pr. Red. %") / 100)) - BETFNPlanningView."Plan Sales Amount"
                else
                    BETFNPlanningView."Plan Gross Sales Pr. Reduction" := 0;

            // Eingabe VK-Limit (Wareneingang): VK-Endbestand neu berechnen
            BETFNPlanningView.FieldNo("Plan Sales Am. Purchase"):
                CalculateClosingInventory(BETFNPlanningView);

            // Eingabe Plan EK-Limit: VK-Limit und VK-Endbestand neu berechnen 
            BETFNPlanningView.FieldNo("Plan Cost Am. Purchase"):
                begin
                    if (100 - BETFNPlanningView."Plan Calc. Purchase %") <> 0 then
                        BETFNPlanningView."Plan Sales Am. Purchase" := 100 / (100 - BETFNPlanningView."Plan Calc. Purchase %") * BETFNPlanningView."Plan Cost Am. Purchase"
                    else
                        BETFNPlanningView."Plan Sales Am. Purchase" := 0;

                    CalculateClosingInventory(BETFNPlanningView);
                end;

            // Eingabe WE-Spanne: EK-Limit neu berechnen
            BETFNPlanningView.FieldNo("Plan Calc. Purchase %"):
                BETFNPlanningView."Plan Cost Am. Purchase" := BETFNPlanningView."Plan Sales Am. Purchase" * ((100 - BETFNPlanningView."Plan Calc. Purchase %") / 100);
        end;

        // Abweichung VJ/Plan in %:
        if Round(BETFNPlanningView."Ref. Sales Amount", 0.01) <> 0 then
            BETFNPlanningView."Plan Sal. Am. Difference %" := (BETFNPlanningView."Plan Sales Amount" - BETFNPlanningView."Ref. Sales Amount") / BETFNPlanningView."Ref. Sales Amount" * 100
        else
            BETFNPlanningView."Plan Sal. Am. Difference %" := 0;

        // Abschrift %:
        if Round((BETFNPlanningView."Plan Gross Sales Pr. Reduction" + BETFNPlanningView."Plan Sales Amount"), 1) <> 0 then
            BETFNPlanningView."Plan Gross Sales Pr. Red. %" := 100 - (BETFNPlanningView."Plan Sales Amount" / (BETFNPlanningView."Plan Gross Sales Pr. Reduction" + BETFNPlanningView."Plan Sales Amount") * 100)
        else
            BETFNPlanningView."Plan Gross Sales Pr. Red. %" := 0;

        // Limit VK := EB - AB + Umsatz + Abschrift
        BETFNPlanningView."Plan Sales Am. Purchase" := BETFNPlanningView."Plan Sales Closing Inv." - BETFNPlanningView."Plan Sales Init. Inv." + BETFNPlanningView."Plan Sales Discount" + BETFNPlanningView."Plan Sales Amount";

        //EK-Limit aus WE-Spanne:
        BETFNPlanningView."Plan Cost Am. Purchase" := (100 - BETFNPlanningView."Plan Calc. Purchase %") / 100 * BETFNPlanningView."Plan Sales Am. Purchase";

        // WE-Spanne:
        if Round(BETFNPlanningView."Plan Sales Am. Purchase", 1) <> 0 then
            BETFNPlanningView."Plan Calc. Purchase %" := 100 - (BETFNPlanningView."Plan Cost Am. Purchase" / BETFNPlanningView."Plan Sales Am. Purchase" * 100)
        else
            BETFNPlanningView."Plan Calc. Purchase %" := 0;

        // erz. Spanne:
        if Round(BETFNPlanningView."Plan Sales Amount", 1) <> 0 then
            BETFNPlanningView."Plan Calc. Sales %" := 100 - (BETFNPlanningView."Plan Cost Am. Purchase" / BETFNPlanningView."Plan Sales Amount" * 100)
        else
            BETFNPlanningView."Plan Calc. Sales %" := 0;

        // Teil-Limite (NOS/Reserve/etc.) :
        CalcSingleLimitValues(BETFNPlanningView);

    end;

    /// <summary>
    /// CalculateClosingInventory.
    /// </summary>
    /// <param name="BETFNPlanningView">VAR Record "BET FN Planning View".</param>
    procedure CalculateClosingInventory(var BETFNPlanningView: Record "BET FN Planning View")
    begin
        // VK:
        BETFNPlanningView."Plan Sales Closing Inv." := BETFNPlanningView."Plan Sales Am. Purchase"
                                                        + BETFNPlanningView."Plan Sales Init. Inv."
                                                        - BETFNPlanningView."Plan Sales Discount"
                                                        - BETFNPlanningView."Plan Sales Amount";
        // EK:
        BETFNPlanningView."Plan Cost Closing Inv." := BETFNPlanningView."Plan Cost Am. Purchase"
                                                        + BETFNPlanningView."Plan Cost Init. Inv."
                                                        - BETFNPlanningView."Plan Cost of Sales";
    end;

    /// <summary>
    /// CalcSingleLimitValues.
    /// </summary>
    /// <param name="BETFNPlanningView">VAR Record "BET FN Planning View".</param>
    procedure CalcSingleLimitValues(var BETFNPlanningView: Record "BET FN Planning View")
    begin
        // Rest ausrechnen (entspr. Spalten 'Nettolimit...'):
        BETFNPlanningView."Plan Limit 5 %" := 100 - BETFNPlanningView."Plan Limit 1 %" - BETFNPlanningView."Plan Limit 2 %" -
                                              BETFNPlanningView."Plan Limit 3 %" - BETFNPlanningView."Plan Limit 4 %";

        BETFNPlanningView."Plan Sales Am. Purch. 1" := BETFNPlanningView."Plan Sales Am. Purchase" * BETFNPlanningView."Plan Limit 1 %" / 100;
        BETFNPlanningView."Plan Sales Am. Purch. 2" := BETFNPlanningView."Plan Sales Am. Purchase" * BETFNPlanningView."Plan Limit 2 %" / 100;
        BETFNPlanningView."Plan Sales Am. Purch. 3" := BETFNPlanningView."Plan Sales Am. Purchase" * BETFNPlanningView."Plan Limit 3 %" / 100;
        BETFNPlanningView."Plan Sales Am. Purch. 4" := BETFNPlanningView."Plan Sales Am. Purchase" * BETFNPlanningView."Plan Limit 4 %" / 100;
        BETFNPlanningView."Plan Sales Am. Purch. 5" := BETFNPlanningView."Plan Sales Am. Purchase" * BETFNPlanningView."Plan Limit 5 %" / 100;

        BETFNPlanningView."Plan Purch. Limit 1" := BETFNPlanningView."Plan Cost Am. Purchase" * BETFNPlanningView."Plan Limit 1 %" / 100;
        BETFNPlanningView."Plan Purch. Limit 2" := BETFNPlanningView."Plan Cost Am. Purchase" * BETFNPlanningView."Plan Limit 2 %" / 100;
        BETFNPlanningView."Plan Purch. Limit 3" := BETFNPlanningView."Plan Cost Am. Purchase" * BETFNPlanningView."Plan Limit 3 %" / 100;
        BETFNPlanningView."Plan Purch. Limit 4" := BETFNPlanningView."Plan Cost Am. Purchase" * BETFNPlanningView."Plan Limit 4 %" / 100;
        BETFNPlanningView."Plan Purch. Limit 5" := BETFNPlanningView."Plan Cost Am. Purchase" * BETFNPlanningView."Plan Limit 5 %" / 100;
    end;

    /// <summary>
    /// StartCalculationSalesPlan.
    /// </summary>
    /// <param name="BETFNPlanningDocument">Record "BET FN Planning Document".</param>
    /// <param name="BETFNPlanningView">VAR Record "BET FN Planning View".</param>
    /// <param name="xBETFNPlanningView">Record "BET FN Planning View".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure StartCalculationSalesPlan(BETFNPlanningDocument: Record "BET FN Planning Document"; var BETFNPlanningView: Record "BET FN Planning View"; xBETFNPlanningView: Record "BET FN Planning View"; CurrFieldNo: Integer)
    var
        BETFNPlanningViewTotal: Record "BET FN Planning View";
    begin
        // Berechnungen für reine Umsatzplanung (Umsatz, %-Anteil)
        case CurrFieldNo of
            BETFNPlanningView.FieldNo("Plan Sales Percentage"):
                begin
                    CalcTotalAmounts(BETFNPlanningView, BETFNPlanningViewTotal, BETFNPlanningView.FieldNo("Plan Sales Amount"));
                    BETFNPlanningView."Plan Sales Amount" := BETFNPlanningViewTotal."Plan Sales Amount" * BETFNPlanningView."Plan Sales Percentage" / 100;
                end;
        end;
    end;

    /// <summary>
    /// CalcTotalAmounts.
    /// </summary>
    /// <param name="BETFNPlanningView">Record "BET FN Planning View".</param>
    /// <param name="BETFNPlanningViewTotal">VAR Record "BET FN Planning View".</param>
    /// <param name="FieldNo">Integer.</param>
    procedure CalcTotalAmounts(BETFNPlanningView: Record "BET FN Planning View"; var BETFNPlanningViewTotal: Record "BET FN Planning View"; FieldNo: Integer)
    var
        BETFNPlanningValueCube: Record "BET FN Planning Value Cube";
        Level: Integer;
    begin
        BETFNPlanningValueCube.Reset();
        BETFNPlanningValueCube.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        BETFNPlanningValueCube.SetRange("Planning Document No.", BETFNPlanningView."Planning Document No.");

        Level := 0;

        //### bei Datumsebene einen Ebenenindex zusätzlich filtern (Index der Viewzeile):
        if BETFNPlanningView.Date <> 0D then
            Level := 1;

        if BETFNPlanningView."Planning Document Level" > (1 - Level) then
            BETFNPlanningValueCube.SetRange("Index 1", BETFNPlanningView."Index 1");
        if BETFNPlanningView."Planning Document Level" > (2 - Level) then
            BETFNPlanningValueCube.SetRange("Index 2", BETFNPlanningView."Index 2");
        if BETFNPlanningView."Planning Document Level" > (3 - Level) then
            BETFNPlanningValueCube.SetRange("Index 3", BETFNPlanningView."Index 3");
        if BETFNPlanningView."Planning Document Level" > (4 - Level) then
            BETFNPlanningValueCube.SetRange("Index 4", BETFNPlanningView."Index 4");
        if BETFNPlanningView."Planning Document Level" > (5 - Level) then
            BETFNPlanningValueCube.SetRange("Index 5", BETFNPlanningView."Index 5");

        if FieldNo = BETFNPlanningView.FieldNo("Plan Sales Amount") then begin
            BETFNPlanningValueCube.CalcSums("Plan Sales Amount");
            BETFNPlanningViewTotal."Plan Sales Amount" := BETFNPlanningValueCube."Plan Sales Amount";
        end;
    end;

    /// <summary>
    /// CheckTotalLimitPercentage.
    /// </summary>
    /// <param name="BETFNPlanningView">Record "BET FN Planning View".</param>
    procedure CheckTotalLimitPercentage(BETFNPlanningView: Record "BET FN Planning View")
    var
        ErrorLbl: Label 'Total percentage must be less or equal 100 percent';
    begin
        if (BETFNPlanningView."Plan Limit 1 %" + BETFNPlanningView."Plan Limit 2 %" + BETFNPlanningView."Plan Limit 3 %" + BETFNPlanningView."Plan Limit 4 %") > 100 then
            Error(ErrorLbl);
    end;

    /// <summary>
    /// CalcLinePercentage.
    /// </summary>
    /// <param name="BETFNPlanningView">VAR Record "BET FN Planning View".</param>
    /// <param name="BETFNPlanningDocument">Record "BET FN Planning Document".</param>
    /// <param name="UpdatePercentage_P">Boolean.</param>
    procedure CalcLinePercentage(var BETFNPlanningView: Record "BET FN Planning View"; BETFNPlanningDocument: Record "BET FN Planning Document"; UpdatePercentage_P: Boolean)
    var
        BETFNPlanningType: Record "BET FN Planning Type";
        BETFNPlanningValueCube: Record "BET FN Planning Value Cube";
        Level: Integer;
    begin
        BETFNPlanningValueCube.Reset();
        BETFNPlanningValueCube.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        BETFNPlanningValueCube.SetRange("Planning Document No.", BETFNPlanningView."Planning Document No.");

        Level := 0;

        //### bei Datumsebene einen Ebenenindex zusätzlich filtern (Index der Viewzeile):
        if BETFNPlanningView.Date <> 0D then
            Level := 1;

        if BETFNPlanningView."Planning Document Level" > (1 - Level) then
            BETFNPlanningValueCube.SetRange("Index 1", BETFNPlanningView."Index 1");
        if BETFNPlanningView."Planning Document Level" > (2 - Level) then
            BETFNPlanningValueCube.SetRange("Index 2", BETFNPlanningView."Index 2");
        if BETFNPlanningView."Planning Document Level" > (3 - Level) then
            BETFNPlanningValueCube.SetRange("Index 3", BETFNPlanningView."Index 3");
        if BETFNPlanningView."Planning Document Level" > (4 - Level) then
            BETFNPlanningValueCube.SetRange("Index 4", BETFNPlanningView."Index 4");
        if BETFNPlanningView."Planning Document Level" > (5 - Level) then
            BETFNPlanningValueCube.SetRange("Index 5", BETFNPlanningView."Index 5");


        if BETFNPlanningType.Get(BETFNPlanningDocument."Planning Type") and
            (BETFNPlanningType."Type of Calculation" = BETFNPlanningType."Type of Calculation"::SalesPlan) then begin
            BETFNPlanningValueCube.CalcSums("Plan Sales Amount");

            //### optional gleich ins Rec zurückschreiben:
            if UpdatePercentage_P then
                if Round(BETFNPlanningValueCube."Plan Sales Amount", 1) <> 0 then
                    BETFNPlanningView."Plan Sales Percentage" := BETFNPlanningView."Plan Sales Amount" / BETFNPlanningValueCube."Plan Sales Amount" * 100
                else
                    BETFNPlanningView."Plan Sales Percentage" := 0;
        end;

        // optional weitere Werte berechnen: 
        OnAfterCalcLinePercentage(BETFNPlanningView, BETFNPlanningValueCube, BETFNPlanningType);
    end;


    /// <summary>
    /// StartCalculation.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="FieldNo_P">Integer.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    /// <param name="PlanView_xRec_VP">Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure StartCalculation(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    var
    begin

    end;

    /// <summary>
    /// StartCalculationControlDoc.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="FieldNo_P">Integer.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    /// <param name="PlanView_xRec_VP">Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure StartCalculationControlDoc(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// BerechneVK.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="CalcClosingInv_P">Boolean.</param>
    /// <param name="FieldNo_P">Integer.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneVK(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean; FieldNo_P: Integer)
    begin

    end;

    /// <summary>
    /// BerechneEK.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="CalcClosingInv_P">Boolean.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneEK(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean)
    begin

    end;

    /// <summary>
    /// BerechneMengen.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="CalcClosingInv_P">Boolean.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneMengen(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean)
    begin

    end;

    /// <summary>
    /// BerechneSpannen.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneSpannen(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// BerechnePreise.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechnePreise(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// Berechne_PÄ_int.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="FieldNo_P">Integer.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure "Berechne_PÄ_int"(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer)
    begin

    end;

    /// <summary>
    /// Berechne_VK_int.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_VK_int(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// Berechne_EK_int.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="PlanView_xRec_VP">Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_EK_int(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// Berechne_Mengen_int.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="PlanView_xRec_VP">Record "BET FN Planning View".</param>
    /// <param name="FieldNo_P">Integer.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_Mengen_int(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View"; FieldNo_P: Integer)
    begin

    end;

    /// <summary>
    /// SetzeEndbeständeNull.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="PlanView_xRec_VP">Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure "SetzeEndbeständeNull"(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// VKBerechneAusUmsatz.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure VKBerechneAusUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;


    /// <summary>
    /// VKBerechneAusWE.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure VKBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;


    /// <summary>
    /// EKBerechneAusWE.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure EKBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// MengeBerechneAusWE.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure MengeBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanKorrekturVK.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure PlanKorrekturVK(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanKorrekturMenge.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure PlanKorrekturMenge(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanPÄVKausWert.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure "PlanPÄVKausWert"(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure "PlanPÄ%"(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]

    /// <summary>
    /// PlanSpanneerzUmsatz.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    procedure PlanSpanneerzUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanSpannegeplUmsatz.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpannegeplUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanSpanneLimit.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpanneLimit(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanSpanneBestand.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpanneBestand(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// PlanSpanneEndbestand.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpanneEndbestand(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// BerechneLUG.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneLUG(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// VJBerechneAlles.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure VJBerechneAlles(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// BerechneSonstigePreise.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneSonstigePreise(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// RecReset.
    /// </summary>
    /// <param name="RecView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="xRecView_PT">Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure RecReset(var RecView_RT: Record "BET FN Planning View"; xRecView_PT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// Berechne_WE_Kalk.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_WE_Kalk(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// CheckValidityEK.
    /// </summary>
    /// <param name="PlanView_PT">VAR Record "BET FN Planning View".</param>
    /// <param name="PlanView_xRec_PT">Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure CheckValidityEK(var PlanView_PT: Record "BET FN Planning View"; PlanView_xRec_PT: Record "BET FN Planning View")
    begin

    end;

    /// <summary>
    /// BerechneEKausVKundSP.
    /// </summary>
    /// <param name="EK_R">VAR Decimal.</param>
    /// <param name="VK_P">Decimal.</param>
    /// <param name="SP_P">Decimal.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneEKausVKundSP(var EK_R: Decimal; VK_P: Decimal; SP_P: Decimal)
    begin

    end;

    /// <summary>
    /// BerechneVKausEKundSP.
    /// </summary>
    /// <param name="VK_R">VAR Decimal.</param>
    /// <param name="EK_P">Decimal.</param>
    /// <param name="SP_P">Decimal.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneVKausEKundSP(var VK_R: Decimal; EK_P: Decimal; SP_P: Decimal)
    begin

    end;

    /// <summary>
    /// BerechneSPausVKundEK.
    /// </summary>
    /// <param name="SP_R">VAR Decimal.</param>
    /// <param name="VK_P">Decimal.</param>
    /// <param name="EK_P">Decimal.</param>
    [Obsolete('Pending removal', '22.4')]
    procedure BerechneSPausVKundEK(var SP_R: Decimal; VK_P: Decimal; EK_P: Decimal)
    begin

    end;

    /// <summary>
    /// SetPlanDoc.
    /// </summary>
    /// <param name="PlanDoc_PT">Record "BET FN Planning Document".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure SetPlanDoc(PlanDoc_PT: Record "BET FN Planning Document")
    begin

    end;

    /// <summary>
    /// CalcTotalPlanSalesAmount.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    /// <param name="UpdatePercentage_P">Boolean.</param>
    /// <returns>Return value of type Decimal.</returns>
    [Obsolete('Pending removal', '22.4')]
    procedure CalcTotalPlanSalesAmount(var PlanView_RT: Record "BET FN Planning View"; UpdatePercentage_P: Boolean): Decimal
    var
    begin

    end;

    /// <summary>
    /// CalcClosingInventory.
    /// </summary>
    /// <param name="PlanView_RT">VAR Record "BET FN Planning View".</param>
    [Obsolete('Pending removal', '22.4')]
    procedure CalcClosingInventory(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartCalculation(var BETFNPlanningView: Record "BET FN Planning View"; xBETFNPlanningView: Record "BET FN Planning View"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin

    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcLinePercentage(var BETFNPlanningView: Record "BET FN Planning View"; var BETFNPlanningValueCube: Record "BET FN Planning Value Cube"; BETFNPlanningType: Record "BET FN Planning Type")
    begin

    end;
}

