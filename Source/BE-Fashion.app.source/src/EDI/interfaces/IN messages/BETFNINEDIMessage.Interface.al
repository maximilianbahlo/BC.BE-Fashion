interface "BET FN IN EDI Message"
{
    Access = Public;

    /// <summary>
    /// Imports an EDI CSV file
    /// </summary>
    /// <param name="FileName">The filename of the file to import. The source is configured in the EDI setup.</param>
    /// <param name="HideDialog">true if no progess dialog should be used, false otherwise</param>
    procedure Import(FileName: Text; HideDialog: Boolean)

    /// <summary>
    /// Checks one or more imported EDI records.
    /// </summary>
    /// <param name="RecordVariant">provides the filters of all records to check</param>
    /// <param name="HideDialog">true if no progess dialog should be used, false otherwise</param>
    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)

    /// <summary>
    /// Processes one or more imported EDI records.
    /// </summary>
    /// <param name="RecordVariant">provides the filters of all records to process</param>
    /// <param name="IgnoreErrorLines">true if error lines should be ignored, false otherwise (can be ignored by implementations)</param>
    /// <param name="AutomaticFileImport">true indicates, that the call comes from the automatic file import</param>
    /// <param name="HideDialog">true if no progess dialog should be used, false otherwise</param>
    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)

    /// <summary>
    /// Archives one or more imported EDI records. The function will not archive any record, if a single record cannot be archived. In this case
    /// the function returns the first record that can not be archived in the var parameter.
    /// </summary>
    /// <param name="RecordVariant">provides the filters of all records to archive</param>
    /// <param name="HideDialog">true if no progess dialog should be used, false otherwise</param>
    /// <returns>true if the all the records were archived, false otherwise</returns>
    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
}