/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079486 "BET FN OUT ORDRSP"
{

    Caption = 'OUT ORDRSP';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT ORDRSP Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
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
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Source No."; Rec."Source No.")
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
            part(Control1000000042; "BET FN OUT ORDRSP Subpage")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Line No.");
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
                action("&Export to file")
                {
                    Caption = 'Export to file';
                    ToolTip = 'Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTORDRSPMgt_LC: Codeunit "BET FN OUT ORDRSP Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutOrdrspToFileQst: Label 'Should OUT ORDRSP %1 be exported to file?', Comment = '%1';
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(ExportOutOrdrspToFileQst, Rec."No."), false) then begin
                            OUTORDRSPMgt_LC.AddORDRSPToGlobalTempRec(Rec);
                            OUTORDRSPMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
            action(DownloadFile)
            {
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadExportFile(Rec."File Name");
                end;
            }
            action("Reexport to file")
            {
                Caption = 'Re-export to file';
                ToolTip = 'This action will reset the File Created flag re-enabling export to file.';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                    BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    RecordVariant: Variant;
                    ReExportToFileQst: Label 'This action will reset the File Created flag.\Re-exporting might cause problems.\Do you want to re-enable export to file?';
                begin
                    if not ConfirmManagement.GetResponse(ReExportToFileQst, false) then
                        exit;

                    BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);
                    if BETFNEDISetup."ORDRSP Message name" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDRSP Message name"));

                    RecordVariant := Rec;
                    BETFNOUTEDIMessageMgt.ResetForNewExport(BETFNEDISetup."ORDRSP Message name", RecordVariant);
                    Rec := RecordVariant;
                end;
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
                actionref(ReexportToFile_Promoted; "Reexport to file")
                {
                }
            }
        }
    }
}