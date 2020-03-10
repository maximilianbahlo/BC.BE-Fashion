page 5079455 "OUT PRICAT List"
{
    Caption = 'OUT PRICAT List';
    CardPageID = "OUT PRICAT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "OUT PRICAT Header";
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

                    trigger OnAction()
                    var
                        OUTPRICATHeader_LT: Record "OUT PRICAT Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        OUTPRICATMgt_LC: Codeunit "OUT PRICAT Mgt.";
                        ExportOutPricatToFileQst: Label 'Should selected OUT PRICAT be exported to file?';
                    begin
                        if Confirm(ExportOutPricatToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTPRICATHeader_LT);
                            OUTPRICATHeader_LT.FindSet();
                            repeat
                                OUTPRICATMgt_LC.AddPRICATToGlobalTempRec(OUTPRICATHeader_LT);
                            until OUTPRICATHeader_LT.Next() = 0;
                            OUTPRICATMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"OUT PRICAT Header"));
                        end;
                    end;
                }
            }
        }
    }
}

