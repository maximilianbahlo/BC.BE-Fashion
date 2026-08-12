/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079463 "BET FN OUT ORDERS List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'OUT ORDERs';
    CardPageId = "BET FN OUT ORDER";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT ORDERS Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN OUT ORDERS Header" = r;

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
                field("Order Type Code"; Rec."Order Type Code")
                {
                }
                field("Order No."; Rec."Order No.")
                {
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                }
                field("Consignee Name"; Rec."Consignee Name")
                {
                }
                field("Consignee Address"; Rec."Consignee Address")
                {
                }
                field("Consignee City"; Rec."Consignee City")
                {
                }
                field("Consignee Post Code"; Rec."Consignee Post Code")
                {
                }
                field("Remain Correction Indicator"; Rec."Remain Correction Indicator")
                {
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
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
                        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        OUTORDERSMgt_LC: Codeunit "BET FN OUT ORDERS Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutOrdersToFileQst: Label 'Should selected OUT ORDERS be exported to file?';
                    begin
                        if ConfirmManagement.GetResponse(ExportOutOrdersToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTORDERSHeader_LT);
                            OUTORDERSHeader_LT.FindSet();
                            repeat
                                OUTORDERSMgt_LC.AddORDERSToGlobalTempRec(OUTORDERSHeader_LT);
                            until OUTORDERSHeader_LT.Next() = 0;
                            OUTORDERSMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDERS Header"));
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