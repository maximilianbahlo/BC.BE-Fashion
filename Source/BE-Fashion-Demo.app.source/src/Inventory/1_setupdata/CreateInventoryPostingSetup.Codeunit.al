namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Setup;

codeunit 5240921 "Create Inventory Posting Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Inventory Posting Group" = Ri,
        tabledata "Inventory Posting Setup" = RI,
        tabledata "Item Journal Batch" = RI,
        tabledata "Inventory Setup" = R,
        tabledata "Item Journal Template" = RI;

    var
        LocLbl: Codeunit "Inventory Label Mgmt";

    trigger OnRun()
    begin
        CreateInventoryPostingGroups();
        CreateInventoryPostingSetup();
        CreateItemJournalTemplateAndBatch();
    end;
    //Inventory Posting Groups
    local procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group"; InvPostGroupCode: Code[20]; Description: Text[50])
    begin
        if InventoryPostingGroup.Get(InvPostGroupCode) then
            exit;
        InventoryPostingGroup.Init();
        InventoryPostingGroup.Code := InvPostGroupCode;
        InventoryPostingGroup.Description := Description;
        InventoryPostingGroup.Insert(true);
    end;

    local procedure CreateInventoryPostingGroups()
    var
        InventoryPostingGroup: Record "Inventory Posting Group";
    begin
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '1', 'Merchandise');
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '2', 'In-house production');
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '3', 'Serial');
    end;

    //Inventory Posting Setup
    local procedure CreateInvtPostingSetup(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10]; InventoryPostingGroupCode: Code[20]; InventoryAcc: Code[20]; InventoryAccInterim: Code[20]; WIPAcc: Code[20]; MatVarAcc: Code[20]; CapVarAcc: Code[20]; SubVarAcc: Code[20]; CapOverVarAcc: Code[20]; MfgOverVarAcc: Code[20])
    begin
        if not InventoryPostingSetup.Get(LocationCode, InventoryPostingGroupCode) then begin
            InventoryPostingSetup.Init();
            InventoryPostingSetup."Location Code" := LocationCode;
            InventoryPostingSetup."Invt. Posting Group Code" := InventoryPostingGroupCode;
            InventoryPostingSetup.Validate("Inventory Account", InventoryAcc);
            InventoryPostingSetup.Validate("Inventory Account (Interim)", InventoryAccInterim);
            InventoryPostingSetup."WIP Account" := WIPAcc;
            InventoryPostingSetup."Material Variance Account" := MatVarAcc;
            InventoryPostingSetup."Capacity Variance Account" := CapVarAcc;
            InventoryPostingSetup."Subcontracted Variance Account" := SubVarAcc;
            InventoryPostingSetup."Cap. Overhead Variance Account" := CapOverVarAcc;
            InventoryPostingSetup."Mfg. Overhead Variance Account" := MfgOverVarAcc;
            InventoryPostingSetup.Insert();
        end;
    end;

    local procedure CreateInventoryPostingSetup()
    var
        InventoryPostingSetup: Record "Inventory Posting Setup";
    begin
        // Später entfernen
        // Clear(InventoryPostingSetup);
        // CreateInvtPostingSetup(InventoryPostingSetup, '', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        // Clear(InventoryPostingSetup);
        // CreateInvtPostingSetup(InventoryPostingSetup, '', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        // Clear(InventoryPostingSetup);
        // CreateInvtPostingSetup(InventoryPostingSetup, '', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc01Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc01Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc01Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc01ATok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc01ATok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc01ATok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc02Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc02Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc02Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc03Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc03Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc03Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc03ATok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc03ATok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc03ATok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc04Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc04Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc04Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc04ATok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc04ATok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc04ATok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc05Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc05Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc05Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc06Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc06Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc06Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc101Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc101Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc101Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc102Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc102Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc102Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc103Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc103Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc103Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc104Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc104Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc104Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc105Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc105Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc105Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc106Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc106Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc106Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc107Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc107Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc107Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc108Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc108Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc108Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc109Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc109Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc109Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc110Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc110Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc110Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc111Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc111Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc111Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc112Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc112Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc112Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc950Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc950Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc950Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc999Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc999Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLoc999Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash101Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash101Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash101Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash102Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash102Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash102Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash103Tok(), '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash103Tok(), '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocLbl.GetLocHash103Tok(), '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
    end;

    //Item Journal Template and Batch
    local procedure CreateItemJournalTemplateAndBatch()
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
    begin
        if ItemJournalTemplate.Get('ITEM') then
            exit;

        ItemJournalTemplate.Init();
        ItemJournalTemplate.Name := 'ITEM';
        ItemJournalTemplate.Description := 'Item';
        ItemJournalTemplate.Insert(true);

        if ItemJournalBatch.Get('ITEM', 'DEFAULT') then
            exit;

        ItemJournalBatch.Init();
        ItemJournalBatch."Journal Template Name" := 'ITEM';
        ItemJournalBatch.SetupNewBatch();
        ItemJournalBatch.Name := 'DEFAULT';
        ItemJournalBatch.Description := 'Default';
        ItemJournalBatch.Insert(true);
    end;
}