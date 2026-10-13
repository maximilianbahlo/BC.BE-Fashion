namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Location;
using Microsoft.Inventory.Transfer;

codeunit 5241276 "Create Transfer Route"
{
    Access = Internal;
    Permissions =
        tabledata Location = rim,
        tabledata "Transfer Route" = ri;

    var
        LabelMgmt: Codeunit "Inventory General Label Mgmt";

    trigger OnRun()
    begin
        CreateInTransitLocation();
        CreateTransferRoutes();
    end;

    local procedure CreateInTransitLocation()
    var
        InTransitLocation: Record Location;
    begin
        if InTransitLocation.Get(InTransitCodeTok) then
            exit;

        InTransitLocation.Init();
        InTransitLocation.Code := InTransitCodeTok;
        InTransitLocation.Name := 'In-Transit';
        InTransitLocation.Insert(true);
        InTransitLocation.Validate("Use As In-Transit", true);
        InTransitLocation.Modify(true);
    end;

    local procedure CreateTransferRoutes()
    var
        ShopLocations: array[3] of Code[10];
        WarehouseCode: Code[10];
        i: Integer;
        j: Integer;
    begin
        WarehouseCode := LabelMgmt.GetLoc01Tok();
        ShopLocations[1] := LabelMgmt.GetLoc101Tok();
        ShopLocations[2] := LabelMgmt.GetLoc102Tok();
        ShopLocations[3] := LabelMgmt.GetLoc103Tok();

        // Routes from warehouse to shops
        for i := 1 to ArrayLen(ShopLocations) do
            InsertTransferRoute(WarehouseCode, ShopLocations[i]);

        // Routes from shops to warehouse
        for i := 1 to ArrayLen(ShopLocations) do
            InsertTransferRoute(ShopLocations[i], WarehouseCode);

        // Routes between shops
        for i := 1 to ArrayLen(ShopLocations) do
            for j := 1 to ArrayLen(ShopLocations) do
                if i <> j then
                    InsertTransferRoute(ShopLocations[i], ShopLocations[j]);
    end;

    local procedure InsertTransferRoute(FromCode: Code[10]; ToCode: Code[10])
    var
        TransferRoute: Record "Transfer Route";
    begin
        if TransferRoute.Get(FromCode, ToCode) then
            exit;

        TransferRoute.Init();
        TransferRoute.Validate("Transfer-from Code", FromCode);
        TransferRoute.Validate("Transfer-to Code", ToCode);
        TransferRoute.Validate("In-Transit Code", InTransitCodeTok);
        TransferRoute.Insert(true);
    end;

    var
        InTransitCodeTok: Label 'TRANSIT', Locked = true;
}
