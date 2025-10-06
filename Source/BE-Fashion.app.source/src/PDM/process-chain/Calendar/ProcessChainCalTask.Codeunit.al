namespace BeTerna.PDM.ProcessChain.Calendar;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5232582 "Process Chain Cal Task"
{
    Access = Internal;

    /// <summary>
    /// [ProcessChain] Open Process Chain Calender for Sales Person Purchaser
    /// </summary>
    /// <param name="SalesPersonPurchaser"></param>
    procedure OpenProcessChainCalenderForSalesPersonPurchaser(SalesPersonPurchaser: Code[20])
    var
        ProcessChainCalTaskCard: Page "Process Chain Cal Task Card";
    begin
        Clear(ProcessChainCalTaskCard);
        ProcessChainCalTaskCard.SetProcessChainResponsibilityFilter(SalesPersonPurchaser);
        ProcessChainCalTaskCard.Run();
    end;
}
