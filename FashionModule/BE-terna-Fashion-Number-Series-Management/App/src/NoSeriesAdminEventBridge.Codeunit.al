namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;
using System.Reflection;

codeunit 5594892 "No Series Admin Event Bridge"
{
    Access = Public;

    /// <summary>
    /// Raised when no matching case is found while setting no. series values.
    /// </summary>
    /// <param name="NoSeriesAdministration">The no. series administration record that can be adjusted by subscribers.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnSetNoSeriesNos_OnCaseElse(var NoSeriesAdministration: Record "No. Series Administration")
    begin

    end;

    /// <summary>
    /// Raised before inserting a no. series administration line created from table relation metadata.
    /// </summary>
    /// <param name="TableRelationsMetadata">The table relation metadata used to create the line.</param>
    /// <param name="NoSeriesAdministration">The no. series administration line to be inserted.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCreateNoSeriesAdministrationLine_OnBeforeInsert(TableRelationsMetadata: Record "Table Relations Metadata"; var NoSeriesAdministration: Record "No. Series Administration")
    begin

    end;

    /// <summary>
    /// Raised before inserting a no. series administration blacklist line created from table relation metadata.
    /// </summary>
    /// <param name="TableRelationsMetadata">The table relation metadata used to create the blacklist line.</param>
    /// <param name="NoSeriesAdminBlackList">The blacklist line to be inserted.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCreateNoSeriesAdminBlackListLine_OnBeforeInsert(TableRelationsMetadata: Record "Table Relations Metadata"; var NoSeriesAdminBlackList: Record "No. Series Admin. Black List")
    begin

    end;

    /// <summary>
    /// Raised before exiting page ID resolution to allow overriding the page to open for a record reference.
    /// </summary>
    /// <param name="RecordRef">The record reference for which a page ID is being resolved.</param>
    /// <param name="PageID">The resolved page ID that can be changed by subscribers.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnGetPageID_OnBeforeExit(RecordRef: RecordRef; var PageID: Integer)
    begin

    end;

    /// <summary>
    /// Raised after deriving the starting date from existing data during initialization.
    /// </summary>
    /// <param name="StartingDate">The starting date value that can be adjusted by subscribers.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnFillFieldValuesFromExistingData_OnAfterSetStartingDate(var StartingDate: Date)
    begin

    end;

    /// <summary>
    /// Raised before modifying a no. series administration line filled from existing data.
    /// </summary>
    /// <param name="NoSeriesAdministration">The no. series administration record to be modified.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnFillFieldValuesFromExistingData_OnBeforeModify(var NoSeriesAdministration: Record "No. Series Administration")
    begin

    end;

    /// <summary>
    /// Raised before searching no. series administration lines for create and setup update processing.
    /// </summary>
    /// <param name="NoSeriesAdministration">The filter record used for the upcoming find set operation.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCreateNoSeriesAndUpdateSetups_OnBeforeFindSet(var NoSeriesAdministration: Record "No. Series Administration")
    begin

    end;

    /// <summary>
    /// Raised before inserting a no. series record while creating no. series and updating setups.
    /// </summary>
    /// <param name="NoSeriesAdministration">The source no. series administration line.</param>
    /// <param name="NoSeries">The no. series record to be inserted.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeries(NoSeriesAdministration: Record "No. Series Administration"; var NoSeries: Record "No. Series")
    begin

    end;

    /// <summary>
    /// Raised before inserting a no. series line while creating no. series and updating setups.
    /// </summary>
    /// <param name="NoSeriesAdministration">The source no. series administration line.</param>
    /// <param name="NoSeriesLine">The no. series line record to be inserted.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeriesLine(NoSeriesAdministration: Record "No. Series Administration"; var NoSeriesLine: Record "No. Series Line")
    begin

    end;

    /// <summary>
    /// Raised before modifying a no. series administration line after create and setup update processing.
    /// </summary>
    /// <param name="NoSeriesAdministration">The no. series administration record to be modified.</param>
    [IntegrationEvent(false, false)]
    internal procedure OnCreateNoSeriesAndUpdateSetups_OnBeforeModify(NoSeriesAdministration: Record "No. Series Administration")
    begin

    end;

}
