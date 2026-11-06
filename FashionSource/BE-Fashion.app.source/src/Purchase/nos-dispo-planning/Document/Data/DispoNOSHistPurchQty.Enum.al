namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

enum 5079288 "Dispo NOS Hist. Purch. Qty."
{
    Extensible = false;
    Access = Public;
    Caption = 'Dispo NOS Historical Purchase Quantity';

    value(0; Outstanding)
    {
        Caption = 'Outstanding Quantity';
    }
    value(1; Ordered)
    {
        Caption = 'Order Quantity';
    }
    value(2; Received)
    {
        Caption = 'Posted Receipt Quantity';
    }
}