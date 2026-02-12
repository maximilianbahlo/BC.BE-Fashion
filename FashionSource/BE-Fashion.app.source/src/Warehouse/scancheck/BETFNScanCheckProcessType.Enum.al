/// <summary>
/// Enum_BET FN Scan Check Process Type (ID 5079269).
/// </summary>
enum 5079269 "BET FN Scan Check Process Type"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Shipment)
    {
        Caption = 'Shipment';
    }
    value(2; Receive)
    {
        Caption = 'Receive';
    }
    value(3; "Without Transit")
    {
        Caption = 'Without Transit';
    }
    value(4; Invoice)
    {
        Caption = 'Invoice';
    }
    value(5; "Shipment & Invoice")
    {
        Caption = 'Shippment & Invoice';
    }
}