namespace BeTerna.Fashion.Demo.Planning;

using Microsoft.Inventory.Ledger;

codeunit 5399192 "Create NOS Planning History"
{
    Access = Internal;

    trigger OnRun()
    var
        Scenario: Codeunit "NOS Planning Scenario";
        ArticleIndex: Integer;
    begin
        for ArticleIndex := 1 to Scenario.GetArticleCount() do begin
            Scenario.InitializeArticleScenario(ArticleIndex);
            CreateHistoricalSales(Scenario);
        end;
    end;

    procedure CreateHistoricalSales(Scenario: Codeunit "NOS Planning Scenario")
    var
        NOSPlanningMovement: Codeunit "NOS Planning Movement";
        CustomerNo: Code[20];
        ReferenceDate: Date;
        ReferenceDates: List of [Date];
        PeriodIndex: Integer;
        LocationIndex: Integer;
    begin
        Scenario.CheckConfiguration();
        CustomerNo := NOSPlanningMovement.GetCustomerNo();
        for PeriodIndex := 1 to 13 do begin
            ReferenceDate := GetReferenceDate(Scenario.GetPeriodDate(PeriodIndex));
            if not ReferenceDates.Contains(ReferenceDate) then begin
                ReferenceDates.Add(ReferenceDate);
                for LocationIndex := 1 to Scenario.GetLocationCount() do
                    CreateHistoricalLocationSales(Scenario, CustomerNo, ReferenceDate, PeriodIndex, LocationIndex);
            end;
        end;
    end;

    local procedure CreateHistoricalLocationSales(Scenario: Codeunit "NOS Planning Scenario"; CustomerNo: Code[20]; ReferenceDate: Date; PeriodIndex: Integer; LocationIndex: Integer)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        NOSPlanningMovement: Codeunit "NOS Planning Movement";
        LocationCode: Code[10];
        DocumentNo: Code[20];
        VariantIndex: Integer;
        Quantity: Decimal;
        DocumentNoTok: Label '%1-HIST-%2-%3', Locked = true;
    begin
        LocationCode := Scenario.GetLocationCode(LocationIndex);
        DocumentNo := CopyStr(StrSubstNo(DocumentNoTok, Scenario.GetReferenceCode(), PeriodIndex, LocationCode), 1, MaxStrLen(DocumentNo));
        for VariantIndex := 1 to Scenario.GetVariantCount() do begin
            Quantity := Scenario.GetLocationQuantity(VariantIndex, LocationIndex, PeriodIndex, 80);
            if Quantity > 0 then begin
                NOSPlanningMovement.PostItemMovement(Scenario.GetItemNo(), Scenario.GetVariantColour(VariantIndex), ItemLedgerEntry."Entry Type"::Purchase, Scenario.GetVendorNo(), Scenario.GetVariantCode(VariantIndex), LocationCode, ReferenceDate, DocumentNo, Quantity);
                NOSPlanningMovement.PostItemMovement(Scenario.GetItemNo(), Scenario.GetVariantColour(VariantIndex), ItemLedgerEntry."Entry Type"::Sale, CustomerNo, Scenario.GetVariantCode(VariantIndex), LocationCode, ReferenceDate, DocumentNo, Quantity);
            end;
        end;
    end;

    local procedure GetReferenceDate(PeriodDate: Date): Date
    var
        ReferenceWeek: Integer;
        ReferenceYear: Integer;
    begin
        ReferenceWeek := PeriodDate.WeekNo();
        ReferenceYear := Date2DWY(PeriodDate, 3) - 1;
        if (ReferenceWeek = 53) and (DMY2Date(28, 12, ReferenceYear).WeekNo() <> 53) then
            ReferenceWeek := 52;
        exit(DWY2Date(3, ReferenceWeek, ReferenceYear));
    end;
}