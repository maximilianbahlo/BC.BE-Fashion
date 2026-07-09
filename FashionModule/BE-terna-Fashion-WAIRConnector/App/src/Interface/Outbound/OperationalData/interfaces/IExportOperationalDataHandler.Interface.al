namespace BeTerna.Fashion.WAIRConnector;

interface "IExport Operational Data Handler"
{
    Access = Public;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="FullLoad"></param>
    procedure ExportTransfers(FullLoad: Boolean)

    /// <summary>
    /// 
    /// </summary>
    /// <param name="FullLoad"></param>
    procedure ExportPurchase(FullLoad: Boolean)

    /// <summary>
    /// 
    /// </summary>
    procedure ExportStocks()
}