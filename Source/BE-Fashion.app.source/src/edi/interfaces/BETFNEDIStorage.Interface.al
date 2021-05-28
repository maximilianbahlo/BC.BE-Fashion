#if ONPREM
/// <summary>
/// Provides EDI storage implementation details.
/// 
/// Modules: [edi]
/// </summary>
interface "BET FN EDI Storage"
{
    /// <summary>
    /// Downloads the given file.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>true if successful, false otherwise.</returns>
    procedure DownloadFile(FilePath: Text[250]): Boolean;

    /// <summary>
    /// Checks if a given file path exists.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure FileExists(FilePath: Text[250]): Boolean;

    /// <summary>
    /// Lists the contents of a directory.
    /// </summary>
    /// <param name="Path">The path to the directory.</param>
    /// <returns>The contents of the directory.</returns>
    procedure ReadDirectory(Path: Text[250]): List of [Text];

    /// <summary>
    /// Reads a file from a specified path.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>The file content</returns>
    procedure ReadFile(FilePath: Text[250]): List of [Text];

    /// <summary>
    /// Writes content to a file.
    /// </summary>
    /// <param name="FileContent">The contents to write.</param>
    /// <param name="FileName">The path to the file.</param>
    /// <param name="IDReceiver">The ID of the EDI receiver.</param>
    /// <param name="ErrorResponse">The error codes.</param>
    /// <returns>true if file write was successful, false otherwise.</returns>
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[250]; IDReceiver: Text[35]; var ErrorResponse: Text[250]): Boolean;
}
#endif