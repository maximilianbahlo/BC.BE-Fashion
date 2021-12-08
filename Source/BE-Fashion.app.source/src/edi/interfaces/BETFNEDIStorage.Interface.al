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
    procedure DownloadFile(FullFileName: Text[2048]): Boolean;

    /// <summary>
    /// Checks if a given file path exists.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure FileExists(FullFileName: Text[2048]): Boolean;

    /// <summary>
    /// Checks if a given directory path exists.
    /// </summary>
    /// <param name="Path">The directory path.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure DirectoryExists(Path: Text[2048]): Boolean;

    /// <summary>
    /// Lists the contents of a directory.
    /// </summary>
    /// <param name="Path">The path to the directory.</param>
    /// <returns>The contents of the directory.</returns>
    procedure ReadDirectory(Path: Text[2048]): Record "Name/Value Buffer";

    /// <summary>
    /// Reads a file from a specified path.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>The file content</returns>
    procedure ReadFile(FullFileName: Text[2048]): List of [Text];

    /// <summary>
    /// Writes content to a file.
    /// </summary>
    /// <param name="FileContent">The contents to write.</param>
    /// <param name="FileName">The path to the file.</param>
    /// <param name="IDReceiver">The ID of the EDI receiver.</param>
    /// <param name="ErrorResponse">The error codes.</param>
    /// <returns>true if file write was successful, false otherwise.</returns>
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[2048]; IDReceiver: Text[35]; var ErrorResponse: Text[250]): Boolean;

    /// <summary>
    /// Returns the extracted file name of a full file name (full path)
    /// </summary>
    /// <param name="FullFileName">The full name of the file.</param>
    /// <returns>The name of the file.</returns>
    procedure GetFileName(FullFileName: Text[2048]): Text[255]

    /// <summary>
    /// Checks if EDI import/export file paths are set up correctly.
    /// </summary>
    /// <returns>true when every file path is valid.</returns>
    procedure CheckFilePaths(): Boolean

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FullFileName">The path to the import file.</param>
    procedure DownloadImportFile(FullFileName: Text[2048])

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The path to the export file.</param>
    procedure DownloadExportFile(FullFileName: Text[2048])

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FullFileName">The path to the import file.</param>
    /// <param name="ILNReceiver">The iln/gln of the receiver.</param>
    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])

    /// <summary>
    /// Moves a processed file to the archive directory.
    /// </summary>
    /// <param name="FullFileName">Full path of the file to be archived.</param>
    procedure ArchiveFile(var FullFileName: Text[2048])

    /// <summary>
    /// Reads the import directory.
    /// </summary>
    /// <returns>all files in the directory</returns>
    procedure ReadImportDirectory(): Record "Name/Value Buffer"

}