/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079340 "BET FN Trans Ord Post Shpt Fct"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// Run Codeunit "TransferOrder-Post Shipment" without commits
    /// </summary>
    /// <param name="TransferHeader">record to be posted.</param>
    procedure CallTransOrdPostShipmentWithSupressedCommit(var TransferHeader: Record "Transfer Header")
    var
        TransferOrderPostShipment: Codeunit "TransferOrder-Post Shipment";
    begin
        TransferOrderPostShipment.Run(TransferHeader);
    end;

    /// <summary>
    /// SetSupressCommitTransferShipment.
    /// </summary>
    /// <param name="TransferOrderPostShipment">VAR Codeunit "TransferOrder-Post Shipment".</param>
    [Obsolete('#33964: SuppressCommit is now handled via an event.', '25.0')]
    procedure SetSupressCommitTransferShipment(var TransferOrderPostShipment: Codeunit "TransferOrder-Post Shipment")
    begin
        TransferOrderPostShipment.SetSuppressCommit(true);
    end;

    /// <summary>
    /// [fn-core] Show error if cronus posting codeunit is used without suppress commit.
    /// </summary>
    /// <param name="SuppressCommit"></param>
    [Obsolete('#33964: suppressed commit is now handled via an event. The procedure will be removed.', '25.0')]
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSuppressCommitErr: Label 'The transfer order posting codeunit must be called with SuppressCommit set to true.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Suppress Commit" then
            exit;
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

    /// <summary>
    /// Direct transfer must not be booked via COD 5704/5705 if it is to be booked via FN functionality
    /// Instead, Codeunit "TransferOrder-Without Transfer" must be used
    /// </summary>
    /// <param name="TransferHeader">record to be posted.</param>
    procedure CheckDirectTransferWithFN(TransferHeader: Record "Transfer Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        DirectTransferErr: Label 'Direct Transfer must be posted using COD "TransferOrder-Without Transfer".';
    begin
        if not TransferHeader."Direct Transfer" then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Post direct Transfer with FN" then
            Error(DirectTransferErr);
    end;

}
