namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;
using Microsoft.Projects.Resources.Setup;
using Microsoft.Inventory.Setup;
using Microsoft.Finance.VAT.Setup;

codeunit 5240920 "Create Inventory No Series"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Request Setup" = rimd,
        tabledata "Inventory Setup" = RM,

        tabledata "VAT Business Posting Group" = RI,
        tabledata "VAT Product Posting Group" = RI,
        tabledata "VAT Posting Setup" = RI,
        tabledata "No. Series" = rimd;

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
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG101Tok(), NoSeriesLbl.GetSkirtsLbl(), true, true, '101-99000', '101-09999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG102Tok(), NoSeriesLbl.GetBlousesLbl(), true, true, '102-0000', '102-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG103Tok(), NoSeriesLbl.GetPantsLbl(), true, true, '103-0000', '103-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG104Tok(), NoSeriesLbl.GetJenasLbl(), true, true, '104-0000', '104-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG105Tok(), NoSeriesLbl.GetShortsBermudaCapriLbl(), true, true, '105-0000', '105-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG106Tok(), NoSeriesLbl.GetPulloverLbl(), true, true, '106-0000', '106-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG107Tok(), NoSeriesLbl.GetSweatshirtLbl(), true, true, '107-0000', '107-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG108Tok(), NoSeriesLbl.GetTShirtShirtLbl(), true, true, '108-0000', '108-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG109Tok(), NoSeriesLbl.GetTopLongtopLbl(), true, true, '109-0000', '109-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG110Tok(), NoSeriesLbl.GetVestLbl(), true, true, '110-0000', '110-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG111Tok(), NoSeriesLbl.GetBlazerLbl(), true, true, '111-0000', '111-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG112Tok(), NoSeriesLbl.GetDressLbl(), true, true, '112-0000', '112-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG113Tok(), NoSeriesLbl.GetCostumeLbl(), true, true, '113-0000', '113-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG114Tok(), NoSeriesLbl.GetCoatLbl(), true, true, '114-0000', '114-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG115Tok(), NoSeriesLbl.GetPantsuitLbl(), true, true, '115-0000', '115-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG116Tok(), NoSeriesLbl.GetJoggingSuitsLbl(), true, true, '116-0000', '116-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG118Tok(), NoSeriesLbl.GetSwimwearLbl(), true, true, '118-0000', '118-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG119Tok(), NoSeriesLbl.GetUnderwearShapewearLbl(), true, true, '119-0000', '119-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG120Tok(), NoSeriesLbl.GetBeltLbl(), true, true, '120-0000', '120-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG121Tok(), NoSeriesLbl.GetClothLbl(), true, true, '121-0000', '121-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG122Tok(), NoSeriesLbl.GetBagLbl(), true, true, '122-0000', '122-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG123Tok(), NoSeriesLbl.GetRingLbl(), true, true, '123-0000', '123-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG124Tok(), NoSeriesLbl.GetNecklaceLbl(), true, true, '124-0000', '124-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG125Tok(), NoSeriesLbl.GetWomensShoesLbl(), true, true, '125-0000', '125-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG126Tok(), NoSeriesLbl.GetStockingsSocksLbl(), true, true, '126-0000', '126-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG201Tok(), NoSeriesLbl.GetShoesLbl(), true, true, '201-0000', '201-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG202Tok(), NoSeriesLbl.GetShirtLbl(), true, true, '202-0000', '202-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG203Tok(), NoSeriesLbl.GetPantsMenLbl(), true, true, '203-0000', '203-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG204Tok(), NoSeriesLbl.GetJeansLbl(), true, true, '204-0000', '204-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG205Tok(), NoSeriesLbl.GetJacketLbl(), true, true, '205-0000', '205-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG206Tok(), NoSeriesLbl.GetPulloverMenLbl(), true, true, '206-0000', '206-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG207Tok(), NoSeriesLbl.GetSweatshirtMenLbl(), true, true, '207-0000', '207-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG208Tok(), NoSeriesLbl.GetTShirtShirtMenLbl(), true, true, '208-0000', '208-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG209Tok(), NoSeriesLbl.GetBlousonLbl(), true, true, '209-0000', '209-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG210Tok(), NoSeriesLbl.GetVestMenLbl(), true, true, '210-0000', '210-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG211Tok(), NoSeriesLbl.GetJacketBlazerLbl(), true, true, '211-0000', '211-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG212Tok(), NoSeriesLbl.GetSuitLbl(), true, true, '212-0000', '212-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG214Tok(), NoSeriesLbl.GetCoatMenLbl(), true, true, '214-0000', '214-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG216Tok(), NoSeriesLbl.GetJoggingSuitLbl(), true, true, '216-0000', '216-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG218Tok(), NoSeriesLbl.GetSwimwearMenLbl(), true, true, '218-0000', '218-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG220Tok(), NoSeriesLbl.GetBeltMenLbl(), true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG221Tok(), NoSeriesLbl.GetScarvesLbl(), true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG222Tok(), NoSeriesLbl.GetGloveLbl(), true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG230Tok(), NoSeriesLbl.GetTieLbl(), true, true, '230-0000', '230-9999');
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetWG290Tok(), NoSeriesLbl.GetOpticsLbl(), true, true, '230-0000', '230-9999');
    end;

    local procedure CreateFN_Article()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetFNArticleLbl(), NoSeriesLbl.GetFashionItemsLbl(), true, true, '5000000', '');
    end;

    local procedure CreateArticle1()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetARTICLE1(), NoSeriesLbl.GetFashionItemsLbl(), true, true, '5000000', '');
    end;

    local procedure CreateDefaultLotNoSeries()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, NoSeriesLbl.GetDefaultLotLbl(), 'Default Lot Nos.', true, true, '001', '999');
    end;

    local procedure RessourcesSetup()
    begin
        ResourcesSetup.Validate("Resource Nos.", 'RES');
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
        InventorySetup.Get();
        InventorySetup.Validate("Item Nos.", NoSeriesLbl.GetFNArticleLbl());
        InventorySetup.Validate("Phys. Invt. Order Nos.", NoSeriesLbl.GetInventoryLbl());
        InventorySetup.Validate("Posted Phys. Invt. Order Nos.", NoSeriesLbl.GetPostedInventoryPlusLbl());
        InventorySetup.Validate("BET FN Default Lot Nos.", NoSeriesLbl.GetDefaultLotLbl());
        InventorySetup.Modify();
    end;
}