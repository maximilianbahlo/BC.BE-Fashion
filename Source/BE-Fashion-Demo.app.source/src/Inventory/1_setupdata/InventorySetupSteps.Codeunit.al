namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Tracking;
using BeTerna.Fashion.Demo.Core;

codeunit 5240884 "Inventory Setup Steps"
{
    Access = Internal;
    Permissions =
        tabledata "Item Tracking Code" = RIMD;

    var
        NoSeriesLbl: Codeunit "No Series Labels";

    trigger OnRun()
    begin
        CreateItemTrackingCodeForGroupIdent();
        CreateItemTrackingCodeForSingleIdent();
    end;

    local procedure CreateItemTrackingCodeForGroupIdent()
    var
        ItemTrackingCode: Record "Item Tracking Code";
    begin
        if ItemTrackingCode.Get(NoSeriesLbl.GetGIDNRTok()) then
            exit;

        ItemTrackingCode.Init();
        ItemTrackingCode.Code := NoSeriesLbl.GetGIDNRTok();
        ItemTrackingCode.Description := 'Group Identification';
        ItemTrackingCode."SN Specific Tracking" := false;
        ItemTrackingCode."Lot Specific Tracking" := true;
        ItemTrackingCode."Use Expiration Dates" := false;
        ItemTrackingCode.Insert(true);
    end;

    local procedure CreateItemTrackingCodeForSingleIdent()
    var
        ItemTrackingCode: Record "Item Tracking Code";
    begin
        if ItemTrackingCode.Get(NoSeriesLbl.GetEIDNRTok()) then
            exit;

        ItemTrackingCode.Init();
        ItemTrackingCode.Code := NoSeriesLbl.GetEIDNRTok();
        ItemTrackingCode.Description := 'Single Identification';
        ItemTrackingCode."SN Specific Tracking" := true;
        ItemTrackingCode."Lot Specific Tracking" := false;
        ItemTrackingCode."Use Expiration Dates" := false;
        ItemTrackingCode.Insert(true);
    end;
}