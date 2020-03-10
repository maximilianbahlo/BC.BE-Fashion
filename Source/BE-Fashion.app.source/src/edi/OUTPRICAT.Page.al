page 5079453 "OUT PRICAT"
{
    Caption = 'OUT PRICAT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT PRICAT Header";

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
                field("Export Entry No."; "Export Entry No.")
                {
                    Editable = false;
                }
                field("Source Type"; "Source Type")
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
            part(Control7; "OUT PRICAT Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Line No.")
                              ORDER(Ascending);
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
                        OUTPRICATMgt_LC: Codeunit "OUT PRICAT Mgt.";
                        ExportOutPricatToFileQst: Label 'Should OUT PRICAT %1 be exported to file?',Comment = '%1';
                    begin
                        if Confirm(ExportOutPricatToFileQst, false, "No.") then begin
                            OUTPRICATMgt_LC.AddPRICATToGlobalTempRec(Rec);
                            OUTPRICATMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.Update();
    end;
}

