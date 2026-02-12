/// <summary>
/// [feature-management]
/// Interface_"defines methods for feature data update task management."
/// </summary>
interface "BET FN Feature Data Update"
{
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

#pragma warning disable AL0432
    /// <summary>
    /// Searches the database for data that must be updated before the feature can be enabled. 
    /// </summary>
    /// <returns>true if there is data to update</returns>
    procedure IsDataUpdateRequired(): Boolean;

    /// <summary>
    /// Opens the page showing the list of tables with counted records that require update.
    /// </summary>
    procedure ReviewData();

    /// <summary>
    /// Runs the process that updates data for the feature.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">the feature update status record</param>
    procedure UpdateData(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts");

    /// <summary>
    /// Method is called after the update is complete, e.g. to complete the setup for the feature.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">the feature update status record</param>
    procedure AfterUpdate(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts");

    /// <summary>
    /// Retruns the detailed description of the data update required for the feature.
    /// It is shown of the "Schedule Feature Data Update" page to explain the user what is going to happen.
    /// </summary>
    /// <returns>The process description</returns>
    procedure GetTaskDescription() TaskDescription: Text;
#pragma warning restore AL0432
}