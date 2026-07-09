namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;

codeunit 5594891 "No Series Admin Management"
{
    Access = Public;

    /// <summary>
    /// Calculates and sets starting, ending, and warning numbers based on the configured prefix sequence.
    /// </summary>
    /// <param name="NoSeriesAdministration">No. series administration record to update.</param>
    procedure SetNoSeriesNos(var NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeriesAdminNosBuilder: Codeunit "No Series Admin Nos Builder";
    begin
        NoSeriesAdminNosBuilder.SetNoSeriesNos(NoSeriesAdministration);
    end;

    /// <summary>
    /// Initializes no. series administration lines for selected companies while respecting blacklist and existing records.
    /// </summary>
    /// <param name="AskQuestion">Specifies whether to ask for confirmation before initialization.</param>
    /// <param name="DeleteExisting">Specifies whether existing administration lines are deleted first.</param>
    procedure NewInitializationNoSeriesAdministrationLines(AskQuestion: Boolean; DeleteExisting: Boolean)
    var
        NoSeriesAdminInitialization: Codeunit "No Series Admin Initialization";
    begin
        NoSeriesAdminInitialization.NewInitializationNoSeriesAdministrationLines(AskQuestion, DeleteExisting);
    end;

    /// <summary>
    /// Recreates the no. series administration blacklist for selected companies.
    /// </summary>
    /// <param name="AskQuestion">Specifies whether to ask for confirmation before recreating the blacklist.</param>
    procedure NewInitializationNoSeriesAdministrationBlackList(AskQuestion: Boolean)
    var
        NoSeriesAdminInitialization: Codeunit "No Series Admin Initialization";
    begin
        NoSeriesAdminInitialization.NewInitializationNoSeriesAdministrationBlackList(AskQuestion);
    end;

    /// <summary>
    /// Populates existing administration lines with values from existing no. series data.
    /// </summary>
    /// <param name="AskQuestion">Specifies whether to ask for confirmation before overwriting existing values.</param>
    procedure InitializationNoSeriesAdministrationLinesWithExistingData(AskQuestion: Boolean)
    var
        NoSeriesAdminInitialization: Codeunit "No Series Admin Initialization";
    begin
        NoSeriesAdminInitialization.InitializationNoSeriesAdministrationLinesWithExistingData(AskQuestion);
    end;

    /// <summary>
    /// Sets the "To Process" field for the currently selected administration lines.
    /// </summary>
    /// <param name="NoSeriesAdministration">Selection of administration lines to update.</param>
    /// <param name="ToProcess">New value for the "To Process" field.</param>
    procedure SetToProcess(var NoSeriesAdministration: Record "No. Series Administration"; ToProcess: Boolean)
    var
        NoSeriesAdminActions: Codeunit "No Series Admin Actions";
    begin
        NoSeriesAdminActions.SetToProcess(NoSeriesAdministration, ToProcess);
    end;

    /// <summary>
    /// Sets the processing status and updates user, date, and time stamps when required.
    /// </summary>
    /// <param name="NoSeriesAdministration">Selection of administration lines to update.</param>
    /// <param name="Processed">New value for the "Processed" field.</param>
    procedure SetProcessed(var NoSeriesAdministration: Record "No. Series Administration"; Processed: Boolean)
    var
        NoSeriesAdminActions: Codeunit "No Series Admin Actions";
    begin
        NoSeriesAdminActions.SetProcessed(NoSeriesAdministration, Processed);
    end;

    /// <summary>
    /// Copies all administration lines from one source company to selected target companies.
    /// </summary>
    procedure CopyLinesFromOneCompanyToOtherCompanies()
    var
        NoSeriesAdminActions: Codeunit "No Series Admin Actions";
    begin
        NoSeriesAdminActions.CopyLinesFromOneCompanyToOtherCompanies();
    end;

    /// <summary>
    /// Opens the related setup record and optionally initializes it if it does not exist.
    /// </summary>
    /// <param name="NoSeriesAdministration">Administration line containing target company, table, and field reference.</param>
    procedure OpenSetup(NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeriesAdminActions: Codeunit "No Series Admin Actions";
    begin
        NoSeriesAdminActions.OpenSetup(NoSeriesAdministration);
    end;

    /// <summary>
    /// Creates no. series and no. series lines from marked entries and updates referenced setup fields.
    /// </summary>
    /// <param name="AskQuestion_P">Specifies whether to ask for confirmation before execution.</param>
    /// <param name="DeleteExistingNoSerieLines">Specifies whether existing no. series lines are deleted before recreation.</param>
    procedure CreateNoSeriesAndUpdateSetups(AskQuestion_P: Boolean; DeleteExistingNoSerieLines: Boolean)
    var
        NoSeriesAdminProcessing: Codeunit "No Series Admin Processing";
    begin
        NoSeriesAdminProcessing.CreateNoSeriesAndUpdateSetups(AskQuestion_P, DeleteExistingNoSerieLines);
    end;

}
