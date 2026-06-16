namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Inventory.Setup;
using Microsoft.Inventory.Tracking;

codeunit 5240884 "Inventory Setup Steps"
{
    Access = Internal;
    Permissions =
        tabledata "Item Tracking Code" = ri,
        tabledata "Inventory Setup" = rm;

    var
        NoSeriesLbl: Codeunit "No Series Labels";

    trigger OnRun()
    begin
        CreateItemTrackingCodeForGroupIdent();
        CreateItemTrackingCodeForSingleIdent();
        SetInventoryUseOfMasterData();
    end;

    local procedure CreateItemTrackingCodeForGroupIdent()
    var
        ItemTrackingCode: Record "Item Tracking Code";
    begin
        if ItemTrackingCode.Get(NoSeriesLbl.GetGIDNRTok()) then
            exit;

        ItemTrackingCode.Init();
        ItemTrackingCode.Validate(Code, NoSeriesLbl.GetGIDNRTok());
        ItemTrackingCode.Validate(Description, 'Group Identification');
        ItemTrackingCode.Validate("SN Specific Tracking", false);
        ItemTrackingCode.Validate("Lot Specific Tracking", true);
        ItemTrackingCode.Validate("Use Expiration Dates", false);
        ItemTrackingCode.Insert(true);
    end;

    local procedure CreateItemTrackingCodeForSingleIdent()
    var
        ItemTrackingCode: Record "Item Tracking Code";
    begin
        if ItemTrackingCode.Get(NoSeriesLbl.GetEIDNRTok()) then
            exit;

        ItemTrackingCode.Init();
        ItemTrackingCode.Validate(Code, NoSeriesLbl.GetEIDNRTok());
        ItemTrackingCode.Validate(Description, 'Single Identification');
        ItemTrackingCode.Validate("SN Specific Tracking", true);
        ItemTrackingCode.Validate("Lot Specific Tracking", false);
        ItemTrackingCode.Validate("Use Expiration Dates", false);
        ItemTrackingCode.Insert(true);
    end;

    local procedure SetInventoryUseOfMasterData()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        if InventorySetup.Get() then begin
            InventorySetup.Validate("BET FN Use Of Master Data", InventorySetup."BET FN Use Of Master Data"::"Master Data");
            InventorySetup.Modify(false);
        end;
    end;
}
