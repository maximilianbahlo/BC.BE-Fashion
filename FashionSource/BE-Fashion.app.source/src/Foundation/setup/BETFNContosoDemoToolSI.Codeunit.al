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
    begin
        if IsContosoDemoDataOnCompanyInitTransaction then
            exit(true);
    end;

    procedure GetIsContosoDemoDataOnCompanyInitTransaction(): Boolean
    begin
        exit(IsContosoDemoDataOnCompanyInitTransaction);
    end;
}