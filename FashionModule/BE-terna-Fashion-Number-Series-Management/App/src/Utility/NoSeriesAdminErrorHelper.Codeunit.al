namespace BeTerna.Fashion.NoSeriesManagement;

codeunit 5594893 "No Series Admin Error Helper"
{
    Access = Internal;

    internal procedure ThrowRecordNotFound(TableCaption: Text; KeyText: Text)
    var
        MissingRecordErrorInfo: ErrorInfo;
        MissingRecordTitleErr: Label 'Record Not Found';
        MissingRecordErr: Label 'A required %1 record could not be found.', Comment = '%1 is the table caption of the record that could not be found.';
        MissingRecordDetailedErr: Label 'The required %1 record with key %2 could not be found while building the lookup data.', Comment = '%1 is the table caption and %2 is the key text of the record that could not be found.';
    begin
        MissingRecordErrorInfo.Title(MissingRecordTitleErr);
        MissingRecordErrorInfo.Message(StrSubstNo(MissingRecordErr, TableCaption));
        MissingRecordErrorInfo.DetailedMessage(StrSubstNo(MissingRecordDetailedErr, TableCaption, KeyText));
        MissingRecordErrorInfo.DataClassification(DataClassification::SystemMetadata);
        Error(MissingRecordErrorInfo);
    end;
}