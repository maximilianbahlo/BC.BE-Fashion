namespace BeTerna.Fashion.Demo.Tool;

codeunit 5240912 "Default Setup Creation"
{
    Access = Internal;
    Permissions =
        tabledata "Fashion Demo Data Setup" = RiM;
    procedure CreateDefaultSetup()
    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
    begin
        if not FashionDemoDataSetup.Get() then begin
            FashionDemoDataSetup.Init();
            FashionDemoDataSetup.Insert(true);
        end;

        FashionDemoDataSetup.Validate("Data Creation Type", FashionDemoDataSetup."Data Creation Type"::Minimal);
        FashionDemoDataSetup.Modify(true);
    end;
}