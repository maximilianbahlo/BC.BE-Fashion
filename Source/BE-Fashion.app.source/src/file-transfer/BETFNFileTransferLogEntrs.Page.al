#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
page 5407801 "BET FN File Transfer Log Entrs"
{
    // beterna StK 13.10.17 - Erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Transfer Type"; Rec."Transfer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field(Server; Rec.Server)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Server.';
                }
                field(Port; Rec.Port)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port.';
                }
                field("Local Folder"; Rec."Local Folder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Local Folder.';
                }
                field("Remote Folder"; Rec."Remote Folder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remote Folder.';
                }
                field(Filename; Rec.Filename)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filename.';
                }
                field("File Date"; Rec."File Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Date.';
                }
                field("File Time"; Rec."File Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Time.';
                }
                field("File Moved"; Rec."File Moved")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the file was moved.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Date.';
                }
                field("Event Time"; Rec."Event Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Time.';
                }
                field("Locale MD5-Checksum"; Rec."Locale MD5-Checksum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Locale MD5-Checksum.';
                }
                field("Remote MD5-Checksum"; Rec."Remote MD5-Checksum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remote MD5-Checksum.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Time.';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Time.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Successfully Transfered"; Rec."Successfully Transfered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the files were successfully transfered.';
                }
                field("Transfered by User ID"; Rec."Transfered by User ID")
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
#endif