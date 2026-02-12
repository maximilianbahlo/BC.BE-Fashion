codeunit 5407576 "BET FN Contoso Demo Tool SI"
{
    Access = Internal;
    SingleInstance = true;

    var
        IsContosoDemoDataOnCompanyInitTransaction: Boolean;


    procedure SetIsContosoDemoDataOnCompanyInitTransaction(Value: Boolean)
    begin
        IsContosoDemoDataOnCompanyInitTransaction := Value;
    end;

    procedure CheckIfContosoDemoDataIsCallerModule(): Boolean // used only for consignment currently
    var
        ModuleInfo: ModuleInfo;
        ModuleInfoList: List of [ModuleInfo];
    begin
        ModuleInfoList := NavApp.GetCallerCallstackModuleInfos();

        foreach ModuleInfo in ModuleInfoList do
            if IsContosoDemoDataModule(ModuleInfo) then
                exit(true);
    end;

    procedure GetIsContosoDemoDataOnCompanyInitTransaction(): Boolean
    begin
        exit(IsContosoDemoDataOnCompanyInitTransaction);
    end;

    local procedure IsContosoDemoDataModule(ModuleInfo: ModuleInfo): Boolean
    var
        ContosoDemoDataModuleId: Guid;
        ContosoDemoDataModuleName: Text;
        ContosoDemoDataModulePublisher: Text;
    begin
        ContosoDemoDataModuleId := '5a0b41e9-7a42-4123-d521-2265186cfb31';
        ContosoDemoDataModuleName := 'Contoso Coffee Demo Dataset';
        ContosoDemoDataModulePublisher := 'Microsoft';

        if (ModuleInfo.Id() = ContosoDemoDataModuleId) then
            exit(true);

        if (ModuleInfo.Name() = ContosoDemoDataModuleName) then
            exit(true);

        if (ModuleInfo.Publisher() = ContosoDemoDataModulePublisher) then
            exit(true);

        exit(false);
    end;

}