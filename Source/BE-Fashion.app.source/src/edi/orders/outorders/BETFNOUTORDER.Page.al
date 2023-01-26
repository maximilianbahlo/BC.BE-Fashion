/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079461 "BET FN OUT ORDER"
{
    // BEDAV BL 27.05.2016 : Aktion "Exportiere in Datei"
    // beterna BL 30.07.2018 : Layout

    Caption = 'OUT ORDER';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT ORDERS Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
            }
            part(Control59; "BET FN OUT ORDERS Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Order Type Code"; Rec."Order Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type Code.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Blanket Order No.';
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Delivery Date.';
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoice recipient.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Catalog Code.';
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Distributive Channel.';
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
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Account No.';
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Of Shipping.';
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                }
                field("Consignee Name"; Rec."Consignee Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee Name.';
                }
                field("Consignee Address"; Rec."Consignee Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee Address.';
                }
                field("Consignee City"; Rec."Consignee City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee City.';
                }
                field("Consignee Post Code"; Rec."Consignee Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee Post Code.';
                }
                field("Remain Correction Indicator"; Rec."Remain Correction Indicator")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remain Correction Indicator.';
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Lines.';
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Order Quantity.';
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

                    trigger OnAction()
                    var
                        OUTORDERSMgt_LC: Codeunit "BET FN OUT ORDERS Mgt";
                        ExportOutOrdersToFileQst: Label 'Should OUT ORDERS %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutOrdersToFileQst, false, Rec."No.") then begin
                            OUTORDERSMgt_LC.AddORDERSToGlobalTempRec(Rec);
                            OUTORDERSMgt_LC.ExportGlobalTempRecToFile(true); //BEDAV BL 27.05.2016 true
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