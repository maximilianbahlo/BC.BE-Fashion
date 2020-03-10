page 5232661 "OUT RECADV"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    Caption = 'OUT RECADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT RECADV Header";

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
                    }
                    field(Description; Description)
                    {
                    }
                    field("Creation Date"; "Creation Date")
                    {
                    }
                    field("Creation Time"; "Creation Time")
                    {
                    }
                    field("File created"; "File created")
                    {
                    }
                    field("File Creation Date"; "File Creation Date")
                    {
                    }
                    field("File Creation Time"; "File Creation Time")
                    {
                    }
                    field("File Name"; "File Name")
                    {
                    }
                    field("Event No."; "Event No.")
                    {
                    }
                }
                group(Control5079236)
                {
                    ShowCaption = false;
                    field("Source Type"; "Source Type")
                    {
                    }
                    field("Source No."; "Source No.")
                    {
                    }
                    field("Record Key"; "Record Key")
                    {
                    }
                    field("Message Name"; "Message Name")
                    {
                    }
                    field("Message Version"; "Message Version")
                    {
                    }
                    field("Message Release"; "Message Release")
                    {
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                    field("Difference in Quantity"; "Difference in Quantity")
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
                    field("Receipt Date"; "Receipt Date")
                    {
                    }
                    field("Shipment No."; "Shipment No.")
                    {
                    }
                    field("Despatch Advice Date"; "Despatch Advice Date")
                    {
                    }
                    field("Order No."; "Order No.")
                    {
                    }
                    field("Order Date"; "Order Date")
                    {
                    }
                    field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                    {
                    }
                    field("Contact Customer"; "Contact Customer")
                    {
                    }
                }
                group(Control5079239)
                {
                    ShowCaption = false;
                    field("ILN Vendor"; "ILN Vendor")
                    {
                    }
                    field("ILN Customer"; "ILN Customer")
                    {
                    }
                    field("ILN Invoice Recipient"; "ILN Invoice Recipient")
                    {
                    }
                    field("ILN Consignee"; "ILN Consignee")
                    {
                    }
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Export to file")
                {
                    Caption = '&Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OUTRECADVMgt_LC: Codeunit "OUT RECADV Mgt.";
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

