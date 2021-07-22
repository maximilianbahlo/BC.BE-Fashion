/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5079217 "BET FN Advice Import Info Mgt"
{
    trigger OnRun()
    begin
        ShowAdviceInfo(true);
    end;

    procedure ShowAdviceInfo(ShowFilterPage_P: Boolean);
    var
        TempAdviceInformationBufferMDE_LTT: Record "BET FN Advc Info Buffer MDE" temporary;
    begin
        TempAdviceInformationBufferMDE_LTT.CreateAndShowBufferForPurchaseOrdersAndAdvices(ShowFilterPage_P);
    end;
}