/// <summary>
/// Defines process logic and UI behavior for the Universal Scan page.
/// </summary>
interface BETFNScanProcessDefinition
{
    Access = Public;
    /// <summary>
    /// Handles scan or confirm processing for the current process.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used during processing.</param>
    /// <param name="ScanValue">Scanned input value to process.</param>
    /// <param name="ErrorText">Error message returned when processing fails.</param>
    /// <returns>True if processing succeeds; otherwise false.</returns>
    procedure Process(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; ScanValue: Text; var ErrorText: Text): Boolean;

    /// <summary>
    /// Returns the current button caption.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used to determine the caption.</param>
    /// <returns>Caption text for the process button.</returns>
    procedure GetButtonCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text;

    /// <summary>
    /// Returns whether the button is visible.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used to determine visibility.</param>
    /// <returns>True if the button should be visible; otherwise false.</returns>
    procedure IsButtonRelevant(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean;

    /// <summary>
    /// Returns the current scan field caption.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used to determine the caption.</param>
    /// <returns>Caption text for the scan field.</returns>
    procedure GetScanFieldCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text;

    /// <summary>
    /// Returns whether a page field is visible for this process.
    /// </summary>
    /// <param name="FieldNo">Page field number to evaluate.</param>
    /// <returns>True if the field should be visible; otherwise false.</returns>
    procedure IsFieldRelevant(FieldNo: Integer): Boolean;

    /// <summary>
    /// Returns whether a display field slot is visible.
    /// </summary>
    /// <param name="SlotNo">Display field slot number to evaluate.</param>
    /// <returns>True if the display slot should be visible; otherwise false.</returns>
    procedure IsDisplayFieldRelevant(SlotNo: Integer): Boolean;

    /// <summary>
    /// Returns the caption for a display field slot.
    /// </summary>
    /// <param name="SlotNo">Display field slot number.</param>
    /// <returns>Caption text for the display field slot.</returns>
    procedure GetDisplayFieldCaption(SlotNo: Integer): Text;

    /// <summary>
    /// Returns the formatted value for a display field slot.
    /// </summary>
    /// <param name="SlotNo">Display field slot number.</param>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used to build the display value.</param>
    /// <returns>Formatted value text for the display field slot.</returns>
    procedure GetDisplayFieldValue(SlotNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text;

    /// <summary>
    /// Returns whether an action is visible.
    /// </summary>
    /// <param name="ActionNo">Action slot number to evaluate.</param>
    /// <returns>True if the action should be visible; otherwise false.</returns>
    procedure IsActionRelevant(ActionNo: Integer): Boolean;

    /// <summary>
    /// Executes process-specific logic for an action.
    /// </summary>
    /// <param name="ActionNo">Action slot number to execute.</param>
    /// <param name="TempBETFNMDEProcess">Temporary MDE process state used during action execution.</param>
    procedure ExecuteAction(ActionNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary);
}
