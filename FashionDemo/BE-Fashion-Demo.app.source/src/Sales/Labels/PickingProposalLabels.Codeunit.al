namespace BeTerna.Fashion.Demo.Sales;

codeunit 5399160 "Picking Proposal Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        BatchDailyTok: Label 'DAILY', Locked = true;
        BatchWeeklyTok: Label 'WEEKLY', Locked = true;
        BatchPrioTok: Label 'PRIO', Locked = true;
        DailyWholesaleAllocationLbl: Label 'Daily Wholesale Allocation';
        WeeklySportsCustomersLbl: Label 'Weekly Sports Customers';
        PriorityBasedAllocationLbl: Label 'Priority-Based Allocation';
        SevenDaysFormulaTok: Label '<+7D>', Locked = true;
        FourteenDaysFormulaTok: Label '<+14D>', Locked = true;
        PriorityFilter1to3Tok: Label '1..3', Locked = true;

    procedure GetBatchDailyTok(): Code[10]
    begin
        exit(BatchDailyTok);
    end;

    procedure GetBatchWeeklyTok(): Code[10]
    begin
        exit(BatchWeeklyTok);
    end;

    procedure GetBatchPrioTok(): Code[10]
    begin
        exit(BatchPrioTok);
    end;

    procedure GetDailyWholesaleAllocationLbl(): Text[50]
    begin
        exit(DailyWholesaleAllocationLbl);
    end;

    procedure GetWeeklySportsCustomersLbl(): Text[50]
    begin
        exit(WeeklySportsCustomersLbl);
    end;

    procedure GetPriorityBasedAllocationLbl(): Text[50]
    begin
        exit(PriorityBasedAllocationLbl);
    end;

    procedure GetSevenDaysFormulaTok(): Text[10]
    begin
        exit(SevenDaysFormulaTok);
    end;

    procedure GetFourteenDaysFormulaTok(): Text[10]
    begin
        exit(FourteenDaysFormulaTok);
    end;

    procedure GetPriorityFilter1to3Tok(): Text[10]
    begin
        exit(PriorityFilter1to3Tok);
    end;
}
