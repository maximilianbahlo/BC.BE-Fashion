/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
page 5407801 "BET FN File Transfer Log Entrs"
{
    // beterna StK 13.10.17 - Erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'File Transfer Log Entries';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN File Transfer Log Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Transfer Type"; "Transfer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Type.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field(Server; Server)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Server.';
                }
                field(Port; Port)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port.';
                }
                field("Local Folder"; "Local Folder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Local Folder.';
                }
                field("Remote Folder"; "Remote Folder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remote Folder.';
                }
                field(Filename; Filename)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filename.';
                }
                field("File Date"; "File Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Date.';
                }
                field("File Time"; "File Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Time.';
                }
                field("File Moved"; "File Moved")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the file was moved.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Event Date"; "Event Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Date.';
                }
                field("Event Time"; "Event Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Time.';
                }
                field("Locale MD5-Checksum"; "Locale MD5-Checksum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Locale MD5-Checksum.';
                }
                field("Remote MD5-Checksum"; "Remote MD5-Checksum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remote MD5-Checksum.';
                }
                field("Start Time"; "Start Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Time.';
                }
                field("End Time"; "End Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Time.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Successfully Transfered"; "Successfully Transfered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the files were successfully transfered.';
                }
                field("Transfered by User ID"; "Transfered by User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
            }
        }
    }

    actions
    {
    }
}

