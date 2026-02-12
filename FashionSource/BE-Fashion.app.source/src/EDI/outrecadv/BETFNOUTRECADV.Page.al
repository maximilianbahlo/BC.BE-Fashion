/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232661 "BET FN OUT RECADV"
{

    Caption = 'OUT RECADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT RECADV Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
    ObsoleteTag = '25.5';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079237)
                {
                    ShowCaption = false;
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
                }
                group(Control5079236)
                {
                    ShowCaption = false;
                    field("Source Type"; Rec."Source Type")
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
                    field("Difference in Quantity"; Rec."Difference in Quantity")
                    {
                    }
                }
                group(Control5079235)
                {
                    ShowCaption = false;
                }
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                group(Control5079238)
                {
                    ShowCaption = false;
                    field("Receipt Date"; Rec."Receipt Date")
                    {
                    }
                    field("Shipment No."; Rec."Shipment No.")
                    {
                    }
                    field("Despatch Advice Date"; Rec."Despatch Advice Date")
                    {
                    }
                    field("Order No."; Rec."Order No.")
                    {
                    }
                    field("Order Date"; Rec."Order Date")
                    {
                    }
                    field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                    {
                    }
                    field("Contact Customer"; Rec."Contact Customer")
                    {
                    }
                }
                group(Control5079239)
                {
                    ShowCaption = false;
                    field("ILN Vendor"; Rec."ILN Vendor")
                    {
                    }
                    field("ILN Customer"; Rec."ILN Customer")
                    {
                    }
                    field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                    {
                    }
                    field("ILN Consignee"; Rec."ILN Consignee")
                    {
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079233; Notes)
            {
            }
            systempart(Control5079234; Links)
            {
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
                        OUTRECADVMgt_LC: Codeunit "BET FN OUT RECADV Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutRecadvToFileQst: Label 'Should OUT RECADV %1 be exported to file?', Comment = '%1';
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(ExportOutRecadvToFileQst, Rec."No."), false) then begin
                            OUTRECADVMgt_LC.AddRECADVToGlobalTempRec(Rec);
                            OUTRECADVMgt_LC.ExportGlobalTempRecToFile();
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
                    BETFNOUTRECADVMgt: Codeunit "BET FN OUT RECADV Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ReExportToFileQst: Label 'This action will reset the File Created flag.\Re-exporting might cause problems.\Do you want to re-enable export to file?';
                begin
                    if ConfirmManagement.GetResponse(ReExportToFileQst, false) then
                        BETFNOUTRECADVMgt.ReExportToFile(Rec);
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