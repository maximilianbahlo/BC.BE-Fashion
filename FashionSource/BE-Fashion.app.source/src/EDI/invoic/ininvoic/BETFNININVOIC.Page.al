/// <summary>
/// 
/// 
/// Modules: [edi]
/// </summary>
page 5079489 "BET FN IN INVOIC"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'IN INVOIC';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN INVOIC Header";
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN INVOIC Header" = r,
                      tabledata "Purchase Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        Editable = false;
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        Editable = false;
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        Editable = false;
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        Editable = false;
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                    }
                    field("Document No."; Rec."Document No.")
                    {
                    }
                    field("Posted Document No."; Rec."Posted Document No.")
                    {
                    }
                    field("Sum Quantity Difference"; Rec."Sum Quantity Difference")
                    {
                    }
                    field("Sum Amount Difference"; Rec."Sum Amount Difference")
                    {
                    }
                }
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        Editable = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                    }
                }
            }
            part(Control1000000042; "BET FN IN INVOIC Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("Buy-from Vendor No. (int.)"; Rec."Buy-from Vendor No. (int.)")
                {
                }
                field("Buy-From Vendor Name (int.)"; Rec."Buy-From Vendor Name (int.)")
                {
                }
                field("Pay-to Vendor No. (int.)"; Rec."Pay-to Vendor No. (int.)")
                {
                }
                field("Consignment Vendor (int.)"; Rec."Consignment Vendor (int.)")
                {
                }
                field("Invoice Date (internal)"; Rec."Invoice Date (internal)")
                {
                }
                field("Valuta Date (internal)"; Rec."Valuta Date (internal)")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
                field("Charge % 1 (internal)"; Rec."Charge % 1 (internal)")
                {
                }
                field("Charge Amount 1 (internal)"; Rec."Charge Amount 1 (internal)")
                {
                }
                field("Charge % 2 (internal)"; Rec."Charge % 2 (internal)")
                {
                }
                field("Charge Amount 2 (internal)"; Rec."Charge Amount 2 (internal)")
                {
                }
                field("Charge % 3 (internal)"; Rec."Charge % 3 (internal)")
                {
                }
                field("Charge Amount 3 (internal)"; Rec."Charge Amount 3 (internal)")
                {
                }
                field("Payable Amount (int.)"; Rec."Payable Amount (int.)")
                {
                }
                field("Referring Document No. (int.)"; Rec."Referring Document No. (int.)")
                {
                }
                field("Consignment Invoice (int.)"; Rec."Consignment Invoice (int.)")
                {
                }
                field("Amount all Doc. (int.)"; Rec."Amount all Doc. (int.)")
                {
                }
                field("Amount Diff. all Doc. (int.)"; Rec."Amount Diff. all Doc. (int.)")
                {
                }
                field("Amount Diff. % all Doc. (int.)"; Rec."Amount Diff. % all Doc. (int.)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purchase Invoice"; Rec."Create Purchase Invoice")
                {
                }
                field("Create Purchase Cr. Memo"; Rec."Create Purchase Cr. Memo")
                {
                }
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("INVOIC Document Type"; Rec."INVOIC Document Type")
                {
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                }
                field("Invoice Date"; Rec."Invoice Date")
                {
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    Visible = false;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    Visible = false;
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    Visible = false;
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("VAT ID Vendor"; Rec."VAT ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    Visible = false;
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                    Visible = false;
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                Editable = false;
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    Visible = false;
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    Visible = false;
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    Visible = false;
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    Visible = false;
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    Visible = false;
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    Visible = false;
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    Visible = false;
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    Visible = false;
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                Editable = false;
                field("VAT %"; Rec."VAT %")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                    Visible = false;
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    Visible = false;
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                    Visible = false;
                }
                field("Payment Target Days"; Rec."Payment Target Days")
                {
                }
                field("Payment Target Date"; Rec."Payment Target Date")
                {
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                }
                field("Statement No."; Rec."Statement No.")
                {
                }
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                    Visible = false;
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                    Visible = false;
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                    Visible = false;
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                    Visible = false;
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                    Visible = false;
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                    Visible = false;
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                    Visible = false;
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                    Visible = false;
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                    Visible = false;
                }
            }
            group(Sum)
            {
                Caption = 'Sum';
                field("Record Key 3"; Rec."Record Key 3")
                {
                }
                field("Line Amount Sum"; Rec."Line Amount Sum")
                {
                    Visible = false;
                }
                field("Charge Amount Sum"; Rec."Charge Amount Sum")
                {
                    Visible = false;
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    Visible = false;
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                    Visible = false;
                }
                field("Payable Amount"; Rec."Payable Amount")
                {
                }
                field("Discount Base Amount"; Rec."Discount Base Amount")
                {
                    Visible = false;
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                    Visible = false;
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                    Visible = false;
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("VAT Base Amount VAT % 1"; Rec."VAT Base Amount VAT % 1")
                {
                    Visible = false;
                }
                field("VAT Base Amount VAT % 2"; Rec."VAT Base Amount VAT % 2")
                {
                    Visible = false;
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("Import Date"; Rec."Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    Editable = false;
                }
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part("EDI Error Code Header FactBox"; "BET FN EDI Error Code FactBox")
            {
                Caption = 'EDI Error Code Header FactBox';
                SubPageLink = "Source Type" = const(5079475),
                              "Source No." = field("No."),
                              "Source Line No." = const(0);
            }
            part("EDI Error Code Subfrom FactBox"; "BET FN EDI Error Code FactBox")
            {
                Caption = 'EDI Error Code Lines FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = const(5079476),
                              "Source No." = field("Document No."),
                              "Source Line No." = field("Line No.");
            }
            part("EDI Item Information"; "BET FN EDI GTIN Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = "Reference No." = field("EAN (internal)");
                SubPageView = where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            }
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
                action("Check &IN INVOIC")
                {
                    Caption = 'Check IN INVOIC';
                    ToolTip = 'Check IN INVOIC';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        Clear(ININVOICMgt_GC);
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //ININVOICMgt_GC.CheckININVOIC(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("INVOIC Message name");

                            BETFNININVOICHeader := Rec;
                            BETFNININVOICHeader.SetRecFilter();

                            RecordVariant := BETFNININVOICHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVOIC Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Process IN INVOIC")
                {
                    Caption = 'Process IN INVOIC';
                    ToolTip = 'Process IN INVOIC';
                    Image = New;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        RecordVariant: Variant;
                    begin
                        //Clear(ININVOICMgt_GC);
                        //ININVOICMgt_GC.ProcessInINVOIC(Rec, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVOIC Message name");

                        BETFNININVOICHeader := Rec;
                        BETFNININVOICHeader.SetRecFilter();

                        RecordVariant := BETFNININVOICHeader;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVOIC Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    ToolTip = 'Archive Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                        RecRef_LTR.GetTable(ININVOICHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
                action("Open Document")
                {
                    Caption = 'Open Document';
                    ToolTip = 'Open Document.';
                    Image = OpenJournal;

                    trigger OnAction()
                    var
                        PurchaseHeader_LT: Record "Purchase Header";
                    begin
                        Clear(ININVOICMgt_GC);
                        if Rec."Create Purchase Invoice" then
                            ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::Invoice)
                        else
                            ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::"Credit Memo");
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
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Check &IN INVOIC_Promoted"; "Check &IN INVOIC")
                {
                }
                actionref("&Process IN INVOIC_Promoted"; "&Process IN INVOIC")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Documents', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref("Open Document_Promoted"; "Open Document")
                {
                }
            }
        }
    }

    var
        ININVOICMgt_GC: Codeunit "BET FN IN INVOIC Mgt";
}