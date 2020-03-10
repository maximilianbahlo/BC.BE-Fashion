page 5079475 "OUT INVRPT"
{
    Caption = 'OUT INVRPT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT INVRPT Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
            }
            part(Control6; "OUT INVRPT Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("GLN Seller"; "GLN Seller")
                {
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                }
                field("GLN Location"; "GLN Location")
                {
                }
                field("Report Document Type"; "Report Document Type")
                {
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                }
                field("Transfer Date"; "Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
                {
                }
            }
        }
        area(factboxes)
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
                        OUTINVRPTMgt_LC: Codeunit "OUT INVRPT Mgt.";
                        ExportOutInvrptToFileQst: Label 'Should OUT INVRPT %1 be exported to file?',Comment = '%1';
                    begin
                        if Confirm(ExportOutInvrptToFileQst, false, "No.") then begin
                            OUTINVRPTMgt_LC.AddINVRPTToGlobalTempRec(Rec);
                            OUTINVRPTMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
        }
    }
}

