/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079460 "BET FN IN ORDERS List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    Caption = 'IN ORDERs';
    CardPageId = "BET FN IN ORDERS";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN ORDERS Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN IN ORDERS Header" = r;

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
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Document created"; Rec."Document created")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Visible = false;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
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
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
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
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    Visible = false;
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    Visible = false;
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    Visible = false;
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    Visible = false;
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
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
                    Visible = false;
                }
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
                action("Check &IN ORDERS (Selection)")
                {
                    Caption = 'Check IN ORDERS (Selection)';
                    ToolTip = 'Check IN ORDERS (Selection)';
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
                        BETFNINORDERSHeader.Reset();
                        CurrPage.SetSelectionFilter(BETFNINORDERSHeader);

                        if ConfirmManagement.GetResponse(StrSubstNo(CheckQst, BETFNINORDERSHeader.Count(), Rec.TableCaption()), false) then begin
                            //INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

                            if BETFNEDISetup."ORDERS Message name" = '' then
                                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDERS Message name"));

                            RecordVariant := BETFNINORDERSHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."ORDERS Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Process IN ORDERS (Selection)")
                {
                    Caption = 'Process IN ORDERS (Selection)';
                    ToolTip = 'Process IN ORDERS (Selection)';
                    Image = NewDocument;
                    ShortcutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateSalesOrderQst: Label 'Create %1 Sales Orders?', Comment = '%1';
                        RecordVariant: Variant;
                    begin
                        BETFNINORDERSHeader.Reset();
                        CurrPage.SetSelectionFilter(BETFNINORDERSHeader);

                        if ConfirmManagement.GetResponse(StrSubstNo(CreateSalesOrderQst, BETFNINORDERSHeader.Count()), false) then begin
                            //INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

                            if BETFNEDISetup."ORDERS Message name" = '' then
                                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDERS Message name"));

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
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Check &IN ORDERS (Selection)_Promoted"; "Check &IN ORDERS (Selection)")
                {
                }
                actionref("&Process IN ORDERS (Selection)_Promoted"; "&Process IN ORDERS (Selection)")
                {
                }
            }
        }
    }
}