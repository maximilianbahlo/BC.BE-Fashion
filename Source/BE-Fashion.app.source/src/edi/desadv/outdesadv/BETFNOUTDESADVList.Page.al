/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079498 "BET FN OUT DESADV List"
{
    ApplicationArea = All;
    Caption = 'OUT DESADVs';
    CardPageId = "BET FN OUT DESADV";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT DESADV Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the No. Series.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                }
                field("File created"; Rec."File created")
                {
                    ToolTip = 'Specifies the File created.';
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                    ToolTip = 'Specifies the File Creation Date.';
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                    ToolTip = 'Specifies the File Creation Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ToolTip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ToolTip = 'Specifies the Sender ID.';
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Selected Lines &Export to file")
                {
                    Caption = 'Selected Lines Export to file';
                    ToolTip = 'Selected Lines Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        OUTDESADVMgt_LC: Codeunit "BET FN OUT DESADV Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutDesadvToFileQst: Label 'Should selected OUT DESADV be exported to file?';
                    begin
                        if ConfirmManagement.GetResponse(ExportOutDesadvToFileQst, false) then begin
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
        area(Navigation)
        {
            action("OUT VERPAC")
            {
                Caption = 'OUT VERPAC';
                ToolTip = 'OUT VERPAC';
                Image = List;
                RunObject = page "BET FN VERPAC";
                RunPageLink = "Document No." = field("No.");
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
                actionref("OUT VERPAC_Promoted"; "OUT VERPAC")
                {
                }
            }
        }
    }
}