namespace BeTerna.Fashion.NoSeriesManagement;

using System.Environment;
using System.Reflection;

codeunit 5594894 "No Series Admin Metadata Mgt"
{
    Access = Internal;
    Permissions =
        tabledata AllObjWithCaption = R,
        tabledata Field = R,
        tabledata "No. Series Admin. Black List" = R,
        tabledata "Table Metadata" = R;

    /// <summary>
    /// Checks whether a matching blacklist entry exists for company, table, and field.
    /// </summary>
    /// <param name="CompanyName">Company name to check.</param>
    /// <param name="TableNo">Table number of the setup table.</param>
    /// <param name="FieldNo">Field number of the no. series field.</param>
    /// <returns>True if a matching blacklist entry exists; otherwise, false.</returns>
    internal procedure CheckIfBlacklistEntryExists(CompanyName: Text[50]; TableNo: Integer; FieldNo: Integer): Boolean
    var
        NoSeriesAdminBlackList: Record "No. Series Admin. Black List";
    begin
        NoSeriesAdminBlackList.SetLoadFields("Company Name", "Table No.", "Field No.");
        exit(NoSeriesAdminBlackList.Get(CompanyName, TableNo, FieldNo));
    end;

    /// <summary>
    /// Checks whether the specified table does not exist in the object catalog.
    /// </summary>
    /// <param name="TableNo">Table number to check.</param>
    /// <returns>True if the table is unknown; otherwise, false.</returns>
    internal procedure CheckIfTableIsUnknown(TableNo: Integer): Boolean
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        AllObjWithCaption.SetLoadFields("Object Type");
        if not AllObjWithCaption.Get(AllObjWithCaption."Object Type"::Table, TableNo) then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Checks whether the specified table is missing or marked as removed.
    /// </summary>
    /// <param name="TableNo">Table number to check.</param>
    /// <returns>True if the table is missing or marked as Removed; otherwise, false.</returns>
    internal procedure CheckIfTableIsRemoved(TableNo: Integer): Boolean
    var
        TableMetadata: Record "Table Metadata";
    begin
        TableMetadata.SetLoadFields(ObsoleteState);
        if not TableMetadata.Get(TableNo) then
            exit(true);

        if TableMetadata.ObsoleteState = TableMetadata.ObsoleteState::Removed then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Opens the setup record in the target company and indicates whether a record exists.
    /// </summary>
    /// <param name="TableNo">Table number of the setup record.</param>
    /// <param name="CompanyName">Name of the company where the record is searched.</param>
    /// <param name="RecordRef">Output parameter containing the opened record reference.</param>
    /// <returns>True if a setup record was found; otherwise, false.</returns>
    internal procedure CheckIfSetupIsFound(TableNo: Integer; CompanyName: Text[50]; var RecordRef: RecordRef): Boolean
    begin
        Clear(RecordRef);
        RecordRef.Open(TableNo);
        RecordRef.ChangeCompany(CompanyName);
        exit(RecordRef.FindFirst());
    end;

    /// <summary>
    /// Checks whether the specified field does not exist in the table.
    /// </summary>
    /// <param name="TableNo">Table number of the field to check.</param>
    /// <param name="FieldNo">Field number to check.</param>
    /// <returns>True if the field is unknown; otherwise, false.</returns>
    internal procedure CheckIfFieldIsUnknown(TableNo: Integer; FieldNo: Integer): Boolean
    var
        Field: Record Field;
    begin
        Field.SetLoadFields(TableNo, "No.");
        if not Field.Get(TableNo, FieldNo) then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Checks whether the specified field is missing or marked as removed.
    /// </summary>
    /// <param name="TableNo">Table number of the field to check.</param>
    /// <param name="FieldNo">Field number to check.</param>
    /// <returns>True if the field is missing or marked as Removed; otherwise, false.</returns>
    internal procedure CheckIfFieldIsRemoved(TableNo: Integer; FieldNo: Integer): Boolean
    var
        Field: Record Field;
    begin
        Field.SetLoadFields(ObsoleteState);
        if not Field.Get(TableNo, FieldNo) then
            exit(true);

        if Field.ObsoleteState = Field.ObsoleteState::Removed then
            exit(true);

        exit(false);
    end;
}