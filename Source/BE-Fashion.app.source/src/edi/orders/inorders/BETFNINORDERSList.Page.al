/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079460 "BET FN IN ORDERS List"
{
    // BEDAV BL 07.04.2016 : Aktionen bearbeitet
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN ORDERs';
    CardPageID = "BET FN IN ORDERS";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN ORDERS Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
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
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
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
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Account No.';
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Blanket Order No.';
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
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
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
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
                    Visible = false;
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                    Visible = false;
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Catalog Code.';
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
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Customer.';
                    Visible = false;
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                    Visible = false;
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Of Shipping.';
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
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
                    Visible = false;
                }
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
                action("Check &IN ORDERS (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Check IN ORDERS (Selection)';
                    ToolTip = 'Check IN ORDERS (Selection)';
                    Image = Approve;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        CheckQst: Label 'Check %1 %2?', Comment = '%1 %2';
                    begin
                        //BEDAV BL 07.04.2016
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if INORDERSHeader_LT.FindSet(true) then
                            if Confirm(CheckQst, false, INORDERSHeader_LT.Count(), Rec.TableCaption()) then
                                INORDERSMgt_LC.BatchCheckINORDERS(INORDERSHeader_LT);
                        CurrPage.Update(false);

                        /*statt:
                        if Confirm(Text001_L,false,TABLECAPTION) then begin
                          CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                          if INORDERSHeader_LT.FindSet(true) then begin
                            repeat
                              INORDERSMgt_LC.CheckINORDERS(INORDERSHeader_LT);
                            until INORDERSHeader_LT.Next() = 0;
                          end;
                        end;
                        CurrPage.Update(false);
                        */

                    end;
                }
                action("&Verarbeite IN ORDERS (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Verarbeite IN ORDERS (Selection)';
                    ToolTip = 'Verarbeite IN ORDERS (Selection)';
                    Image = NewDocument;
                    ShortCutKey = 'Ctrl+2';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22595 Pending removal - action will be replaced by new action Process IN ORDERS (Selection)';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        CreateSalesOrderQst: Label 'Create %1 Sales Orders?', Comment = '%1';
                    begin
                        //BEDAV BL 07.04.2016
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if INORDERSHeader_LT.FindSet(true) then
                            if Confirm(CreateSalesOrderQst, false, INORDERSHeader_LT.Count()) then
                                INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                        CurrPage.Update(false);

                        /*statt:
                        if Confirm(Text001_L,false,TABLECAPTION) then begin
                          CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                          if INORDERSHeader_LT.FindSet(true) then begin
                            repeat
                              INORDERSMgt_LC.CreateSalesOrderFromINORDERS(INORDERSHeader_LT);
                            until INORDERSHeader_LT.Next() = 0;
                          end;
                        end;
                        CurrPage.Update(false);
                        */

                    end;
                }
                action("&Process IN ORDERS (Selection)")
                {
                    ApplicationArea = All;
                    Caption = 'Process IN ORDERS (Selection)';
                    ToolTip = 'Process IN ORDERS (Selection)';
                    Image = NewDocument;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
                        INORDERSMgt_LC: Codeunit "BET FN IN ORDERS Mgt";
                        CreateSalesOrderQst: Label 'Create %1 Sales Orders?', Comment = '%1';
                    begin
                        //BEDAV BL 07.04.2016
                        CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                        if INORDERSHeader_LT.FindSet(true) then
                            if Confirm(CreateSalesOrderQst, false, INORDERSHeader_LT.Count()) then
                                INORDERSMgt_LC.BatchProcessInORDERS(INORDERSHeader_LT, false);
                        CurrPage.Update(false);

                        /*statt:
                        if Confirm(Text001_L,false,TABLECAPTION) then begin
                          CurrPage.SetSelectionFilter(INORDERSHeader_LT);
                          if INORDERSHeader_LT.FindSet(true) then begin
                            repeat
                              INORDERSMgt_LC.CreateSalesOrderFromINORDERS(INORDERSHeader_LT);
                            until INORDERSHeader_LT.Next() = 0;
                          end;
                        end;
                        CurrPage.Update(false);
                        */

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
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Check &IN ORDERS (Selection)_Promoted"; "Check &IN ORDERS (Selection)")
                {
                }
#pragma warning disable AL0432
                actionref("&Verarbeite IN ORDERS (Selection)_Promoted"; "&Verarbeite IN ORDERS (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22595 Pending removal - action will be replaced by new action Process IN ORDERS (Selection)';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("&Process IN ORDERS (Selection)_Promoted"; "&Process IN ORDERS (Selection)")
                {
                }
            }
        }
    }
}