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
                    field("Has Error"; Rec."Has Error")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document has an error.';
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079207)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Document has been created.';
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Date.';
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Time.';
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Type.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No.';
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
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
                        Enabled = false;
                        Visible = false;
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Release.';
                        Enabled = false;
                        Visible = false;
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
                        Enabled = false;
                    }
                }
            }
            part(Control59; "BET FN IN ORDERS Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                SubPageView = SORTING("Document No.", "Line No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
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
                    Enabled = false;
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Catalog Code.';
                    Enabled = false;
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Distributive Channel.';
                    Enabled = false;
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Enabled = false;
                    Visible = false;
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Customer.';
                    Enabled = false;
                    Visible = false;
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Account No.';
                    Enabled = false;
                    Visible = false;
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                    Enabled = false;
                    Visible = false;
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Of Shipping.';
                    Enabled = false;
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                    Visible = false;
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Lines.';
                    Visible = false;
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Order Quantity.';
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Order Date (internal)"; Rec."Order Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date (internal).';
                }
                field("First Delivery Date (internal)"; Rec."First Delivery Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date (internal).';
                }
                field("Last Delivery Date (internal)"; Rec."Last Delivery Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Delivery Date (internal).';
                    Enabled = false;
                    Visible = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Transfer Customer"; Rec."Transfer Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer is a transfer customer.';
                }
                field("No Sales Order Relase"; Rec."No Sales Order Relase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Sales Order Relase.';
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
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
                Caption = 'Functions';
                action("Check &IN ORDERS")
                {
                    ApplicationArea = All;
                    Caption = 'Check IN ORDERS';
                    ToolTip = 'Check IN ORDERS';
                    Image = Approve;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        CheckQst: Label 'Check %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if Confirm(CheckQst, false, Rec.TableCaption(), Rec."No.") then
                            INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                        CurrPage.Update(false);
                    end;
                }
                action("&Verarbeite IN ORDERS")
                {
                    ApplicationArea = All;
                    Caption = 'Verarbeite IN ORDERS';
                    ToolTip = 'Verarbeite IN ORDERS';
                    Image = NewDocument;
                    ShortCutKey = 'Ctrl+2';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22594 Pending removal - action will be replaced by new action Process IN ORDERS';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        CreateSalesOrderQst: Label 'Create a Sales Order from %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if Confirm(CreateSalesOrderQst, false, Rec.TableCaption(), Rec."No.") then
                            INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                    end;
                }
                action("&Process IN ORDERS")
                {
                    ApplicationArea = All;
                    Caption = 'Process IN ORDERS';
                    ToolTip = 'Process IN ORDERS';
                    Image = NewDocument;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        CreateSalesOrderQst: Label 'Create a Sales Order from %1 %2?', Comment = '%1 %2';
                    begin
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if Confirm(CreateSalesOrderQst, false, Rec.TableCaption(), Rec."No.") then
                            INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                    end;
                }
                action("Archive Document manually")
                {
                    ApplicationArea = All;
                    Caption = 'Archive Document manually';
                    Tooltip = 'Archive Document manually';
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
                ApplicationArea = All;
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