namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum defines the available handlers for exporting operational data in the WAIR integration.
/// and resolves the appropriate implementation of the "Export Operational Data Handler" interface.
/// </summary>
enum 5241084 "Export Operat. Data Type Hndl" implements "IExport Operational Data Handler"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "IExport Operational Data Handler" = BeTerna.Fashion.WAIRConnector."Export Operational Data";

    /// <summary>
    /// The default execution of export operational data
    /// </summary>
    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = "IExport Operational Data Handler" = BeTerna.Fashion.WAIRConnector."Export Operational Data";
    }
}