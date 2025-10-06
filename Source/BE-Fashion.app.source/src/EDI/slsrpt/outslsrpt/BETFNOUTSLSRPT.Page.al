/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079424 "BET FN OUT SLSRPT"
{

    Caption = 'OUT SLSRPT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT SLSRPT Header";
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
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("Message Version"; Rec."Message Version")
                {
                }
                field("Message Release"; Rec."Message Release")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
            }
            part(Control6; "BET FN OUT SLSRPT Subpage")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Purchasing Department"; Rec."Purchasing Department")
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
                action("&Export to file")
                {
                    Caption = 'Export to file';
                    ToolTip = 'Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutSlsrptToFileQst: Label 'Should OUT SLSRPT %1 be exported to file?', Comment = '%1';
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(ExportOutSlsrptToFileQst, Rec."No."), false) then begin
                            OUTSLSRPTMgt_LC.AddSLSRPTToGlobalTempRec(Rec);
                            OUTSLSRPTMgt_LC.ExportGlobalTempRecToFile(true);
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
                    if BETFNEDISetup."SLSRPT Message name" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("SLSRPT Message name"));

                    RecordVariant := Rec;
                    BETFNOUTEDIMessageMgt.ResetForNewExport(BETFNEDISetup."SLSRPT Message name", RecordVariant);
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