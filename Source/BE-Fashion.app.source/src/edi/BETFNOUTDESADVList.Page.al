/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079498 "BET FN OUT DESADV List"
{
    ApplicationArea = All;
    Caption = 'OUT DESADV List';
    CardPageID = "BET FN OUT DESADV";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT DESADV Header";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. Series"; "No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; "Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("File created"; "File created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File created.';
                }
                field("File Creation Date"; "File Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Date.';
                }
                field("File Creation Time"; "File Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Selected Lines &Export to file';
                    Tooltip = 'Selected Lines &Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        OUTDESADVMgt_LC: Codeunit "BET FN OUT DESADV Mgt";
                        ExportOutDesadvToFileQst: Label 'Should selected OUT DESADV be exported to file?';
                    begin
                        if Confirm(ExportOutDesadvToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTDESADVHeader_LT);
                            OUTDESADVHeader_LT.FindSet();
                            repeat
                                OUTDESADVMgt_LC.AddDESADVToGlobalTempRec(OUTDESADVHeader_LT);
                            until OUTDESADVHeader_LT.Next() = 0;
                            OUTDESADVMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN IN DESADV Header"));
                        end;
                    end;
                }
            }
        }
        area(navigation)
        {
            action("OUT VERPAC")
            {
                ApplicationArea = All;
                Caption = 'OUT VERPAC';
                Tooltip = 'OUT VERPAC';
                Image = List;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN VERPAC";
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }
}

