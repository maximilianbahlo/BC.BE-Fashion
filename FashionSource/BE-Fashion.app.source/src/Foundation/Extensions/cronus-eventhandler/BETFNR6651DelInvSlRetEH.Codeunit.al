codeunit 5407515 "BET FN R6651 Del Inv Sl Ret EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Report, Report::"Delete Invd Sales Ret. Orders", OnBeforeDeleteSalesOrderLine, '', false, false)]
    local procedure OnBeforeDeleteSalesOrderLineDeleteCommissionLines(var SalesOrderLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        BETFNCommissionMgt.DeleteSalesDocCommissionLines(SalesOrderLine);
    end;


}