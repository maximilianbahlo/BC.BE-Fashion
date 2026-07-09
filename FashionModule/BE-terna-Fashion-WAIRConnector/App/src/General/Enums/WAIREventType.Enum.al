namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum represents the different event types that can trigger data import/export in the WAIR Connector.
/// </summary>
enum 5241088 "WAIR Event Type"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Master Data")
    {
        Caption = 'Master Data';
    }
    value(2; "Historical Data")
    {
        Caption = 'Historical Data';
    }
    value(3; "Operational Data")
    {
        Caption = 'Operational Data';
    }
    value(4; "Recommendation")
    {
        Caption = 'Recommendation';
    }
}