codeunit 5079220 "BET FN Sales Order Overdue"
{
    Access = Public;
    Permissions = tabledata "Sales Header" = r,
                  tabledata "Sales Line" = r;

    internal procedure GetCountOpenHeadersBeforeToday(): Integer
    var
        BETFNSalesOrderOverdueQuery: Query "BET FN Sales Order Overdue";
        Headers: Integer;
    begin
        BETFNSalesOrderOverdueQuery.SetFilter(ShipmentDate, '<%1', WorkDate());
        BETFNSalesOrderOverdueQuery.Open();
        if BETFNSalesOrderOverdueQuery.Read() then
            Headers := BETFNSalesOrderOverdueQuery.OpenHeaderCount;
        BETFNSalesOrderOverdueQuery.Close();
        exit(Headers);
    end;
}