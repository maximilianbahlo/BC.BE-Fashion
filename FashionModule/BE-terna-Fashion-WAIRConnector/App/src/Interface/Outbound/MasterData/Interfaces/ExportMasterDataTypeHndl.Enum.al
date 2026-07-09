namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// This Enum defines the available handlers for exporting master data in the WAIR integration.
/// and resolves the appropriate implementation of the "Export Master Data Handler" interface.
/// </summary>
enum 5241082 "Export Master Data Type Hndl" implements "IExport Master Data Handler"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "IExport Master Data Handler" = BeTerna.Fashion.WAIRConnector."Export Master Data";

    /// <summary>
    /// The default execution of export master data
    /// </summary>
    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = "IExport Master Data Handler" = BeTerna.Fashion.WAIRConnector."Export Master Data";
    }
}