namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Tracking;
using BeTerna.Fashion.Demo.Tool;
codeunit 5594422 "Create Item Tracking"
{
    Access = Internal;
    Permissions =
        tabledata "Item Tracking Code" = RIMD;

    var
        ItemTrackingCodeGlobal: Record "Item Tracking Code";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        ItemLabels: Codeunit "Inventory Item Labels";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateIndividualIdNumbersItemTracking();
        CreateGroupIdNumbersItemTracking();
    end;

    procedure CreateIndividualIdNumbersItemTracking(): Code[10]
    begin
        Clear(ItemTrackingCodeGlobal);
        CreateItemTracking(ItemTrackingCodeGlobal, ItemLabels.GetItemTrackingEIDNRTok(), LabelMgmt.GetIndividualIdNumbersLbl(), true, false);
        exit(ItemTrackingCodeGlobal.Code);
    end;

    procedure CreateGroupIdNumbersItemTracking(): Code[10]
    begin
        Clear(ItemTrackingCodeGlobal);
        CreateItemTracking(ItemTrackingCodeGlobal, ItemLabels.GetItemTrackingGIDNRTok(), LabelMgmt.GetGroupIdNumbersLbl(), false, true);
        exit(ItemTrackingCodeGlobal.Code);
    end;

    local procedure CreateItemTracking(var ItemTrackingCode: Record "Item Tracking Code"; Code: Code[10]; Description: Text[100]; SerialNo: Boolean; Lot: Boolean)
    begin
        if not ItemTrackingCode.Get(Code) then begin
            ItemTrackingCode.Init();
            ItemTrackingCode.Validate(Code, Code);
            ItemTrackingCode.Validate(Description, Description);
            if SerialNo then
                ItemTrackingCode.Validate("SN Specific Tracking", true);
            if Lot then
                ItemTrackingCode.Validate("Lot Specific Tracking", true);
            ItemTrackingCode.Validate("Use Expiration Dates", true);
            ItemTrackingCode.Insert(true);
        end;
    end;
}