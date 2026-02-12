/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079342 "BET FN Trans Ord Post Rcpt Fct"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// Run xodeunit "TransferOrder-Post Receipt" without commits
    /// </summary>
    /// <param name="TransferHeader">record to be posted.</param>
    procedure CallTransOrdPostReceiptWithSupressedCommit(var TransferHeader: Record "Transfer Header")
    var
        TransferOrderPostReceipt: Codeunit "TransferOrder-Post Receipt";
    begin
        TransferOrderPostReceipt.SetSuppressCommit(true);
        TransferOrderPostReceipt.Run(TransferHeader);
    end;

    /// <summary>
    /// [fn-core] Show error if cronus posting codeunit is used without suppress commit.
    /// </summary>
    /// <param name="SuppressCommit"></param>    
    [Obsolete('#47126 Pending removal - not needed, no references (29.1)', '27.1')]
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSuppressCommitErr: Label 'The transfer order posting codeunit must be called with SuppressCommit set to true.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Suppress Commit" then
            exit;
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

}
