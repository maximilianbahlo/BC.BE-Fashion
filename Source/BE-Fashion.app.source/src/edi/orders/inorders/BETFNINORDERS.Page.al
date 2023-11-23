/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079458 "BET FN IN ORDERS"
{
    // BEDAV BL 05.04.2016 : interne Felder eingefügt (EDI Partner, Umlagerungsdeb., Keine Freigabe nach Auftragserstellung)
    // BEDAV BL 07.05.2016 : Auftragsart (variabel) eingefügt
    // BEDAV BL 08.05.2016 : Layout, Aktion Manuelles Archivieren
    // BEDAV BL 01.02.2017 : einheitliches Pagelayout für EDI Belege
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN ORDER';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDERS Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079205)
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
                    field("Has Error"; Rec."Has Error")
                    {
                        ToolTip = 'Specifies if the document has an error.';
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ToolTip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079207)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        ToolTip = 'Specifies if the Document has been created.';
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        ToolTip = 'Specifies the Document Creation Date.';
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        ToolTip = 'Specifies the Document Creation Time.';
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                        ToolTip = 'Specifies the Document Type.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ToolTip = 'Specifies the Document No.';
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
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
                        Enabled = false;
                        Visible = false;
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ToolTip = 'Specifies the Message Release.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                        ToolTip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ToolTip = 'Specifies the Sender ID.';
                        Enabled = false;
                    }
                }
            }
            part(Control59; "BET FN IN ORDERS Subpage")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Line No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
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
                    Enabled = false;
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ToolTip = 'Specifies the Message Function Code.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ToolTip = 'Specifies the GLN of the invoicing party.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ToolTip = 'Specifies the Price Catalog Code.';
                    Enabled = false;
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ToolTip = 'Specifies the GLN Distributive Channel.';
                    Enabled = false;
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ToolTip = 'Specifies the Purchasing Dept. Code.';
                    Enabled = false;
                    Visible = false;
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    ToolTip = 'Specifies the Contact Customer.';
                    Enabled = false;
                    Visible = false;
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    ToolTip = 'Specifies the Vendor Account No.';
                    Enabled = false;
                    Visible = false;
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ToolTip = 'Specifies the Valuta Date.';
                    Enabled = false;
                    Visible = false;
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    ToolTip = 'Specifies the Type Of Shipping.';
                    Enabled = false;
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ToolTip = 'Specifies the Carrier Name.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ToolTip = 'Specifies the Record Key 3.';
                    Visible = false;
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                    ToolTip = 'Specifies the Number of Lines.';
                    Visible = false;
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
                {
                    ToolTip = 'Specifies the Total Order Quantity.';
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ToolTip = 'Specifies the EDI Partner Description.';
                }
                field("Order Date (internal)"; Rec."Order Date (internal)")
                {
                    ToolTip = 'Specifies the Order Date (internal).';
                }
                field("First Delivery Date (internal)"; Rec."First Delivery Date (internal)")
                {
                    ToolTip = 'Specifies the First Delivery Date (internal).';
                }
                field("Last Delivery Date (internal)"; Rec."Last Delivery Date (internal)")
                {
                    ToolTip = 'Specifies the Last Delivery Date (internal).';
                    Enabled = false;
                    Visible = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ToolTip = 'Specifies the Ship-to Code.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Transfer Customer"; Rec."Transfer Customer")
                {
                    ToolTip = 'Specifies if the customer is a transfer customer.';
                }
                field("No Sales Order Relase"; Rec."No Sales Order Relase")
                {
                    ToolTip = 'Specifies the No Sales Order Relase.';
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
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
                action("Check &IN ORDERS")
                {
                    Caption = 'Check IN ORDERS';
                    ToolTip = 'Check IN ORDERS';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CheckQst: Label 'Check %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if ConfirmManagement.GetResponse(StrSubstNo(CheckQst, Rec.TableCaption(), Rec."No."), false) then
                            INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                        CurrPage.Update(false);
                    end;
                }
                action("&Verarbeite IN ORDERS")
                {
                    Caption = 'Verarbeite IN ORDERS';
                    ToolTip = 'Verarbeite IN ORDERS';
                    Image = NewDocument;
                    ShortcutKey = 'Ctrl+2';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22594 Pending removal - action will be replaced by new action Process IN ORDERS';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateSalesOrderQst: Label 'Create a Sales Order from %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateSalesOrderQst, Rec.TableCaption(), Rec."No."), false) then
                            INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                    end;
                }
                action("&Process IN ORDERS")
                {
                    Caption = 'Process IN ORDERS';
                    ToolTip = 'Process IN ORDERS';
                    Image = NewDocument;
                    ShortcutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateSalesOrderQst: Label 'Create a Sales Order from %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateSalesOrderQst, Rec.TableCaption(), Rec."No."), false) then
                            INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    ToolTip = 'Archive Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        RecRef_LTR.GetTable(INORDERSHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
            }
            action(DownloadFile)
            {
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Check &IN ORDERS_Promoted"; "Check &IN ORDERS")
                {
                }
#pragma warning disable AL0432
                actionref("&Verarbeite IN ORDERS_Promoted"; "&Verarbeite IN ORDERS")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22594 Pending removal - action will be replaced by new action Process IN ORDERS';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("&Process IN ORDERS_Promoted"; "&Process IN ORDERS")
                {
                }
            }
        }
    }
}