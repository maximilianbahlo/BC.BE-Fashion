namespace BeTerna.Fashion.WAIRConnector;

interface "IRetrieve WR Stock Targets Handler"
{
    Access = Public;

    /// <summary>
    /// RetrieveStockTargets retrieves stock target data from the WAIR integration.
    /// </summary>
    procedure RetrieveStockTargets()

    /// <summary>
    /// CheckStockTarget performs checks on the WR Stock Target Header record before processing.
    /// </summary>
    /// <param name="WRStockTargetHeader">The WR Stock Target Header record to be checked.</param>
    procedure CheckStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")

    /// <summary> 
    ///ProcessStockTarget processes the WR Stock Target Header record and its related lines, performing necessary actions such as creating keep in stock quantities in BC based on the recommendation from WAIR.
    /// </summary>
    /// <param name="WRStockTargetHeader">The WR Stock Target Header record to be processed.</param>
    procedure ProcessStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")

    /// <summary> 
    ///AbandonStockTarget abandons the WR Stock Target Header record, marking it as no longer valid for processing.
    /// </summary>
    /// <param name="WRStockTargetHeader">The WR Stock Target Header record to be abandoned.</param>
    procedure AbandonStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")
}