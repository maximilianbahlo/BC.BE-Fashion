namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Inventory;

codeunit 5399158 "Create Pick Prop Batch Setup"
{
    Access = Internal;
    Permissions = tabledata "BET FN Picking Prpsl Bat Setup" = rimd;

    var
        LocationModule: Codeunit "Create Fashion Location";
        CustomerLabels: Codeunit "Customer Labels";
        PickingProposalLabels: Codeunit "Picking Proposal Labels";

    trigger OnRun()
    begin
        CreateBatchSetupDaily();
        CreateBatchSetupWeekly();
        CreateBatchSetupPrio();
    end;

    local procedure CreateBatchSetupDaily()
    var
        BatSetup: Record "BET FN Picking Prpsl Bat Setup";
        ShipmentDateFormula: DateFormula;
    begin
        if BatSetup.Get(PickingProposalLabels.GetBatchDailyTok()) then
            exit;

        Evaluate(ShipmentDateFormula, PickingProposalLabels.GetSevenDaysFormulaTok());

        BatSetup.Init();
        BatSetup.Code := PickingProposalLabels.GetBatchDailyTok();
        BatSetup.Description := PickingProposalLabels.GetDailyWholesaleAllocationLbl();
        BatSetup."Location Filter" := LocationModule.CreateLocationCentralWarehouseWholesale();
        BatSetup."Shipment Date Formula" := ShipmentDateFormula;
        BatSetup.Interval := BatSetup.Interval::Daily;
        BatSetup.Active := true;
        BatSetup.Type := BatSetup.Type::Template;
        BatSetup."Processing Type" := BatSetup."Processing Type"::"Alloc. Prop. and Create Whse. Shipments";
        BatSetup.Sequence := 10;
#pragma warning disable AL0432
        BatSetup."Create Whse.Ship for till %" := 100;
#pragma warning restore AL0432
        BatSetup.Insert(true);
    end;

    local procedure CreateBatchSetupWeekly()
    var
        BatSetup: Record "BET FN Picking Prpsl Bat Setup";
        ShipmentDateFormula: DateFormula;
    begin
        if BatSetup.Get(PickingProposalLabels.GetBatchWeeklyTok()) then
            exit;

        Evaluate(ShipmentDateFormula, PickingProposalLabels.GetFourteenDaysFormulaTok());

        BatSetup.Init();
        BatSetup.Code := PickingProposalLabels.GetBatchWeeklyTok();
        BatSetup.Description := PickingProposalLabels.GetWeeklySportsCustomersLbl();
        BatSetup."Location Filter" := LocationModule.CreateLocationCentralWarehouseWholesale();
        BatSetup."Customer Group Filter" := CustomerLabels.GetCustomerGroup01Tok();
        BatSetup."Shipment Date Formula" := ShipmentDateFormula;
        BatSetup.Interval := BatSetup.Interval::Weekly;
        BatSetup.Monday := true;
        BatSetup.Thursday := true;
        BatSetup.Active := true;
        BatSetup.Type := BatSetup.Type::Template;
        BatSetup."Processing Type" := BatSetup."Processing Type"::"Allocation Proposal";
        BatSetup.Sequence := 20;
        BatSetup.Insert(true);
    end;

    local procedure CreateBatchSetupPrio()
    var
        BatSetup: Record "BET FN Picking Prpsl Bat Setup";
        ShipmentDateFormula: DateFormula;
    begin
        if BatSetup.Get(PickingProposalLabels.GetBatchPrioTok()) then
            exit;

        Evaluate(ShipmentDateFormula, PickingProposalLabels.GetSevenDaysFormulaTok());

        BatSetup.Init();
        BatSetup.Code := PickingProposalLabels.GetBatchPrioTok();
        BatSetup.Description := PickingProposalLabels.GetPriorityBasedAllocationLbl();
        BatSetup."Location Filter" := LocationModule.CreateLocationCentralWarehouseWholesale();
        BatSetup."Order Priority Filter" := PickingProposalLabels.GetPriorityFilter1to3Tok();
        BatSetup."Shipment Date Formula" := ShipmentDateFormula;
        BatSetup.Interval := BatSetup.Interval::Daily;
        BatSetup.Active := true;
        BatSetup.Type := BatSetup.Type::Template;
        BatSetup."Processing Type" := BatSetup."Processing Type"::"Alloc. Prop. and Create and Release Whse. Shipments";
        BatSetup.Sequence := 5;
#pragma warning disable AL0432
        BatSetup."Create Whse.Ship for till %" := 80;
#pragma warning restore AL0432
        BatSetup.Insert(true);
    end;
}
