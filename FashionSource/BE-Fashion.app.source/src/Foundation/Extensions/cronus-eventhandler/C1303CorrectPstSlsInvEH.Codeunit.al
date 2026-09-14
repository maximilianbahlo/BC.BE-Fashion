namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;
using Microsoft.Sales.History;
using BeTerna.Fashion.Foundation;

codeunit 5407894 "C1303 Correct Pst. Sls Inv. EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Correct Posted Sales Invoice", OnBeforeUpdateSalesOrderLinesFromCreditMemo, '', false, false)]
    local procedure CorrectPostedSalesInvoice_OnBeforeUpdateSalesOrderLinesFromCreditMemo(var IsHandled: Boolean)
    var
        CorrectPstdSalesInvFuncs: Codeunit "Correct Pstd Sales Inv Funcs";
    begin
#pragma warning disable PC0023
        CorrectPstdSalesInvFuncs.CheckSkipUpdateSalesOrdersFromCrMemo(IsHandled);
#pragma warning restore PC0023
    end;
}