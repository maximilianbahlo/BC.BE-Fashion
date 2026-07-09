namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum represents the different transaction types for WAIR events in the WAIR Connector.
/// </summary>
enum 5241092 "WAIR Transaction Type"
{
    Access = Public;
    Extensible = true;
    Caption = 'WAIR Transaction Type';

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Add Data")
    {
        Caption = 'Add Data';
    }
    value(2; "Delete Data")
    {
        Caption = 'Delete Data';
    }
    value(3; "Request Data")
    {
        Caption = 'Request Data';
    }
}