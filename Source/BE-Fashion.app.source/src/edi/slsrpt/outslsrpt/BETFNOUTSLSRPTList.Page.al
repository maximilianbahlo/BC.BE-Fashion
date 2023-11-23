/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079426 "BET FN OUT SLSRPT List"
{
    ApplicationArea = All;
    Caption = 'OUT SLSRPTs';
    CardPageId = "BET FN OUT SLSRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT SLSRPT Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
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
                action("Selected Lines &Export to file")
                {
                    Caption = 'Selected Lines Export to file';
                    ToolTip = 'Selected Lines Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutSlsrptToFileQst: Label 'Should selected OUT SLSRPT be exported to file?';
                    begin
                        if ConfirmManagement.GetResponse(ExportOutSlsrptToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTSLSRPTHeader_LT);
                            OUTSLSRPTHeader_LT.FindSet();
                            repeat
                                OUTSLSRPTMgt_LC.AddSLSRPTToGlobalTempRec(OUTSLSRPTHeader_LT);
                            until OUTSLSRPTHeader_LT.Next() = 0;
                            OUTSLSRPTMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT SLSRPT Header"));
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