namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum represents the different interface types for WAIR events in the WAIR Connector.
/// </summary>
enum 5241087 "WAIR Interface Type"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Inbound)
    {
        Caption = 'Inbound';
    }
    value(2; Outbound)
    {
        Caption = 'Outbound';
    }
}