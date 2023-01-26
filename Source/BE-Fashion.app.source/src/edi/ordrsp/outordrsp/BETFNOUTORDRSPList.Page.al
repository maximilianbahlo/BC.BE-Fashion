/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079488 "BET FN OUT ORDRSP List"
{
    ApplicationArea = All;
    Caption = 'OUT ORDRSPs';
    CardPageID = "BET FN OUT ORDRSP";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT ORDRSP Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("File created"; Rec."File created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File created.';
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Date.';
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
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

                    trigger OnAction()
                    var
                        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
                        OUTORDRSPMgt_LC: Codeunit "BET FN OUT ORDRSP Mgt";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        ExportOutOrdrspToFileQst: Label 'Should selected OUT ORDRSP be exported to file?';
                    begin
                        if Confirm(ExportOutOrdrspToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTORDRSPHeader_LT);
                            OUTORDRSPHeader_LT.FindSet();
                            repeat
                                OUTORDRSPMgt_LC.AddORDRSPToGlobalTempRec(OUTORDRSPHeader_LT);
                            until OUTORDRSPHeader_LT.Next() = 0;
                            OUTORDRSPMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDRSP Header"));
                        end;
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Selected Lines &Export to file_Promoted"; "Selected Lines &Export to file")
                {
                }
            }
        }
    }
}