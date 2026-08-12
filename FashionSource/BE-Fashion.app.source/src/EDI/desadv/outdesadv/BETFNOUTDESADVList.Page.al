/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079498 "BET FN OUT DESADV List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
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
    Extensible = true;
    Permissions = tabledata "BET FN OUT DESADV Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Creation Time"; Rec."Creation Time")
                {
                }
                field("File created"; Rec."File created")
                {
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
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