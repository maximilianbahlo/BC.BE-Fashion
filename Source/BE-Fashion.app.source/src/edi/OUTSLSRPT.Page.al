page 5079424 "OUT SLSRPT"
{
    Caption = 'OUT SLSRPT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT SLSRPT Header";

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
            part(Control6; "OUT SLSRPT Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Salesreport No."; "Salesreport No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                }
                field("Sales Period End"; "Sales Period End")
                {
                }
                field("GLN Sender/Seller"; "GLN Sender/Seller")
                {
                }
                field("GLN Receiver/Supplier"; "GLN Receiver/Supplier")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Purchasing Department"; "Purchasing Department")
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
                        OUTSLSRPTMgt_LC: Codeunit "OUT SLSRPT Mgt.";
                        ExportOutInvoicToFileQst: Label 'Should OUT INVOIC %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutInvoicToFileQst, false, "No.") then begin
                            OUTSLSRPTMgt_LC.AddSLSRPTToGlobalTempRec(Rec);
                            OUTSLSRPTMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
        }
    }
}

