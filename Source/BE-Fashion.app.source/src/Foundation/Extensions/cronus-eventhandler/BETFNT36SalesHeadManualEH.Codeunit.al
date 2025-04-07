/// <summary>
/// Codeunit BET FN T36 SalesHead Manual EH (ID 5079355).
/// </summary>
codeunit 5079355 "BET FN T36 SalesHead Manual EH"
{
    Access = Public;
    EventSubscriberInstance = Manual;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterGetNoSeriesCode, '', false, false)]
    local procedure OnAfterGetNoSeriesCode(var SalesHeader: Record "Sales Header"; SalesReceivablesSetup: Record "Sales & Receivables Setup"; var NoSeriesCode: Code[20])
    begin
        SetNoSeriesCodeForSalesHeader(NoSeriesCode);
    end;

    /// <summary>
    /// SetNoSeriesCode.
    /// </summary>
    /// <param name="NoSeriesCode">Code[20].</param>
    procedure SetNoSeriesCode(NoSeriesCode: Code[20])
    begin
        GlobalNoSeriesCode := NoSeriesCode;
    end;

    local procedure SetNoSeriesCodeForSalesHeader(var NoSeriesCode: Code[20])
    begin
        if GlobalNoSeriesCode = '' then
            exit;

        NoSeriesCode := GlobalNoSeriesCode;
    end;

    var
        GlobalNoSeriesCode: Code[20];
}