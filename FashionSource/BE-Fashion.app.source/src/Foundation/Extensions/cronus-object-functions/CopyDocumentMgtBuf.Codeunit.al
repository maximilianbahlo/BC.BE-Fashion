namespace BeTerna.Fashion.Foundation;

codeunit 5407662 "Copy Document Mgt. Buf"
{
    Access = Internal;
    SingleInstance = true;

    var
        CancelReturnReason: Code[10];
        CancelLocation: Code[10];
        IsCopyDocCancellingActive: Boolean;

    /// <summary>
    /// Sets the properties for copy document cancelling.
    /// </summary>
    /// <param name = "CancellingReturnReason">The return reason for cancelling the document.</param>
    /// <param name = "CancellingLocation">The location to be used for cancelling the document.</param>
    procedure SetCopyDocCancellingProperties(CancellingReturnReason: Code[10]; CancellingLocation: Code[10])
    begin
        CancelReturnReason := CancellingReturnReason;
        CancelLocation := CancellingLocation;
        IsCopyDocCancellingActive := true;
    end;

    /// <summary>
    /// Checks if the document is being cancelled.
    /// </summary>
    /// <returns>True if the document is being cancelled, otherwise false.</returns>
    procedure GetIsCopyDocCancelling(): Boolean
    begin
        exit(IsCopyDocCancellingActive);
    end;

    /// <summary>
    /// Gets the return reason for cancelling the invoice.
    /// </summary>
    /// <returns>The return reason code for cancelling the invoice.</returns>
    procedure GetCancellingReturnReason(): Code[10]
    begin
        exit(CancelReturnReason);
    end;

    /// <summary>
    /// Gets the location to be used for cancelling the document.
    /// </summary>
    /// <returns>The location code to be used for cancelling the document.</returns>
    procedure GetCancellingLocation(): Code[10]
    begin
        exit(CancelLocation);
    end;

    /// <summary>
    /// Resets the properties related to document cancelling, including the flag, return reason, and location.
    /// </summary>
    procedure ClearCopyDocCancelling()
    begin
        IsCopyDocCancellingActive := false;
        CancelLocation := '';
        CancelReturnReason := '';
    end;
}