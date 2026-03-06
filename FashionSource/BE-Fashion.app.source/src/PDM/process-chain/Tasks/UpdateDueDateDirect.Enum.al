namespace BeTerna.PDM.ProcessChain.Task;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
enum 5079321 "Update Due Date Direct"
{
    Access = Public;
    Extensible = true;

    value(0; Allways)
    {
        Caption = 'Allways';
    }
    value(1; OnlyIfConfirmedDateIsEarlier)
    {
        Caption = 'Only if Confirmed Date is earlier';
    }
    value(2; OnlyIfConfirmedDateIsLater)
    {
        Caption = 'Only if Confirmed Date is later';
    }
}
