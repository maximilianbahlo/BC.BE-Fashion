namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;

codeunit 5241221 "Create Inventory Posting Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Inventory Posting Group" = ri,
        tabledata "Inventory Posting Setup" = ri;

    var
        LocLbl: Codeunit "Inventory General Label Mgmt";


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
        InventoryPostingGroup.Validate(Code, InvPostGroupCode);
        InventoryPostingGroup.Validate(Description, Description);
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
            InventoryPostingSetup."Location Code" := LocationCode; // no validate, cause Location is not created yet
            InventoryPostingSetup.Validate("Invt. Posting Group Code", InventoryPostingGroupCode);
            InventoryPostingSetup.Validate("Inventory Account", InventoryAcc);
            InventoryPostingSetup.Validate("Inventory Account (Interim)", InventoryAccInterim);
            InventoryPostingSetup."WIP Account" := WIPAcc; // no validate, we don't create WIP Account at any time
            InventoryPostingSetup."Material Variance Account" := MatVarAcc; // no validate, we don't create Material Variance Account at any time
            InventoryPostingSetup."Capacity Variance Account" := CapVarAcc; // no validate, we don't create Capacity Variance Account at any time
            InventoryPostingSetup."Subcontracted Variance Account" := SubVarAcc; // no validate, we don't create Subcontracted Variance Account at any time
            InventoryPostingSetup."Cap. Overhead Variance Account" := CapOverVarAcc; // no validate, we don't create Cap. Overhead Variance Account at any time
            InventoryPostingSetup."Mfg. Overhead Variance Account" := MfgOverVarAcc; // no validate, we don't create Mfg. Overhead Variance Account at any time
            InventoryPostingSetup.Insert(false);
        end;
    end;

    procedure CreateInvtPostingSetupForLocation(LocationCode: Code[10])
    var
        InventoryPostingSetup: Record "Inventory Posting Setup";
    begin
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocationCode);
    end;

    local procedure CreateInvtPostingSetupForLocation(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10])
    begin
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocationCode, '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocationCode, '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, LocationCode, '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
    end;

    local procedure CreateInventoryPostingSetup()
    var
        InventoryPostingSetup: Record "Inventory Posting Setup";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // Minimal locations (same scope as Create Fashion Location)
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc01Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc02Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc01ATok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc03Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc03ATok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc99Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc101Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc102Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc103Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLocQSTok());

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Extended locations
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc04Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc04ATok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc05Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc06Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc104Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc105Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc106Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc107Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc108Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc109Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc110Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc111Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc112Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc950Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLoc999Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLocHash101Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLocHash102Tok());
        CreateInvtPostingSetupForLocation(InventoryPostingSetup, LocLbl.GetLocHash103Tok());
    end;

    //Item Journal Template and Batch
    local procedure CreateItemJournalTemplateAndBatch()
    var
        EnsureItemJournalBatch: Codeunit "Ensure Item Journal Batch";
    begin
        EnsureItemJournalBatch.EnsureDefaultItemJournalBatch();
    end;
}