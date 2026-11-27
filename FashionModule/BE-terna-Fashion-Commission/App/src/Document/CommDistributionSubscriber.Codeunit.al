namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595064 CommDistributionSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Distribution Hdr Sale", OnAfterSetConditionsfromSourceBlockOrderLine, '', false, false)]
    local procedure "BET FN Distribution Hdr Sale_OnAfterSetConditionsfromSourceBlockOrderLine"(var SalesLine: Record "Sales Line"; SourceBlockOrderLine: Record "Sales Line")
    begin
        PropagateCommissionCodeFromBlockOrderLine(SalesLine, SourceBlockOrderLine);
    end;

    local procedure PropagateCommissionCodeFromBlockOrderLine(var SalesLine: Record "Sales Line"; BlockOrderLine: Record "Sales Line")
    var
    begin
        if SalesLine."BETFN Commission Code" <> BlockOrderLine."BETFN Commission Code" then
            SalesLine.Validate("BETFN Commission Code", BlockOrderLine."BETFN Commission Code");
    end;
}