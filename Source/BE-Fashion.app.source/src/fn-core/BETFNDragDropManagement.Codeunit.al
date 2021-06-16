#if ONPREM
/// <summary>
/// This codeunit handles the Drag and Drop file transfer between Business Central and the control add-in.
/// </summary>
codeunit 5079266 "BET FN DragDrop Management"
{
    Access = Internal;

    trigger OnRun()
    begin

    end;

    var
        DataString: TextBuilder;
        CurrentFileName: Text;
        FileDropInProgress: Boolean;

    /// <summary>
    /// Initializes the file drop progress.
    /// </summary>
    /// <param name="FileName">The name of the file.</param>
    procedure InitializeTransfer(FileName: Text)
    begin
        DataString.Clear();
        FileDropInProgress := true;
        CurrentFileName := FileName;
    end;

    /// <summary>
    /// Transfers the file to Business Central.
    /// </summary>
    /// <param name="Data">The data of the file.</param>
    procedure Transfer(Data: Text)
    begin
        if StrPos(Data, 'data:') <> 0 then
            Data := CopyStr(Data, StrPos(Data, ',') + 1);

        DataString.Append(Data);
    end;

    /// <summary>
    /// Handles saving of the file.
    /// </summary>
    /// <param name="BETFNDragDropArea">The DragDrop area to use.</param>
    /// <param name="RecRec">The record reference of the source document.</param>
    procedure FinalizeTransfer(BETFNDragDropArea: Enum "BET FN DragDrop Area"; RecRef: RecordRef)
    var
        BETFNDragDrop: Interface "BET ADD DragDrop";
    begin
        BETFNDragDrop := BETFNDragDropArea;
        BETFNDragDrop.FinalizeTransfer(RecRef, GetData(), GetCurrentFileName());
        FileDropInProgress := false;
    end;

    /// <summary>
    /// Gets the name of the current file to be transferred.
    /// </summary>
    /// <returns>The name of the file to be transferred.</returns>
    procedure GetCurrentFileName(): Text
    begin
        exit(CurrentFileName);
    end;

    /// <summary>
    /// Gets the data of the current file.
    /// </summary>
    /// <returns>The data of the file.</returns>
    procedure GetData(): Text
    begin
        exit(DataString.ToText());
    end;
}
#endif