/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079342 "BET FN Trans Ord Post Rcpt Fct"
{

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
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        NoSuppressCommitErr: Label 'The transfer order posting codeunit must be called with SuppressCommit set to true.';
    begin
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

}
