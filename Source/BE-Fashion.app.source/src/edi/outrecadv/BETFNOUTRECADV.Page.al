/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232661 "BET FN OUT RECADV"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'OUT RECADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT RECADV Header";
    UsageCategory = None;
    ApplicationArea = All;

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
                }
                group(Control5079236)
                {
                    ShowCaption = false;
                    field("Source Type"; Rec."Source Type")
                    {
                        ToolTip = 'Specifies the Source Type.';
                    }
                    field("Source No."; Rec."Source No.")
                    {
                        ToolTip = 'Specifies the Source No.';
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
                    field("Difference in Quantity"; Rec."Difference in Quantity")
                    {
                        ToolTip = 'Specifies the Difference in Quantity.';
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
                        ToolTip = 'Specifies the Receipt Date.';
                    }
                    field("Shipment No."; Rec."Shipment No.")
                    {
                        ToolTip = 'Specifies the Shipment No.';
                    }
                    field("Despatch Advice Date"; Rec."Despatch Advice Date")
                    {
                        ToolTip = 'Specifies the Despatch Advice Date.';
                    }
                    field("Order No."; Rec."Order No.")
                    {
                        ToolTip = 'Specifies the Order No.';
                    }
                    field("Order Date"; Rec."Order Date")
                    {
                        ToolTip = 'Specifies the Order Date.';
                    }
                    field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                    {
                        ToolTip = 'Specifies the Purchasing Dept. Code.';
                    }
                    field("Contact Customer"; Rec."Contact Customer")
                    {
                        ToolTip = 'Specifies the Contact Customer.';
                    }
                }
                group(Control5079239)
                {
                    ShowCaption = false;
                    field("ILN Vendor"; Rec."ILN Vendor")
                    {
                        ToolTip = 'Specifies the ILN Vendor.';
                    }
                    field("ILN Customer"; Rec."ILN Customer")
                    {
                        ToolTip = 'Specifies the ILN Customer.';
                    }
                    field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                    {
                        ToolTip = 'Specifies the ILN Invoice Recipient.';
                    }
                    field("ILN Consignee"; Rec."ILN Consignee")
                    {
                        ToolTip = 'Specifies the ILN Consignee.';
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