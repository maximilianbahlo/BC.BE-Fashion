page 5079458 "IN ORDERS"
{
    // BEDAV BL 05.04.2016 : interne Felder eingefügt (EDI Partner, Umlagerungsdeb., Keine Freigabe nach Auftragserstellung)
    // BEDAV BL 07.05.2016 : Auftragsart (variabel) eingefügt
    // BEDAV BL 08.05.2016 : Layout, Aktion Manuelles Archivieren
    // BEDAV BL 01.02.2017 : einheitliches Pagelayout für EDI Belege
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN ORDERS';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN ORDERS Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Has Error"; "Has Error")
                    {
                    }
                    field("Error Text"; "Error Text")
                    {
                    }
                }
                group(Control5079207)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                    }
                    field("Document Type"; "Document Type")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                    }
                    field("Message Name"; "Message Name")
                    {
                    }
                    field("Message Version"; "Message Version")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("Message Release"; "Message Release")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                        Enabled = false;
                    }
                }
            }
            part(Control59; "IN ORDERS Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Line No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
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
                    Enabled = false;
                    Visible = false;
                }
                field("Message Function Code"; "Message Function Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                }
                field("First Delivery Date"; "First Delivery Date")
                {
                }
                field("Last Delivery Date"; "Last Delivery Date")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("Price Catalog Code"; "Price Catalog Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Contact Customer"; "Contact Customer")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Vendor Account No."; "Vendor Account No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Valuta Date"; "Valuta Date")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Type Of Shipping"; "Type Of Shipping")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Carrier Name"; "Carrier Name")
                {
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; "Record Key 3")
                {
                    Visible = false;
                }
                field("Number of Lines"; "Number of Lines")
                {
                    Visible = false;
                }
                field("Total Order Quantity"; "Total Order Quantity")
                {
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("Order Date (internal)"; "Order Date (internal)")
                {
                }
                field("First Delivery Date (internal)"; "First Delivery Date (internal)")
                {
                }
                field("Last Delivery Date (internal)"; "Last Delivery Date (internal)")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Transfer Customer"; "Transfer Customer")
                {
                }
                field("No Sales Order Relase"; "No Sales Order Relase")
                {
                }
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("File Name"; "File Name")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Event No."; "Event No.")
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
                action("Check &IN ORDERS")
                {
                    Caption = 'Check &IN ORDERS';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "IN ORDERS Mgt.";
                        CheckQst: Label 'Check %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if Confirm(CheckQst, false, TableCaption(), "No.") then
                            INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                        CurrPage.Update(false);
                    end;
                }
                action("&Verarbeite IN ORDERS")
                {
                    Caption = '&Verarbeite IN ORDERS';
                    Image = NewDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "IN ORDERS Mgt.";
                        CreateSalesOrderQst: Label 'Create a Sales Order from %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if Confirm(CreateSalesOrderQst, false, TableCaption(), "No.") then
                            INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "IN ORDERS Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        RecRef_LTR.GetTable(INORDERSHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
            }
        }
    }
}

