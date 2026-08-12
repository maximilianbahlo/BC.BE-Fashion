/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079477 "BET FN OUT INVRPT List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'OUT INVRPTs';
    CardPageId = "BET FN OUT INVRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT INVRPT Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN OUT INVRPT Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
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
                field("OUT INVRPT without Entries"; Rec."OUT INVRPT without Entries")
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
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                }
                field("GLN Location"; Rec."GLN Location")
                {
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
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
                action("Selected Lines &Export to file")
                {
                    Caption = 'Selected Lines Export to file';
                    ToolTip = 'Selected Lines Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        OUTINVRPTMgt_LC: Codeunit "BET FN OUT INVRPT Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutInvrptToFileQst: Label 'Should selected OUT INVRPT be exported to file?';
                    begin
                        if ConfirmManagement.GetResponse(ExportOutInvrptToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTINVRPTHeader_LT);
                            OUTINVRPTHeader_LT.FindSet();
                            repeat
                                OUTINVRPTMgt_LC.AddINVRPTToGlobalTempRec(OUTINVRPTHeader_LT);
                            until OUTINVRPTHeader_LT.Next() = 0;
                            OUTINVRPTMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVRPT Header"));
                        end;
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Selected Lines &Export to file_Promoted"; "Selected Lines &Export to file")
                {
                }
            }
        }
    }
}