namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.Fashion.Demo.Purchase;

codeunit 5399162 "Dev Demo Data Runner"
{
    Access = Internal;

    trigger OnRun()
    var
        CreateTransferRoute: Codeunit "Create Transfer Route";
    begin
        // Locations & Routes
        CreateTransferRoute.Run();
    end;
}
