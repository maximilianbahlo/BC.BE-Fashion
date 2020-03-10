page 5079498 "OUT DESADV List"
{
    Caption = 'OUT DESADV List';
    CardPageID = "OUT DESADV";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "OUT DESADV Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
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
                action("Selected Lines &Export to file")
                {
                    Caption = 'Selected Lines &Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OUTDESADVHeader_LT: Record "OUT DESADV Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        OUTDESADVMgt_LC: Codeunit "OUT DESADV Mgt.";
                        ExportOutDesadvToFileQst: Label 'Should selected OUT DESADV be exported to file?';
                    begin
                        if Confirm(ExportOutDesadvToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTDESADVHeader_LT);
                            OUTDESADVHeader_LT.FindSet();
                            repeat
                                OUTDESADVMgt_LC.AddDESADVToGlobalTempRec(OUTDESADVHeader_LT);
                            until OUTDESADVHeader_LT.Next() = 0;
                            OUTDESADVMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"IN DESADV Header"));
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

