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
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        if SalesHeader."BET FN Block Order" then
            SalesLine."BET FN Block Order Quantity" := SalesLine.Quantity;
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
