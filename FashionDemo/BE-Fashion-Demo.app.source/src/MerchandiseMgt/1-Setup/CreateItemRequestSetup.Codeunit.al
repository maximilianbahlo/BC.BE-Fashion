namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Inventory;

codeunit 5240886 "Create Item Request Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Request Setup" = RIMD;

    trigger OnRun()
    begin
        CreateItemRequestSetup();
    end;

    local procedure CreateItemRequestSetup()
    var
        ItemRequestSetup: Record "BET FN Item Request Setup";
        CreateMerchandiseNoSeries: Codeunit "Create Merchandise No Series";
        CreateFashionLocation: Codeunit "Create Fashion Location";
    begin
        if not ItemRequestSetup.Get() then begin
            ItemRequestSetup.Init();
            ItemRequestSetup.Insert(true);
        end;

        ItemRequestSetup.Validate("Item Request Nos.", CreateMerchandiseNoSeries.CreateItemRequestNoSeries());
        ItemRequestSetup.Validate("Availability Location Group", CreateFashionLocation.CreateLocationGroupNOSBranches());
        ItemRequestSetup.Validate("Archive Document", true);
        ItemRequestSetup.Validate("Release Transfer Orders", true);
        ItemRequestSetup.Validate("Open Matrix for Scan", true);
        ItemRequestSetup.Validate("Cancel Reason necessary", false);
        ItemRequestSetup.Validate("Salesperson mandatory", false);
        ItemRequestSetup.Validate("Address mandatory", false);
        ItemRequestSetup.Validate("Post-Code mandatory", false);
        ItemRequestSetup.Validate("City mandatory", false);
        ItemRequestSetup.Validate("Country/Region mandatory", false);
        ItemRequestSetup.Validate("E-Mail mandatory", false);
        ItemRequestSetup.Validate("Phone No. mandatory", false);
        ItemRequestSetup.Validate("Forward Cancel Transfer Order", false);
        ItemRequestSetup.Modify(true);
    end;
}
