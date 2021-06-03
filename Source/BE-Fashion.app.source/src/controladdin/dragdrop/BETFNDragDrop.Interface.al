/// <summary>
/// Defines the procedures to be implemented for every DragDrop area.
/// </summary>
interface "BET FN DragDrop"
{
    /// <summary>
    /// Finalizes the DragDrop file transfer and stores the data.
    /// </summary>
    /// <param name="Data">The data of the file.</param>
    /// <param name="FileName">The name of the file.</param>
    procedure FinalizeTransfer(Data: Text; FileName: Text);
}