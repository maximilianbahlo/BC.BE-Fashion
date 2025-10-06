/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138714 "BET FN Crt Prod Ord Frm Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// FillTimeStampsOnProductionOrder.
    /// </summary>
    /// <param name="ProductionOrder_PT">VAR Record "Production Order".</param>
    procedure FillTimeStampsOnProductionOrder(var ProductionOrder_PT: Record "Production Order")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
        ProductionOrder_PT."Starting Date-Time" := System.CurrentDateTime();
        ProductionOrder_PT.UpdateDatetime();
    end;
}

