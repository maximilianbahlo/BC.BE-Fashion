page 5079496 "OUT DESADV"
{
    Caption = 'OUT DESADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT DESADV Header";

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
            part(Control1000000042; "OUT DESADV Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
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
                        OUTDESADVMgt_LC: Codeunit "OUT DESADV Mgt.";
                        ExportOutDesadvToFileQst: Label 'Should OUT DESADV %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutDesadvToFileQst, false, "No.") then begin
                            OUTDESADVMgt_LC.AddDESADVToGlobalTempRec(Rec);
                            OUTDESADVMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
        }
        area(navigation)
        {
            action("OUT VERPAC")
            {
                Caption = 'OUT VERPAC';
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page VERPAC;
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }
}

