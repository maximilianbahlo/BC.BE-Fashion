/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079475 "BET FN OUT INVRPT"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OUT INVRPT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT INVRPT Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
            }
            part(Control6; "BET FN OUT INVRPT Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("GLN Seller"; "GLN Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Supplier.';
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Reporter.';
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                }
                field("GLN Location"; "GLN Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; "Report Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; "Transfer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Branch Inv. Rep.';
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Receiving Branch.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = '&Export to file';
                    Tooltip = '&Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OUTINVRPTMgt_LC: Codeunit "BET FN OUT INVRPT Mgt";
                        ExportOutInvrptToFileQst: Label 'Should OUT INVRPT %1 be exported to file?', Comment = '%1';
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

