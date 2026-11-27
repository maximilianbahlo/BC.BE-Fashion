namespace BeTerna.Fashion.Commission;

/// <summary>
/// Provides shared record-not-found errors for commission operations.
/// </summary>
codeunit 5595067 CommissionErrorHelper
{
    Access = Public;
    InherentPermissions = X;
    InherentEntitlements = X;

    /// <summary>
    /// Throws an error when a record with one key value is not found.
    /// </summary>
    /// <param name="TableCaption">The caption of the table.</param>
    /// <param name="KeyValue">The requested key value.</param>
    procedure ThrowErrorRecordNotFound(TableCaption: Text; KeyValue: Variant)
    begin
        ThrowRecordNotFoundError(StrSubstNo(RecordNotFoundErr, KeyValue, TableCaption));
    end;

    /// <summary>
    /// Throws an error when a record with two key values is not found.
    /// </summary>
    /// <param name="TableCaption">The caption of the table.</param>
    /// <param name="KeyValue1">The first requested key value.</param>
    /// <param name="KeyValue2">The second requested key value.</param>
    procedure ThrowErrorRecordNotFound(TableCaption: Text; KeyValue1: Variant; KeyValue2: Variant)
    begin
        ThrowRecordNotFoundError(StrSubstNo(RecordWithTwoKeysNotFoundErr, KeyValue1, KeyValue2, TableCaption));
    end;

    local procedure ThrowRecordNotFoundError(ErrorMessage: Text)
    var
        ErrorInfo: ErrorInfo;
        ErrorType: ErrorType;
    begin
        ErrorInfo.Title(RecordNotFoundTitleLbl);
        ErrorInfo.Message(ErrorMessage);
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    var
        RecordNotFoundTitleLbl: Label 'Record Not Found';
        RecordNotFoundErr: Label 'Record %1 not found in table %2.', Comment = '%1 = KeyValue, %2 = TableCaption';
        RecordWithTwoKeysNotFoundErr: Label 'Record %1-%2 not found in table %3.', Comment = '%1 = KeyValue1, %2 = KeyValue2, %3 = TableCaption';
}