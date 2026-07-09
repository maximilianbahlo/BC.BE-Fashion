namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// Enum for Retrieve WR Stock Target Handler that allows for extensibility of the handler implementation through the use of the interface.
/// </summary>
enum 5241093 "Retrieve WRStockTarg Type Hndl" implements "IRetrieve WR Stock Targets Handler"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "IRetrieve WR Stock Targets Handler" = BeTerna.Fashion.WAIRConnector."Retrieve WR Stock Targets";

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = "IRetrieve WR Stock Targets Handler" = BeTerna.Fashion.WAIRConnector."Retrieve WR Stock Targets";
    }
}