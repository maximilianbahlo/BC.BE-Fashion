namespace BeTerna.Fashion.WAIRConnector;

interface "IRetrieve WR ReplActStats Hndl"
{
    Access = Public;

    /// <summary>
    /// RetrieveActivationStatus retrieves updates to the activation status from the WAIR integration.
    /// </summary>
    procedure RetrieveActivationStatus()

    /// <summary>
    /// CheckActivationStatus performs checks on the WR Repl. Status Update Hdr record before processing.
    /// </summary>
    /// <param name="WRReplStatusUpdateHdr">The WR Repl. Status Update Hdr record to be checked.</param>
    procedure CheckActivationStatus(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")

    /// <summary>
    /// ProcessActivationStatus processes the WR Repl. Status Update Hdr record, performing necessary
    /// actions such as creating keep in stock quantities in BC based on the activation in and from WAIR.
    /// </summary>
    /// <param name="TempWRReplStatusUpdateHdr">The temporary WR Repl. Status Update Hdr record to be processed.</param>
    procedure ProcessActivationStatus(var TempWRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr" temporary)

    /// <summary> 
    /// AbandonActivationStatus abandons the WR Repl. Status Update Hdr record, marking it as no longer valid for processing.
    /// </summary>
    /// <param name="WRReplStatusUpdateHdr">The WR Repl. Status Update Hdr record to be abandoned.</param>
    procedure AbandonActivationStatus(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
}