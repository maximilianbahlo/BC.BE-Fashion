namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum represents the possible results of a WAIR event in the WAIR Connector.
/// </summary>
enum 5241090 "WAIR Result"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Success)
    {
        Caption = 'Success';
    }
    value(2; Fail)
    {
        Caption = 'Fail';
    }
}