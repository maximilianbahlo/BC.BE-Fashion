page 5079461 "OUT ORDERS"
{
    // BEDAV BL 27.05.2016 : Aktion "Exportiere in Datei"
    // beterna BL 30.07.2018 : Layout

    Caption = 'OUT ORDERS';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT ORDERS Header";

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
            }
            part(Control59; "OUT ORDERS Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Order Type Code"; "Order Type Code")
                {
                }
                field("Order No."; "Order No.")
                {
                }
                field("Blanket Order No."; "Blanket Order No.")
                {
                }
                field("Message Function Code"; "Message Function Code")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("First Delivery Date"; "First Delivery Date")
                {
                }
                field("Last Delivery Date"; "Last Delivery Date")
                {
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                }
                field("GLN Customer"; "GLN Customer")
                {
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                }
                field("Price Catalog Code"; "Price Catalog Code")
                {
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                field("Currency Code"; "Currency Code")
                {
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                }
                field("Contact Customer"; "Contact Customer")
                {
                }
                field("Vendor Account No."; "Vendor Account No.")
                {
                }
                field("Valuta Date"; "Valuta Date")
                {
                }
                field("Type Of Shipping"; "Type Of Shipping")
                {
                }
                field("Carrier Name"; "Carrier Name")
                {
                }
                field("Consignee Name"; "Consignee Name")
                {
                }
                field("Consignee Address"; "Consignee Address")
                {
                }
                field("Consignee City"; "Consignee City")
                {
                }
                field("Consignee Post Code"; "Consignee Post Code")
                {
                }
                field("Remain Correction Indicator"; "Remain Correction Indicator")
                {
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; "Record Key 3")
                {
                }
                field("Number of Lines"; "Number of Lines")
                {
                }
                field("Total Order Quantity"; "Total Order Quantity")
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
                        OUTORDERSMgt_LC: Codeunit "OUT ORDERS Mgt.";
                        ExportOutOrdersToFileQst: Label 'Should OUT ORDERS %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutOrdersToFileQst, false, "No.") then begin
                            OUTORDERSMgt_LC.AddORDERSToGlobalTempRec(Rec);
                            OUTORDERSMgt_LC.ExportGlobalTempRecToFile(true); //BEDAV BL 27.05.2016 TRUE
                        end;
                    end;
                }
            }
        }
    }
}

