/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232661 "BET FN OUT RECADV"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OUT RECADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT RECADV Header";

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
                    field("No."; "No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Creation Date"; "Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                    }
                    field("Creation Time"; "Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                    }
                    field("File created"; "File created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the File created.';
                    }
                    field("File Creation Date"; "File Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the File Creation Date.';
                    }
                    field("File Creation Time"; "File Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the File Creation Time.';
                    }
                    field("File Name"; "File Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the File Name.';
                    }
                    field("Event No."; "Event No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Event No.';
                    }
                }
                group(Control5079236)
                {
                    ShowCaption = false;
                    field("Source Type"; "Source Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Source Type.';
                    }
                    field("Source No."; "Source No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Source No.';
                    }
                    field("Record Key"; "Record Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Record Key.';
                    }
                    field("Message Name"; "Message Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Name.';
                    }
                    field("Message Version"; "Message Version")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Version.';
                    }
                    field("Message Release"; "Message Release")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Release.';
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; "ID Sender")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sender ID.';
                    }
                    field("Difference in Quantity"; "Difference in Quantity")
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
                    field("Receipt Date"; "Receipt Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receipt Date.';
                    }
                    field("Shipment No."; "Shipment No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment No.';
                    }
                    field("Despatch Advice Date"; "Despatch Advice Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Despatch Advice Date.';
                    }
                    field("Order No."; "Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order No.';
                    }
                    field("Order Date"; "Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Date.';
                    }
                    field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchasing Dept. Code.';
                    }
                    field("Contact Customer"; "Contact Customer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Contact Customer.';
                    }
                }
                group(Control5079239)
                {
                    ShowCaption = false;
                    field("ILN Vendor"; "ILN Vendor")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Vendor.';
                    }
                    field("ILN Customer"; "ILN Customer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Customer.';
                    }
                    field("ILN Invoice Recipient"; "ILN Invoice Recipient")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ILN Invoice Recipient.';
                    }
                    field("ILN Consignee"; "ILN Consignee")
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
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OUTRECADVMgt_LC: Codeunit "BET FN OUT RECADV Mgt";
                        ExportOutRecadvToFileQst: Label 'Should OUT RECADV %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutRecadvToFileQst, false, "No.") then begin
                            OUTRECADVMgt_LC.AddRECADVToGlobalTempRec(Rec);
                            OUTRECADVMgt_LC.ExportGlobalTempRecToFile();
                        end;
                    end;
                }
            }
        }
    }
}

