page 5079488 "OUT ORDRSP List"
{
    Caption = 'OUT ORDRSP List';
    CardPageID = "OUT ORDRSP";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "OUT ORDRSP Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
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
                        OUTORDRSPHeader_LT: Record "OUT ORDRSP Header";
                        OUTORDRSPMgt_LC: Codeunit "OUT ORDRSP Mgt.";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        ExportOutOrdrspToFileQst: Label 'Should selected OUT ORDRSP be exported to file?';
                    begin
                        if Confirm(ExportOutOrdrspToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTORDRSPHeader_LT);
                            OUTORDRSPHeader_LT.FindSet();
                            repeat
                                OUTORDRSPMgt_LC.AddORDRSPToGlobalTempRec(OUTORDRSPHeader_LT);
                            until OUTORDRSPHeader_LT.Next() = 0;
                            OUTORDRSPMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"OUT ORDRSP Header"));
                        end;
                    end;
                }
            }
        }
    }
}

