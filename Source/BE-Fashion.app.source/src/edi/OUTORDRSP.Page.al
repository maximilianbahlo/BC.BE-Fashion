page 5079486 "OUT ORDRSP"
{
    Caption = 'OUT ORDRSP';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT ORDRSP Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                }
                field("File created"; "File created")
                {
                }
                field("File Creation Date"; "File Creation Date")
                {
                }
                field("File Creation Time"; "File Creation Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
            }
            part(Control1000000042; "OUT ORDRSP Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Line No.");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Export to file")
                {
                    Caption = '&Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OUTORDRSPMgt_LC: Codeunit "OUT ORDRSP Mgt.";
                        ExportOutOrdrspToFileQst: Label 'Should OUT ORDRSP %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutOrdrspToFileQst, false, "No.") then begin
                            OUTORDRSPMgt_LC.AddORDRSPToGlobalTempRec(Rec);
                            OUTORDRSPMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
        }
    }
}

