namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum defines the available handlers for exporting historic data in the WAIR integration.
/// and resolves the appropriate implementation of the "Export Historic Data Handler" interface.
/// </summary>
enum 5241083 "Export Historic Data Type Hndl" implements "IExport Historic Data Handler"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "IExport Historic Data Handler" = BeTerna.Fashion.WAIRConnector."Export Historic Data";

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = "IExport Historic Data Handler" = BeTerna.Fashion.WAIRConnector."Export Historic Data";
    }

}