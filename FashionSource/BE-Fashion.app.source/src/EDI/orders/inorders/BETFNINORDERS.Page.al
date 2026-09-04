/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079458 "BET FN IN ORDERS"
{

    Caption = 'IN ORDER';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDERS Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN IN ORDERS Header" = r;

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
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                    }
                }
                group(Control5079207)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                    }
                    field("Document No."; Rec."Document No.")
                    {
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                    }
                    field("Message Version"; Rec."Message Version")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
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
                }
                field("Order Type Code"; Rec."Order Type Code")
                {
                }
                field("Order No."; Rec."Order No.")
                {
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    Enabled = false;
                    Visible = false;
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
                    Enabled = false;
                    Visible = false;
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; Rec."Record Key 3")
                {
                    Visible = false;
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                    Visible = false;
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
                {
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("Order Date (internal)"; Rec."Order Date (internal)")
                {
                }
                field("First Delivery Date (internal)"; Rec."First Delivery Date (internal)")
                {
                }
                field("Last Delivery Date (internal)"; Rec."Last Delivery Date (internal)")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Transfer Customer"; Rec."Transfer Customer")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48036 Pending removal - replaced by field "Transf./ Shadow Loc. Customer" (will be removed in 30.2)';
                    ObsoleteTag = '28.2';
                }
                field("Transf./ Shadow Loc. Customer"; Rec."Transf./ Shadow Loc. Customer")
                {
                }
                field("No Sales Order Relase"; Rec."No Sales Order Relase")
                {
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("Event No."; Rec."Event No.")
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
                action("Check &IN ORDERS")
                {
                    Caption = 'Check IN ORDERS';
                    ToolTip = 'Check IN ORDERS';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CheckQst: Label 'Check %1 %2?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(CheckQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);
                            if BETFNEDISetup."ORDERS Message name" = '' then
                                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDERS Message name"));

                            BETFNINORDERSHeader := Rec;
                            BETFNINORDERSHeader.SetRecFilter();

                            RecordVariant := BETFNINORDERSHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."ORDERS Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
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
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateSalesOrderQst: Label 'Create a Sales Order from %1 %2?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateSalesOrderQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);
                            if BETFNEDISetup."ORDERS Message name" = '' then
                                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDERS Message name"));

                            BETFNINORDERSHeader := Rec;
                            BETFNINORDERSHeader.SetRecFilter();

                            RecordVariant := BETFNINORDERSHeader;
                            BETFNINEDIMessageMgt.Process(BETFNEDISetup."ORDERS Message name", RecordVariant, true, false, false);

                            if Rec.Find('=') then;
                        end;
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
                    if Rec."File Name (Archive)" <> '' then
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name (Archive)")
                    else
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
                actionref("&Process IN ORDERS_Promoted"; "&Process IN ORDERS")
                {
                }
            }
        }
    }
}