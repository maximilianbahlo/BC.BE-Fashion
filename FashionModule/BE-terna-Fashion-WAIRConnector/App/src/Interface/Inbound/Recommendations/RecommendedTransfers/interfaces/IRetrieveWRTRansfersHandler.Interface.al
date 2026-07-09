namespace BeTerna.Fashion.WAIRConnector;

interface "IRetrieve WR Transfers Handler"
{
    Access = Public;

    /// <summary>
    /// RetrieveWRTransfers retrieves WR transfer data from the WAIR integration.
    /// </summary>
    procedure RetrieveWRTransfers()

    /// <summary>
    /// CheckTransfers performs checks on the WR Transfer Header record before processing.
    /// </summary>
    /// <param name="WRTransferHeader">The WR Transfer Header record to be checked.</param>
    procedure CheckTransfers(var WRTransferHeader: Record "WR Transfer Header")

    /// <summary> 
    ///ProcessTransfers processes the WR Transfer Header record and its related lines, performing necessary actions such as creating restacking documents in BC based on the recommendation from WAIR.
    /// </summary>
    /// <param name="WRTransferHeader">The WR Transfer Header record to be processed.</param>
    procedure ProcessTransfers(var WRTransferHeader: Record "WR Transfer Header")

    /// <summary> 
    ///AbandonTransfers abandons the WR Transfer Header record and its related lines. No processing will be done on an abandoned transfer and it will be marked as such in the UI.
    /// </summary>
    /// <param name="WRTransferHeader">The WR Transfer Header record to be abandoned.</param>
    procedure AbandonTransfers(var WRTransferHeader: Record "WR Transfer Header")
}