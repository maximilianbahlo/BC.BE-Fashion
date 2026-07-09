namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// Enum for Retrieve WR Transfers Handler that allows for extensibility of the handler implementation through the use of the interface.
/// </summary>
enum 5241094 "Retrieve WRTransfers Type Hndl" implements "IRetrieve WR Transfers Handler"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "IRetrieve WR Transfers Handler" = BeTerna.Fashion.WAIRConnector."Retrieve WR Transfers";

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = "IRetrieve WR Transfers Handler" = BeTerna.Fashion.WAIRConnector."Retrieve WR Transfers";
    }

}