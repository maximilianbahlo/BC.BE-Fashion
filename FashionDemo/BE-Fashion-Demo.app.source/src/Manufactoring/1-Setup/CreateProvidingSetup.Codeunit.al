namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoData.Inventory;
using Microsoft.DemoTool.Helpers;

codeunit 5399182 "Create Providing Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Providing Setup" = rim;

    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        FashionLocation: Codeunit "Create Fashion Location";
        FashionOrderType: Codeunit "Create Order Type";
        InventoryGeneralLabelMgmt: Codeunit "Inventory General Label Mgmt";
        FashionPostingSetup: Codeunit "Create Posting Setup";
        CreateItemJournalTemplate: Codeunit "Create Item Journal Template";
        ContosoUtilities: Codeunit "Contoso Utilities";
        EnsureItemJournalBatch: Codeunit "Ensure Item Journal Batch";

    trigger OnRun()
    begin
        CreateProvidingSetup();
    end;

    local procedure CreateProvidingSetup()
    begin
        if not BETFNProvidingSetup.Get() then begin
            BETFNProvidingSetup.Init();
            BETFNProvidingSetup.Insert(false);
        end;

        EnsureItemJournalBatch.EnsureDefaultItemJournalBatch();
        BETFNProvidingSetup.Validate("Prod. Component Location Code", FashionLocation.CreateLocationComponentWarehouse());
        BETFNProvidingSetup.Validate("Purch. Component Order Type", FashionOrderType.CreateRawMaterialOrder());
        BETFNProvidingSetup.Validate("Comp. Transfer GenB.Post. Grp.", InventoryGeneralLabelMgmt.GetPostingGroupEXPORTLbl());
        BETFNProvidingSetup.Validate("Comp. neg.Adj. GenB.Post. Grp.", InventoryGeneralLabelMgmt.GetPostingGroupEXPORTLbl());
        BETFNProvidingSetup.Validate("Comp. neg.Adj. Reason Code", FashionPostingSetup.CreateKBSRAWReasonCodeGroups());
        BETFNProvidingSetup.Validate("Journal Template Name", CreateItemJournalTemplate.ItemJournalTemplate());
        BETFNProvidingSetup.Validate("Journal Batch Name", ContosoUtilities.GetDefaultBatchNameLbl());
        BETFNProvidingSetup.Validate("Enable Standard Bom Component", true);
        BETFNProvidingSetup.Validate("Enable Ext. Comp. Prov. Logic", true);
        BETFNProvidingSetup.Modify(false);
    end;
}