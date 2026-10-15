namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Setup;
using Microsoft.Projects.Resources.Setup;

codeunit 5241220 "Create Inventory No Series"
{
    Access = Internal;
    Permissions =
        tabledata "Inventory Setup" = rm,
        tabledata "Resources Setup" = rim,
        tabledata "VAT Business Posting Group" = ri,
        tabledata "VAT Posting Setup" = ri,
        tabledata "VAT Product Posting Group" = ri;

    var
        NoSeries: Record "No. Series";
        ResourcesSetup: Record "Resources Setup";
        CoreNo: Codeunit "Create Core No Series";
        NoSeriesLbl: Codeunit "Inventory No Series Labels";

    trigger OnRun()
    begin
        CreateFashionNoSeries();
        CreateFN_Article();
        CreateDefaultLotNoSeries();
        RessourcesSetup();
        CreateArticle1();
        InventorySetupNoSeries();
        CreateVATPostingGroupNoSeries();
    end;

    local procedure CreateFashionNoSeries()
    begin
        // [items]
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG101Tok(), NoSeriesLbl.GetSkirtsLbl(), true, true, 'WG101-99000', 'WG101-09999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG102Tok(), NoSeriesLbl.GetBlousesLbl(), true, true, 'WG102-0000', 'WG102-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG103Tok(), NoSeriesLbl.GetPantsLbl(), true, true, 'WG103-0000', 'WG103-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG104Tok(), NoSeriesLbl.GetJenasLbl(), true, true, 'WG104-0000', 'WG104-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG105Tok(), NoSeriesLbl.GetShortsBermudaCapriLbl(), true, true, 'WG105-0000', 'WG105-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG106Tok(), NoSeriesLbl.GetPulloverLbl(), true, true, 'WG106-0000', 'WG106-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG107Tok(), NoSeriesLbl.GetSweatshirtLbl(), true, true, 'WG107-0000', 'WG107-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG108Tok(), NoSeriesLbl.GetTShirtShirtLbl(), true, true, 'WG108-0000', 'WG108-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG109Tok(), NoSeriesLbl.GetTopLongtopLbl(), true, true, 'WG109-0000', 'WG109-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG110Tok(), NoSeriesLbl.GetVestLbl(), true, true, 'WG110-0000', 'WG110-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG111Tok(), NoSeriesLbl.GetBlazerLbl(), true, true, 'WG111-0000', 'WG111-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG112Tok(), NoSeriesLbl.GetDressLbl(), true, true, 'WG112-0000', 'WG112-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG113Tok(), NoSeriesLbl.GetCostumeLbl(), true, true, 'WG113-0000', 'WG113-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG114Tok(), NoSeriesLbl.GetCoatLbl(), true, true, 'WG114-0000', 'WG114-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG115Tok(), NoSeriesLbl.GetPantsuitLbl(), true, true, 'WG115-0000', 'WG115-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG116Tok(), NoSeriesLbl.GetJoggingSuitsLbl(), true, true, 'WG116-0000', 'WG116-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG118Tok(), NoSeriesLbl.GetSwimwearLbl(), true, true, 'WG118-0000', 'WG118-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG119Tok(), NoSeriesLbl.GetUnderwearShapewearLbl(), true, true, 'WG119-0000', 'WG119-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG120Tok(), NoSeriesLbl.GetBeltLbl(), true, true, 'WG120-0000', 'WG120-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG121Tok(), NoSeriesLbl.GetClothLbl(), true, true, 'WG121-0000', 'WG121-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG122Tok(), NoSeriesLbl.GetBagLbl(), true, true, 'WG122-0000', 'WG122-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG123Tok(), NoSeriesLbl.GetRingLbl(), true, true, 'WG123-0000', 'WG123-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG124Tok(), NoSeriesLbl.GetNecklaceLbl(), true, true, 'WG124-0000', 'WG124-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG125Tok(), NoSeriesLbl.GetWomensShoesLbl(), true, true, 'WG125-0000', 'WG125-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG126Tok(), NoSeriesLbl.GetStockingsSocksLbl(), true, true, 'WG126-0000', 'WG126-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG201Tok(), NoSeriesLbl.GetShoesLbl(), true, true, 'WG201-0000', 'WG201-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG202Tok(), NoSeriesLbl.GetShirtLbl(), true, true, 'WG202-0000', 'WG202-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG203Tok(), NoSeriesLbl.GetPantsMenLbl(), true, true, 'WG203-0000', 'WG203-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG204Tok(), NoSeriesLbl.GetJeansLbl(), true, true, 'WG204-0000', 'WG204-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG205Tok(), NoSeriesLbl.GetJacketLbl(), true, true, 'WG205-0000', 'WG205-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG206Tok(), NoSeriesLbl.GetPulloverMenLbl(), true, true, 'WG206-0000', 'WG206-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG207Tok(), NoSeriesLbl.GetSweatshirtMenLbl(), true, true, 'WG207-0000', 'WG207-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG208Tok(), NoSeriesLbl.GetTShirtShirtMenLbl(), true, true, 'WG208-0000', 'WG208-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG209Tok(), NoSeriesLbl.GetBlousonLbl(), true, true, 'WG209-0000', 'WG209-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG210Tok(), NoSeriesLbl.GetVestMenLbl(), true, true, 'WG210-0000', 'WG210-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG211Tok(), NoSeriesLbl.GetJacketBlazerLbl(), true, true, 'WG211-0000', 'WG211-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG212Tok(), NoSeriesLbl.GetSuitLbl(), true, true, 'WG212-0000', 'WG212-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG214Tok(), NoSeriesLbl.GetCoatMenLbl(), true, true, 'WG214-0000', 'WG214-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG216Tok(), NoSeriesLbl.GetJoggingSuitLbl(), true, true, 'WG216-0000', 'WG216-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG218Tok(), NoSeriesLbl.GetSwimwearMenLbl(), true, true, 'WG218-0000', 'WG218-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG220Tok(), NoSeriesLbl.GetBeltMenLbl(), true, true, 'WG220-0000', 'WG220-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG221Tok(), NoSeriesLbl.GetScarvesLbl(), true, true, 'WG221-0000', 'WG221-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG222Tok(), NoSeriesLbl.GetGloveLbl(), true, true, 'WG222-0000', 'WG222-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG230Tok(), NoSeriesLbl.GetTieLbl(), true, true, 'WG230-0000', 'WG230-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG290Tok(), NoSeriesLbl.GetOpticsLbl(), true, true, 'WG290-0000', 'WG290-9999');
    end;

    local procedure CreateFN_Article()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetFNArticleLbl(), NoSeriesLbl.GetFashionItemsLbl(), true, true, 'FN5000193', '');
    end;

    local procedure CreateArticle1()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetARTICLE1(), NoSeriesLbl.GetFashionItemsLbl(), true, true, 'AR5000000', '');
    end;

    local procedure CreateDefaultLotNoSeries()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetDefaultLotLbl(), 'Default Lot Nos.', true, true, '001', '999');
    end;

    local procedure RessourcesSetup()
    begin
        if not ResourcesSetup.Get() then begin
            ResourcesSetup.Init();
            ResourcesSetup.Insert(false);
        end;
        if ResourcesSetup."Resource Nos." <> '' then
            exit;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'RES', 'Resources', true, false, 'R0010', 'R9990');
        ResourcesSetup.Validate("Resource Nos.", NoSeries.Code);
        ResourcesSetup.Modify(true);
    end;

    local procedure CreateVATPostingGroupNoSeries()
    var
        VATBusPostingGroup: Record "VAT Business Posting Group";
        VATProdPostingGroup: Record "VAT Product Posting Group";
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        Clear(VATBusPostingGroup);
        if not VATBusPostingGroup.Get('EXPORT') then begin
            VATBusPostingGroup.Init();
            VATBusPostingGroup.Code := 'EXPORT';
            VATBusPostingGroup.Description := 'Export';
            VATBusPostingGroup.Insert(true);
        end;

        if not VATProdPostingGroup.Get('MWST.19') then begin
            VATProdPostingGroup.Init();
            VATProdPostingGroup.Code := 'MWST.19';
            VATProdPostingGroup.Description := '19% VAT';
            VATProdPostingGroup.Insert(true);
        end;

        if not VATProdPostingGroup.Get('MWST.7') then begin
            VATProdPostingGroup.Init();
            VATProdPostingGroup.Code := 'MWST.7';
            VATProdPostingGroup.Description := '7% VAT';
            VATProdPostingGroup.Insert(true);
        end;

        if not VATPostingSetup.Get('EXPORT', 'MWST.19') then begin
            VATPostingSetup.Init();
            VATPostingSetup."VAT Bus. Posting Group" := 'EXPORT';
            VATPostingSetup."VAT Prod. Posting Group" := 'MWST.19';
            VATPostingSetup.Insert(true);
        end;

        if not VATPostingSetup.Get('INLAND', 'MWST.19') then begin
            VATPostingSetup.Init();
            VATPostingSetup."VAT Bus. Posting Group" := 'INLAND';
            VATPostingSetup."VAT Prod. Posting Group" := 'MWST.19';
            VATPostingSetup.Insert(true);
        end;
    end;

    local procedure InventorySetupNoSeries()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        if not InventorySetup.Get() then
            exit;
        InventorySetup.Validate("Item Nos.", NoSeriesLbl.GetFNArticleLbl());
        InventorySetup.Validate("Phys. Invt. Order Nos.", NoSeriesLbl.GetInventoryLbl());
        InventorySetup.Validate("Posted Phys. Invt. Order Nos.", NoSeriesLbl.GetPostedInventoryPlusLbl());
        InventorySetup.Validate("BET FN Default Lot Nos.", NoSeriesLbl.GetDefaultLotLbl());
        InventorySetup.Modify(false);
    end;
}
