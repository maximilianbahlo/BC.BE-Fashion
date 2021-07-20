/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5079217 "BET FN Advice Import Info Mgt"
{
    trigger OnRun()
    var
        AdviceInformationBufferMDE_LTT: Record "BET FN Advc Info Buffer MDE" temporary;
    begin
        AdviceInformationBufferMDE_LTT.CreateAndShowBufferForPurchaseOrdersAndAdvices(true);
    end;  
}