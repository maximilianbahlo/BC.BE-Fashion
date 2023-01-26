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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079237)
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
                }
                group(Control5079236)
                {
                    ShowCaption = false;
                    field("Source Type"; Rec."Source Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Source Type.';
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
                    field("Message Version"; Rec."Message Version")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Version.';
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Release.';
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
                    field("Difference in Quantity"; Rec."Difference in Quantity")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Difference in Quantity.';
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receipt Date.';
                    }
                    field("Shipment No."; Rec."Shipment No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment No.';
                    }
                    field("Despatch Advice Date"; Rec."Despatch Advice Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Despatch Advice Date.';
                    }
                    field("Order No."; Rec."Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order No.';
                    }
                    field("Order Date"; Rec."Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Date.';
                    }
                    field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchasing Dept. Code.';
                    }
                    field("Contact Customer"; Rec."Contact Customer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Contact Customer.';
                    }
                }
                group(Control5079239)
                {
                    ShowCaption = false;
                    field("ILN Vendor"; Rec."ILN Vendor")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Vendor.';
                    }
                    field("ILN Customer"; Rec."ILN Customer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Customer.';
                    }
                    field("ILN Invoice Recipient"; Rec."ILN Invoice Recipient")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Invoice Recipient.';
                    }
                    field("ILN Consignee"; Rec."ILN Consignee")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Consignee.';
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079233; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079234; Links)
            {
                ApplicationArea = All;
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
                        OUTRECADVMgt_LC: Codeunit "BET FN OUT RECADV Mgt";
                        ExportOutRecadvToFileQst: Label 'Should OUT RECADV %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutRecadvToFileQst, false, Rec."No.") then begin
                            OUTRECADVMgt_LC.AddRECADVToGlobalTempRec(Rec);
                            OUTRECADVMgt_LC.ExportGlobalTempRecToFile();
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
            }
        }
    }
}