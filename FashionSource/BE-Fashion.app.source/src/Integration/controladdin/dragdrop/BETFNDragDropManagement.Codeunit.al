/// <summary>
/// This codeunit handles the Drag and Drop file transfer between Business Central and the control add-in.
/// </summary>
codeunit 5079266 "BET FN DragDrop Management"
{
    Access = Internal;


    var
        CurrentFileName: Text;
        DataString: TextBuilder;

    /// <summary>
    /// Initializes the file drop progress.
    /// </summary>
    /// <param name="FileName">The name of the file.</param>
    procedure InitializeTransfer(FileName: Text)
    begin
        DataString.Clear();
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
    /// <param name="RecRef">The record reference of the source document.</param>
    procedure FinalizeTransfer(BETFNDragDropArea: Enum "BET FN DragDrop Area"; RecRef: RecordRef)
    var
        BETFNDragDrop: Interface "BET ADD DragDrop";
    begin
        BETFNDragDrop := BETFNDragDropArea;
        BETFNDragDrop.FinalizeTransfer(RecRef, GetData(), GetCurrentFileName());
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

    /// <summary>
    /// Prepares the selected files for multi-upload by parsing the JSON metadata received from the control add-in and extracting the file IDs 
    /// of the files that are within the allowed size limit. The file IDs are then returned as a JSON array string to be used for uploading the files in chunks.
    /// </summary>
    /// <param name="JsonMeta">The JSON metadata of the selected files.</param>
    /// <param name="NoOfFilesSelected">Number of files selected for upload</param>
    /// <returns>The JSON array string of file IDs to be uploaded.</returns>
    procedure PrepareSelectedFilesForMultiUpload(JsonMeta: Text; var NoOfFilesSelected: Integer) toUploadTxt: Text
    var
        Notification: Notification;
        FileTooBigMsg: Label 'At least one file exceeds the size of 50MB, this could lead to the file not being uploaded successfully.';
        arr: JsonArray;
        tok: JsonToken;
        obj: JsonObject;
        id: JsonToken;
        name: JsonToken;
        mime: JsonToken;
        size: JsonToken;
        toUpload: JsonArray;
        i: Integer;
    begin
        if JsonMeta = '' then
            exit;

        if not arr.ReadFrom(JsonMeta) then
            exit;

        for i := 0 to arr.Count() - 1 do begin
            arr.Get(i, tok);
            if not tok.IsObject() then
                continue;
            obj := tok.AsObject();
            if not obj.Get('id', id) then
                continue;
            if not obj.Get('name', name) then
                continue;
            if not obj.Get('mime', mime) then
                continue;
            if not obj.Get('size', size) then
                continue;

            toUpload.Add(id.AsValue().AsText());
            if (size.AsValue().AsBigInteger() > 0) and (size.AsValue().AsBigInteger() > 50 * 1024 * 1024) then begin
                Notification.Message(FileTooBigMsg);
                Notification.Send();
            end;
        end;

        NoOfFilesSelected := toUpload.Count();
        if NoOfFilesSelected = 0 then
            exit;

        toUpload.WriteTo(toUploadTxt);
    end;

    /// <summary>
    /// Initializes a new entry in the dictionary for a file to be uploaded in multiple chunks.
    /// </summary>
    /// <param name="FileId">The Id of the file to initialize for multi-upload.</param>
    /// <returns>The dictionary of FileId together with a TextBuilder that later gets the Base64 data appended.</returns>
    [Obsolete('#48908. Pending removal - Refactored MultiUpload (will be removed in [30.0])', '28.0')]
    procedure InitMultiUploadFile(FileId: Text) Base64ById: Dictionary of [Text, TextBuilder]
    var
        TextBuilder: TextBuilder;
    begin
        if Base64ById.ContainsKey(FileId) then
            Base64ById.Remove(FileId);
        Base64ById.Add(FileId, TextBuilder);
    end;

    /// <summary>
    /// Processes the uploaded file chunk by chunk.
    /// </summary>
    /// <param name="FileId">The Id of the file being uploaded.</param>
    /// <param name="ChunkBase64">The Base64 encoded chunk of the file.</param>
    /// <param name="Base64ById">The dictionary storing the accumulated Base64 data for each file Id.</param>
    [Obsolete('#48908. Pending removal - Refactored MultiUpload (will be removed in [30.0])', '28.0')]
    procedure ProcessMultiUploadChunk(FileId: Text; ChunkBase64: Text; var Base64ById: Dictionary of [Text, TextBuilder])
    var
        TextBuilder: TextBuilder;
    begin
        if Base64ById.ContainsKey(FileId) then begin
            Base64ById.Get(FileId, TextBuilder);
            TextBuilder.Append(ChunkBase64);
            Base64ById.Set(FileId, TextBuilder);
        end;
    end;

    /// <summary>
    /// Finalizes the multi-upload process for a file by converting the accumulated Base64 data to a blob.
    /// </summary>
    /// <param name="FileId">The Id of the file to finalize the multi-upload for.</param>
    /// <param name="Base64ById">The dictionary storing the accumulated Base64 data for each file Id.</param>
    /// <param name="TempBlob">The temporary blob codeunit to store the decoded file data.</param>
    internal procedure FinalizeMultiUploadFile(FileId: Text; var Base64ById: Dictionary of [Text, TextBuilder]; var TempBlob: Codeunit "Temp Blob")
    var
        Base64Convert: Codeunit "Base64 Convert";
        TextBuilder: TextBuilder;
        Text: Text;
        OutS: OutStream;
    begin
        if not Base64ById.ContainsKey(FileId) then
            exit;

        Base64ById.Get(FileId, TextBuilder);
        Text := TextBuilder.ToText();
        Base64ById.Remove(FileId);

        TempBlob.CreateOutStream(OutS);
        Base64Convert.FromBase64(Text, OutS);
    end;
}