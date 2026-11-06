namespace BeTerna.Fashion.Demo.Planning;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Foundation.NoSeries;

codeunit 5399189 "Create NOS Planning Setup"
{
    Access = Internal;
    Permissions = tabledata "BET FN Planning Setup" = rim;

    trigger OnRun()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NoSeries: Record "No. Series";
        CreateCoreNoSeries: Codeunit "Create Core No Series";
        CreateOrderType: Codeunit "Create Order Type";
        CreateSeason: Codeunit "Create Season";
        NOSDocumentsLbl: Label 'NOS planning documents';
        NOSSizeKeysLbl: Label 'NOS size keys';
    begin
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'NOSKOPF', NOSDocumentsLbl, true, false, 'NOSK0001', 'NOSK9999');
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'NOSSIZE', NOSSizeKeysLbl, true, false, 'NOSS0001', 'NOSS9999');

        if not PlanningSetup.Get(0) then begin
            PlanningSetup.Init();
            PlanningSetup.Insert(true);
        end;

        PlanningSetup.Validate("No. Series Dispo NOS", 'NOSKOPF');
        PlanningSetup.Validate("NOS Size Key Nos.", 'NOSSIZE');
        PlanningSetup.Validate("NOS Planning Type", PlanningSetup."NOS Planning Type"::ItemVariant);
        PlanningSetup.Validate("NOS Period Type", PlanningSetup."NOS Period Type"::Week);
        PlanningSetup.Validate("Dispo NOS Default Factor", 1);
        PlanningSetup.Validate("Dispo NOS Default Order Type", CreateOrderType.CreatePreOrder());
        PlanningSetup.Validate("Order Season NOS", CreateSeason.CreateSeasonAutumnWinterInYear2026());
        PlanningSetup.Validate("Dispo NOS Hist. Val. Edit", false);
        PlanningSetup.Validate("NOS Hist. Purch. Qty. Basis", PlanningSetup."NOS Hist. Purch. Qty. Basis"::Outstanding);
        PlanningSetup.Validate("NOS Include Overdue Purch.", false);
        PlanningSetup.Validate("NOS Plan Def Periods Before", 6);
        PlanningSetup.Validate("NOS Plan Def Periods After", 6);
        PlanningSetup.Modify(true);
    end;
}