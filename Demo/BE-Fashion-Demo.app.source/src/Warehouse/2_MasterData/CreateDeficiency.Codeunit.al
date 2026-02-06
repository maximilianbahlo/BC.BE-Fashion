
namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240958 "Create Deficiency"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Deficiency Task" = rimd,
                    tabledata "BET FN Deficiency Tmplt Header" = rimd,
                    tabledata "BET FN Deficiency Tmplt Line" = rimd;

    var
        BETFNDeficiencyTaskGlobal: Record "BET FN Deficiency Task";
        BETFNDeficiencyTmpltHeaderGlobal: Record "BET FN Deficiency Tmplt Header";
        BETFNDeficiencyTmpltLineGlobal: Record "BET FN Deficiency Tmplt Line";
        WarehouseModule: Codeunit "Warehouse Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Deficiency Tasks
        CreateDeficiencyTaskCartonsNotNumbered();
        CreateDeficiencyTaskReceiverNotPrinted();
        CreateDeficiencyTaskConsignorNotPrinted();
        CreateDeficiencyTaskAdminEffortLess();
        CreateDeficiencyTaskAdminEffortMore();
        CreateDeficiencyTaskExpensesPerBranch();
        CreateDeficiencyTaskMoreworkAtDischarge();
        CreateDeficiencyTaskOther();
        // Deficiency Templates
        // 1. Header
        CreateDeficiencyTemplateSmallTests();
        CreateDeficiencyTemplateExpenses();
        // 2. Lines
        CreateDeficiencyTemplateCartonsHeadline();
        CreateDeficiencyTemplateTaskNo01();
        CreateDeficiencyTemplateTask02();
        CreateDeficiencyTemplateTask03();
        CreateDeficiencyTemplateAdditionalExpensesHeadline();
        CreateDeficiencyTemplateTask30();
        CreateDeficiencyTemplateTask31();
        CreateDeficiencyTemplateTask33();
        CreateDeficiencyTemplateTask36();
    end;

    //Deficiency Tasks
    procedure CreateDeficiencyTaskCartonsNotNumbered(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode01Tok(), WarehouseModule.GetCartonsNotNumberedLbl(), 1, 50);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskReceiverNotPrinted(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode02Tok(), WarehouseModule.GetReceiverNotPrintedLbl(), 1, 50);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskConsignorNotPrinted(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode03Tok(), WarehouseModule.GetConsignorNotPrintedLbl(), 1, 50);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskAdminEffortLess(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode30Tok(), WarehouseModule.GetAdminEffortLess200Lbl(), 1, 40);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskAdminEffortMore(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode31Tok(), WarehouseModule.GetAdminEffortMore200Lbl(), 1, 75);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskExpensesPerBranch(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode32Tok(), WarehouseModule.GetExpensesPerBranchLbl(), 0, 2.50);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskMoreworkAtDischarge(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode33Tok(), WarehouseModule.GetMoreworkAtDischargeLbl(), 1, 32);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    procedure CreateDeficiencyTaskOther(): Code[10]
    begin
        Clear(BETFNDeficiencyTaskGlobal);
        CreateDeficiencyTasks(BETFNDeficiencyTaskGlobal, WarehouseModule.GetDeficiencyCode36Tok(), WarehouseModule.GetOtherLbl(), 0, 32);
        exit(BETFNDeficiencyTaskGlobal.Code);
    end;

    //Deficiency Templates
    // 1. Header
    procedure CreateDeficiencyTemplateSmallTests(): Code[20]
    begin
        Clear(BETFNDeficiencyTmpltHeaderGlobal);
        CreateDeficiencyTmpltHeaders(BETFNDeficiencyTmpltHeaderGlobal, WarehouseModule.GetTemplateMLV0002Tok(), WarehouseModule.GetSmallTestsLbl());
        exit(BETFNDeficiencyTmpltHeaderGlobal."No.");
    end;

    procedure CreateDeficiencyTemplateExpenses(): Code[20]
    begin
        Clear(BETFNDeficiencyTmpltHeaderGlobal);
        CreateDeficiencyTmpltHeaders(BETFNDeficiencyTmpltHeaderGlobal, WarehouseModule.GetTemplateMLV0003Tok(), WarehouseModule.GetExpensesLbl());
        exit(BETFNDeficiencyTmpltHeaderGlobal."No.");
    end;
    // 2. Lines
    procedure CreateDeficiencyTemplateCartonsHeadline(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Headline, '', WarehouseModule.GetTemplateMLV0002Tok(), 5000, WarehouseModule.GetCartonsHeadlineLbl());
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTaskNo01(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode01Tok(), WarehouseModule.GetTemplateMLV0002Tok(), 10000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTask02(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode02Tok(), WarehouseModule.GetTemplateMLV0002Tok(), 20000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTask03(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode03Tok(), WarehouseModule.GetTemplateMLV0002Tok(), 30000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateAdditionalExpensesHeadline(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Headline, '', WarehouseModule.GetTemplateMLV0003Tok(), 10000, WarehouseModule.GetAdditionalExpensesLbl());
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTask30(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode30Tok(), WarehouseModule.GetTemplateMLV0003Tok(), 20000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTask31(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode31Tok(), WarehouseModule.GetTemplateMLV0003Tok(), 30000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTask33(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode33Tok(), WarehouseModule.GetTemplateMLV0003Tok(), 40000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    procedure CreateDeficiencyTemplateTask36(): Record "BET FN Deficiency Tmplt Line"
    begin
        Clear(BETFNDeficiencyTmpltLineGlobal);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLineGlobal, BETFNDeficiencyTmpltLineGlobal.Type::Task, WarehouseModule.GetDeficiencyCode36Tok(), WarehouseModule.GetTemplateMLV0003Tok(), 50000, '');
        exit(BETFNDeficiencyTmpltLineGlobal);
    end;

    local procedure CreateDeficiencyTasks(var BETFNDeficiencyTask: Record "BET FN Deficiency Task"; DeficiencyCode: Code[10]; Description: Text[80]; BaseQuantity: Decimal; Price: Decimal)
    begin
        if BETFNDeficiencyTask.Get(DeficiencyCode) then
            exit; // Already exists, skip creation
        BETFNDeficiencyTask.Init();
        BETFNDeficiencyTask.Validate(Code, DeficiencyCode);
        BETFNDeficiencyTask.Validate(Description, Description);
        BETFNDeficiencyTask.Validate("Base Quantity", BaseQuantity);
        BETFNDeficiencyTask.Validate("Price (LCY)", Price);
        BETFNDeficiencyTask.Insert();
    end;

    local procedure CreateDeficiencyTmpltHeaders(var BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header"; DeficiencyTmpltCode: Code[20]; Description: Text[50])
    begin //änderung
        if BETFNDeficiencyTmpltHeader.Get(DeficiencyTmpltCode) then
            exit; // Already exists, skip creation
        BETFNDeficiencyTmpltHeader.Init();
        BETFNDeficiencyTmpltHeader.Validate("No.", DeficiencyTmpltCode);
        BETFNDeficiencyTmpltHeader.Validate(Description, Description);
        BETFNDeficiencyTmpltHeader.Insert(true);
    end;

    local procedure CreateDeficiencyTmpltLines(var BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line"; Type: Option; TaskNo: Code[10]; DeficiencyTmpltCode: Code[20]; LineNo: Integer; Description: Text[50])
    begin
        if BETFNDeficiencyTmpltLine.Get(DeficiencyTmpltCode, LineNo) then
            exit; // Already exists, skip creation
        BETFNDeficiencyTmpltLine.Init();
        BETFNDeficiencyTmpltLine.Validate(Type, Type);
        BETFNDeficiencyTmpltLine.Validate("Document No.", DeficiencyTmpltCode);
        BETFNDeficiencyTmpltLine.Validate("Line No.", LineNo);

        if Type = BETFNDeficiencyTmpltLine.Type::Task then
            BETFNDeficiencyTmpltLine.Validate("Task No.", TaskNo);
        if Type = BETFNDeficiencyTmpltLine.Type::Headline then
            BETFNDeficiencyTmpltLine.Validate(Description, Description);
        BETFNDeficiencyTmpltLine.Insert(true);
    end;
}