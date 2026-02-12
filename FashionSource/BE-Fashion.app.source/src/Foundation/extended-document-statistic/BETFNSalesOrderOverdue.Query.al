query 5079209 "BET FN Sales Order Overdue"
{
    Access = Public;
    QueryType = Normal;

    Permissions = tabledata "Sales Header" = r,
                  tabledata "Sales Line" = r;

    elements
    {
        dataitem(SalesHeader; "Sales Header")
        {
            DataItemTableFilter =
                "Document Type" = const(Order),
                Status = const(Released);
            column(OpenHeaderCount)
            {
                Caption = 'Open Header Count';
                Method = Count;
            }
            filter(ShipmentDate; "Shipment Date")
            {
                Caption = 'Shipment Date';
            }
            dataitem(SalesLine; "Sales Line")
            {
                DataItemLink =
                    "Document Type" = SalesHeader."Document Type",
                    "Document No." = SalesHeader."No.";
                DataItemTableFilter = "Outstanding Quantity" = filter(> 0);
            }
        }
    }
}