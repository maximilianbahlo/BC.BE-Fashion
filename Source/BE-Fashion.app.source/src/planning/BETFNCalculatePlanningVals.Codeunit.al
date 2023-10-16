/// <summary>
/// [planning]
/// Modules: 
/// </summary>
codeunit 5138636 "BET FN Calculate Planning Vals"
{
    trigger OnRun()
    begin
    end;

    var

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
                ;

            // Auftragseingänge (Menge + VK-Wert, Plan/VJ/Ist):
            BETFNPlanningType."Type of Calculation"::SalesOrderPlan:
                ;

            // reine Mengenplanung (AB, Absatz, Einkauf, EB, über DS-Preise die entsprechenden Werte in EK/VK ermitteln):
            BETFNPlanningType."Type of Calculation"::Quantity:
                ;

        end;
    end;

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

    procedure CheckTotalLimitPercentage(BETFNPlanningView: Record "BET FN Planning View")
    var
        ErrorLbl: Label 'Total percentage must be less or equal 100 percent';
    begin
        if (BETFNPlanningView."Plan Limit 1 %" + BETFNPlanningView."Plan Limit 2 %" + BETFNPlanningView."Plan Limit 3 %" + BETFNPlanningView."Plan Limit 4 %") > 100 then
            Error(ErrorLbl);
    end;

    procedure CalcLinePercentage(var BETFNPlanningView: Record "BET FN Planning View"; BETFNPlanningDocument: Record "BET FN Planning Document"; UpdatePercentage_P: Boolean)
    var
        BETFNPlanningValueCube: Record "BET FN Planning Value Cube";
        BETFNPlanningType: Record "BET FN Planning Type";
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
                ELSE
                    BETFNPlanningView."Plan Sales Percentage" := 0;
        end;

        // optional weitere Werte berechnen: 
        OnAfterCalcLinePercentage(BETFNPlanningView, BETFNPlanningValueCube, BETFNPlanningType);
    end;


    [Obsolete('Pending removal', '22.4')]
    procedure StartCalculation(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    var
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure StartCalculationControlDoc(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer; CurrFieldNo_P: Integer; PlanView_xRec_VP: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneVK(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean; FieldNo_P: Integer)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneEK(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneMengen(var PlanView_RT: Record "BET FN Planning View"; CalcClosingInv_P: Boolean)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneSpannen(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechnePreise(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure "Berechne_PÄ_int"(var PlanView_RT: Record "BET FN Planning View"; FieldNo_P: Integer)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_VK_int(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_EK_int(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_Mengen_int(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View"; FieldNo_P: Integer)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure "SetzeEndbeständeNull"(var PlanView_RT: Record "BET FN Planning View"; PlanView_xRec_VP: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure VKBerechneAusUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;


    [Obsolete('Pending removal', '22.4')]
    procedure VKBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;


    [Obsolete('Pending removal', '22.4')]
    procedure EKBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure MengeBerechneAusWE(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure PlanKorrekturVK(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure PlanKorrekturMenge(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure "PlanPÄVKausWert"(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure "PlanPÄ%"(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]

    procedure PlanSpanneerzUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpannegeplUmsatz(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpanneLimit(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpanneBestand(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure PlanSpanneEndbestand(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneLUG(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure VJBerechneAlles(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneSonstigePreise(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure RecReset(var RecView_RT: Record "BET FN Planning View"; xRecView_PT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure Berechne_WE_Kalk(var PlanView_RT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure CheckValidityEK(var PlanView_PT: Record "BET FN Planning View"; PlanView_xRec_PT: Record "BET FN Planning View")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneEKausVKundSP(var EK_R: Decimal; VK_P: Decimal; SP_P: Decimal)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneVKausEKundSP(var VK_R: Decimal; EK_P: Decimal; SP_P: Decimal)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure BerechneSPausVKundEK(var SP_R: Decimal; VK_P: Decimal; EK_P: Decimal)
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure SetPlanDoc(PlanDoc_PT: Record "BET FN Planning Document")
    begin

    end;

    [Obsolete('Pending removal', '22.4')]
    procedure CalcTotalPlanSalesAmount(var PlanView_RT: Record "BET FN Planning View"; UpdatePercentage_P: Boolean): Decimal
    var
    begin

    end;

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

