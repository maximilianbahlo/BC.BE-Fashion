namespace BeTerna.Fashion.Commission.Test;

permissionset 91031 CommTestPermission
{
    Access = Internal;
    Caption = 'Comm Test Permission', Locked = true;
    Assignable = true;
    Permissions = codeunit "Comm Agent Field Subscr ITest" = X,
        codeunit "Comm Contract Document Mgr" = X,
        codeunit "Comm Contract Entry Poster" = X,
        codeunit "Comm Contract Line Mgr" = X,
        codeunit "Comm Contract Workflow ITest" = X,
        codeunit "Comm Data Migration UTest" = X,
        codeunit "Comm Interface Dispatch UTest" = X,
        codeunit "Comm Purch Line Mgr ITest" = X,
        codeunit "Comm Sales Line Mgr ITest" = X,
        codeunit "Comm Tombstone Equiv ITest" = X,
        codeunit "Commission Calculator Mock" = X,
        codeunit "Commission Calculator Test Lib" = X,
        codeunit "Commission Calculator UTest" = X,
        codeunit "Commission Contract Calculator" = X,
        codeunit "Commission Contract Selection" = X,
        codeunit "Commission Contract Test API" = X,
        codeunit CommissionContractProfileUTest = X,
        codeunit "Commission Entry Poster ITest" = X,
        codeunit "Commission Purch Doc ITest" = X,
        codeunit "Commission Resolver UTest" = X,
        codeunit "Commission Sales Doc ITest" = X,
        codeunit "Commission Scenario" = X,
        codeunit "Commission Settlement ITest" = X,
        codeunit "Commission Test Profile" = X,
        codeunit FashionItemScenario = X,
        codeunit FixCronusHelper = X,
        codeunit "Init Setups" = X,
        codeunit LazySetupFixture = X,
        codeunit OrderTypeFactory = X,
        codeunit PurchaseScenario = X,
        codeunit SalesScenario = X;
}