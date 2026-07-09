namespace BeTerna.Fashion.WAIRConnector;

interface "IExport Historic Data Handler"
{
    Access = Public;

    /// <summary>
    /// Sends the historic sales data based on Item Ledger Entries to WAIR. If SplitTransmission is true, the data will be sent in batches according to the chunk size defined in the setup. Otherwise, all data will be sent in one transmission.
    /// </summary>
    /// <param name="SplitTransmission">Indicates whether the data should be sent in batches or in a single transmission.</param>
    procedure ExportSalesILE(SplitTransmission: Boolean)

    /// <summary>
    /// Sends the historic sales data based on SLSRPT to WAIR. If SplitTransmission is true, the data will be sent in batches according to the chunk size defined in the setup. Otherwise, all data will be sent in one transmission.
    /// </summary>
    /// <param name="SplitTransmission">Indicates whether the data should be sent in batches or in a single transmission.</param>
    procedure ExportSalesSLSRPT(SplitTransmission: Boolean)

    /// <summary>
    /// Deletes the historic sales data from WAIR.
    /// </summary>
    procedure DeleteSales()

    /// <summary>
    /// Sends the historic stock mutation data to WAIR. If SplitTransmission is true, the data will be sent in batches according to the chunk size defined in the setup. Otherwise, all data will be sent in one transmission.
    /// </summary>
    /// <param name="SplitTransmission">Indicates whether the data should be sent in batches or in a single transmission.</param>
    procedure ExportStockMutations(SplitTransmission: Boolean)

    /// <summary>
    /// Deletes the historic stock mutation data from WAIR.
    /// </summary>
    procedure DeleteStockMutations()
}