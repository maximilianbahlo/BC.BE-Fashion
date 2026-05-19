namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5399164 "Create Container Types"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Container Type" = rimd;

    var
        ContainerTypeGlobal: Record "BET FN Container Type";
        Labels: Codeunit "PurchOrder WhseRcpt Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateContainerType20FT();
        CreateContainerType40FT();
        CreateContainerType40HC();
        CreateContainerTypeLCL();
        CreateContainerTypeReefer();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreateContainerType20FT(): Code[20]
    begin
        Clear(ContainerTypeGlobal);
        InsertContainerType(ContainerTypeGlobal, Labels.GetContainerType20FTTok(), Labels.GetContainerType20FTDescLbl());
        exit(ContainerTypeGlobal.Code);
    end;

    procedure CreateContainerType40FT(): Code[20]
    begin
        Clear(ContainerTypeGlobal);
        InsertContainerType(ContainerTypeGlobal, Labels.GetContainerType40FTTok(), Labels.GetContainerType40FTDescLbl());
        exit(ContainerTypeGlobal.Code);
    end;

    procedure CreateContainerType40HC(): Code[20]
    begin
        Clear(ContainerTypeGlobal);
        InsertContainerType(ContainerTypeGlobal, Labels.GetContainerType40HCTok(), Labels.GetContainerType40HCDescLbl());
        exit(ContainerTypeGlobal.Code);
    end;

    procedure CreateContainerTypeLCL(): Code[20]
    begin
        Clear(ContainerTypeGlobal);
        InsertContainerType(ContainerTypeGlobal, Labels.GetContainerTypeLCLTok(), Labels.GetContainerTypeLCLDescLbl());
        exit(ContainerTypeGlobal.Code);
    end;

    procedure CreateContainerTypeReefer(): Code[20]
    begin
        Clear(ContainerTypeGlobal);
        InsertContainerType(ContainerTypeGlobal, Labels.GetContainerTypeReeferTok(), Labels.GetContainerTypeReeferDescLbl());
        exit(ContainerTypeGlobal.Code);
    end;

    local procedure InsertContainerType(var ContainerType: Record "BET FN Container Type"; ContainerTypeCode: Code[20]; ContainerTypeDescription: Text[50])
    begin
        if ContainerType.Get(ContainerTypeCode) then
            exit;
        ContainerType.Init();
        ContainerType.Validate(Code, ContainerTypeCode);
        ContainerType.Validate(Description, ContainerTypeDescription);
        ContainerType.Insert(true);
    end;
}
