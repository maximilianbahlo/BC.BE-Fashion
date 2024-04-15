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

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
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
                field("Message Version"; Rec."Message Version")
                {
                    ToolTip = 'Specifies the Message Version.';
                }
                field("Message Release"; Rec."Message Release")
                {
                    ToolTip = 'Specifies the Message Release.';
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
                    ToolTip = 'Specifies the Record Key 2.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ToolTip = 'Specifies the Salesreport No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the Sales Period End.';
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                    ToolTip = 'Specifies the GLN Sender/Seller.';
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    ToolTip = 'Specifies the GLN Receiver/Supplier.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ToolTip = 'Specifies the Purchasing Department.';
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
                    BETFNEDIMgt.DownloadExportFile(Rec."File Name", Rec."ID Receiver");
                end;
            }
            action("Reexport to file")
            {
                Caption = 'Re-export to file';
                ToolTip = 'This action will reset the File Created flag re-enabling export to file.';
                Image = Export;

                trigger OnAction()
                var
                    OUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ReExportToFileQst: Label 'This action will reset the File Created flag.\Re-exporting might cause problems.\Do you want to re-enable export to file?';
                begin
                    if ConfirmManagement.GetResponse(ReExportToFileQst, false) then
                        OUTSLSRPTMgt.ReExportToFile(Rec);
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