/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079496 "BET FN OUT DESADV"
{

    Caption = 'OUT DESADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT DESADV Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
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
            part(Control1000000042; "BET FN OUT DESADV Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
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
                action("&Export to file")
                {
                    ApplicationArea = All;
                    Caption = '&Export to file';
                    Tooltip = '&Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTDESADVMgt_LC: Codeunit "BET FN OUT DESADV Mgt";
                        ExportOutDesadvToFileQst: Label 'Should OUT DESADV %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutDesadvToFileQst, false, Rec."No.") then begin
                            OUTDESADVMgt_LC.AddDESADVToGlobalTempRec(Rec);
                            OUTDESADVMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
            action(DownloadFile)
            {
                ApplicationArea = All;
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadExportFile(Rec."File Name", Rec."ID Receiver");
                end;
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
                RunObject = Page "BET FN VERPAC";
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Export to file_Promoted"; "&Export to file")
                {
                }
                actionref(DownloadFile_Promoted; DownloadFile)
                {
                }
                actionref("OUT VERPAC_Promoted"; "OUT VERPAC")
                {
                }
            }
        }
    }
}