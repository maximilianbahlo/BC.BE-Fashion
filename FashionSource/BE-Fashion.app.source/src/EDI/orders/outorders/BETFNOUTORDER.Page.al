/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079461 "BET FN OUT ORDER"
{

    Caption = 'OUT ORDER';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT ORDERS Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source No."; Rec."Source No.")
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
            }
            part(Control59; "BET FN OUT ORDERS Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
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
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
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
            }
            group("Sum")
            {
                Caption = 'Sum';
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
                action("&Export to file")
                {
                    Caption = 'Export to file';
                    ToolTip = 'Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTORDERSMgt_LC: Codeunit "BET FN OUT ORDERS Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutOrdersToFileQst: Label 'Should OUT ORDERS %1 be exported to file?', Comment = '%1';
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(ExportOutOrdersToFileQst, Rec."No."), false) then begin
                            OUTORDERSMgt_LC.AddORDERSToGlobalTempRec(Rec);
                            OUTORDERSMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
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
                    BETFNEDIMgt.DownloadExportFile(Rec."File Name");
                end;
            }
            action("Reexport to file")
            {
                Caption = 'Re-export to file';
                ToolTip = 'This action will reset the File Created flag re-enabling export to file.';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                    BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    RecordVariant: Variant;
                    ReExportToFileQst: Label 'This action will reset the File Created flag.\Re-exporting might cause problems.\Do you want to re-enable export to file?';
                begin
                    if not ConfirmManagement.GetResponse(ReExportToFileQst, false) then
                        exit;

                    BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);
                    if BETFNEDISetup."ORDERS Message name" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDERS Message name"));

                    RecordVariant := Rec;
                    BETFNOUTEDIMessageMgt.ResetForNewExport(BETFNEDISetup."ORDERS Message name", RecordVariant);
                    Rec := RecordVariant;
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
                actionref(ReexportToFile_Promoted; "Reexport to file")
                {
                }
            }
        }
    }
}