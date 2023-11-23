/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079463 "BET FN OUT ORDERS List"
{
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
                field("Order Type Code"; Rec."Order Type Code")
                {
                    ToolTip = 'Specifies the Order Type Code.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    ToolTip = 'Specifies the Blanket Order No.';
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ToolTip = 'Specifies the Message Function Code.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                    ToolTip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    ToolTip = 'Specifies the Last Delivery Date.';
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ToolTip = 'Specifies the GLN of the invoicing party.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ToolTip = 'Specifies the GLN of the invoice recipient.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ToolTip = 'Specifies the GLN of the consignee.';
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ToolTip = 'Specifies the Sales Campaign Code.';
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ToolTip = 'Specifies the Price Catalog Code.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ToolTip = 'Specifies the GLN Distributive Channel.';
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ToolTip = 'Specifies the Purchasing Dept. Code.';
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    ToolTip = 'Specifies the Contact Customer.';
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    ToolTip = 'Specifies the Vendor Account No.';
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ToolTip = 'Specifies the Valuta Date.';
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    ToolTip = 'Specifies the Type Of Shipping.';
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ToolTip = 'Specifies the Carrier Name.';
                }
                field("Consignee Name"; Rec."Consignee Name")
                {
                    ToolTip = 'Specifies the Consignee Name.';
                }
                field("Consignee Address"; Rec."Consignee Address")
                {
                    ToolTip = 'Specifies the Consignee Address.';
                }
                field("Consignee City"; Rec."Consignee City")
                {
                    ToolTip = 'Specifies the Consignee City.';
                }
                field("Consignee Post Code"; Rec."Consignee Post Code")
                {
                    ToolTip = 'Specifies the Consignee Post Code.';
                }
                field("Remain Correction Indicator"; Rec."Remain Correction Indicator")
                {
                    ToolTip = 'Specifies the Remain Correction Indicator.';
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ToolTip = 'Specifies the Record Key 3.';
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                    ToolTip = 'Specifies the Number of Lines.';
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
                {
                    ToolTip = 'Specifies the Total Order Quantity.';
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