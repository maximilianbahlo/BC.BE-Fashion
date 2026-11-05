/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
codeunit 5079356 "BET FN Block Order Mgt"
{
    Access = Public;
    Permissions = tabledata "Sales Header" = r;

    /// <summary>
    /// [distribution]
    /// Set block order quantity
    /// </summary>
    /// <param name="SalesLine"></param>
    procedure SetBlockOrderQuantity(var SalesLine: Record "Sales Line")
    begin
        if SalesLine."BET FN Block Order" then
            SalesLine.Validate("BET FN Block Order Quantity", SalesLine.Quantity)
        else
            SalesLine.Validate("BET FN Block Order Quantity", 0);
    end;

    /// <summary>
    /// [distribution]
    /// Set "Block Order" on sales header
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="Customer"></param>
    procedure SetBlockOrderFromCustomer(var SalesHeader: Record "Sales Header"; Customer: Record Customer)
    begin
        SalesHeader.Validate(SalesHeader."BET FN Block Order", Customer."BET FN Block Order");
    end;


}
