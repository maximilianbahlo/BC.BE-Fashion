namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// Import Mgt. provides factory methods for resolving import handler implementations.
/// </summary>
codeunit 5241097 "Import Mgt."
{
    Access = Internal;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r;

    /// <summary>
    /// ImportStockTargetsFactory resolves the stock target import handler based on setup.
    /// </summary>
    /// <param name="RetrieveWRStockTargets">Output parameter that returns the resolved stock target import handler implementation.</param>
    internal procedure ImportStockTargetsFactory(var RetrieveWRStockTargets: Interface "IRetrieve WR Stock Targets Handler")
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
    begin
        FashionWAIRSetup.SetLoadFields("Stock Target Import Impl.");
        GetSetup(FashionWAIRSetup);
        RetrieveWRStockTargets := FashionWAIRSetup."Stock Target Import Impl.";
    end;

    /// <summary>
    /// ImportTransfersFactory resolves the transfer import handler based on setup.
    /// </summary>
    /// <param name="RetrieveWRTransfers">Output parameter that returns the resolved transfer import handler implementation.</param>
    internal procedure ImportTransfersFactory(var RetrieveWRTransfers: Interface "IRetrieve WR Transfers Handler")
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
    begin
        FashionWAIRSetup.SetLoadFields("Transfer Import Impl.");
        GetSetup(FashionWAIRSetup);
        RetrieveWRTransfers := FashionWAIRSetup."Transfer Import Impl.";
    end;

    /// <summary>
    /// ImportReplStatusUpdateFactory resolves the replenishment status update import handler based on setup.
    /// </summary>
    /// <param name="RetrieveWRReplStatusUpdate">Output parameter that returns the resolved replenishment status update import handler implementation.</param>
    internal procedure ImportReplStatusUpdateFactory(var RetrieveWRReplStatusUpdate: Interface "IRetrieve WR ReplActStats Hndl")
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
    begin
        FashionWAIRSetup.SetLoadFields("Repl. Status Update Impl.");
        GetSetup(FashionWAIRSetup);
        RetrieveWRReplStatusUpdate := FashionWAIRSetup."Repl. Status Update Impl.";
    end;

    local procedure GetSetup(var FashionWAIRSetup: Record "Fashion-WAIR Setup")
    var
        SetupMissingErr: Label 'Fashion-WAIR Connector not set up. Please run the setup wizard first.';
    begin
        if not FashionWAIRSetup.Get() then
            Error(SetupMissingErr);
    end;

}