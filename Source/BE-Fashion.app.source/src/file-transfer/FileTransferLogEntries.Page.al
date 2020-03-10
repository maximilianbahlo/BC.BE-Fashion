page 5407801 "File Transfer Log Entries"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfer Log Entries';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "File Transfer Log Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Transfer Type"; "Transfer Type")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field(Server; Server)
                {
                }
                field(Port; Port)
                {
                }
                field("Local Folder"; "Local Folder")
                {
                }
                field("Remote Folder"; "Remote Folder")
                {
                }
                field(Filename; Filename)
                {
                }
                field("File Date"; "File Date")
                {
                }
                field("File Time"; "File Time")
                {
                }
                field("File Moved"; "File Moved")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("Event Date"; "Event Date")
                {
                }
                field("Event Time"; "Event Time")
                {
                }
                field("Locale MD5-Checksum"; "Locale MD5-Checksum")
                {
                }
                field("Remote MD5-Checksum"; "Remote MD5-Checksum")
                {
                }
                field("Start Time"; "Start Time")
                {
                }
                field("End Time"; "End Time")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Successfully Transfered"; "Successfully Transfered")
                {
                }
                field("Transfered by User ID"; "Transfered by User ID")
                {
                }
            }
        }
    }

    actions
    {
    }
}

