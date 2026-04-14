/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079475 "BET FN IN INVOIC Header"
{

    Caption = 'IN INVOIC Header';
    DrillDownPageId = "BET FN IN INVOIC List";
    LookupPageId = "BET FN IN INVOIC List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN INVOIC Header Ext" = rd,
                      tabledata "BET FN IN INVOIC Line" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if document has an error.';
        }
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079475),
                                                                                       "Source No." = field("No."),
                                                                                       "Source Line No." = const(0)));
            Caption = 'Error Text';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
            ToolTip = 'Specifies if the Document has been created.';
        }
#pragma warning disable PC0020
        field(7; "Document Type"; Enum "Sales Document Type")
#pragma warning restore PC0020
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(9; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
            ToolTip = 'Specifies the Document Creation Date.';
        }
        field(10; "Import Date"; Date)
        {
            Caption = 'Import Date';
            ToolTip = 'Specifies the Import Date.';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(14; "Document Creation Time"; Time)
        {
            Caption = 'Document Creation Time';
            ToolTip = 'Specifies the Document Creation Time.';
        }
        field(15; "Import Time"; Time)
        {
            Caption = 'Import Time';
            ToolTip = 'Specifies the Import Time.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
            ToolTip = 'Specifies the Event No.';
        }
        field(17; "Sum Quantity Difference"; Decimal)
        {

            CalcFormula = sum("BET FN IN INVOIC Line"."Quantity Difference" where("Document No." = field("No."),
                                                                            "Has Quantity Difference" = const(true)));
            Caption = 'Sum Quantity Difference';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sum Quantity Difference.';
        }
        field(18; "Sum Amount Difference"; Decimal)
        {

            CalcFormula = sum("BET FN IN INVOIC Line"."Amount Difference" where("Document No." = field("No."),
                                                                          "Has Amount Difference" = const(true)));
            Caption = 'Sum Amount Difference';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sum Amount Difference.';
        }
        field(19; "Posted Document No."; Code[20])
        {
            Caption = 'Posted Document No.';
            TableRelation = if ("Document Type" = const(Invoice)) "Purch. Inv. Header"."No."
            else
            if ("Document Type" = const("Credit Memo")) "Purch. Cr. Memo Hdr."."No.";
            ToolTip = 'Specifies the Posted Document No.';
        }

        field(20; "File Name (Archive)"; Text[2048])
        {
            Caption = 'File Name (Archive)';
            ToolTip = 'Specifies the archived File Name.';
        }
        field(101; "Invoice Date (internal)"; Date)
        {
            Caption = 'Invoice Date (internal)';
            ToolTip = 'Specifies the Invoice Date (internal).';
        }
        field(102; "Valuta Date (internal)"; Date)
        {
            Caption = 'Valuta Date (internal)';
            ToolTip = 'Specifies the Valuta Date (internal).';
        }
        field(103; "Buy-from Vendor No. (int.)"; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No. (internal).';
        }
        field(104; "Pay-to Vendor No. (int.)"; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Pay-to Vendor No. (internal).';
        }
        field(105; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (internal).';
        }
        field(106; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(107; "Charge % 1 (internal)"; Decimal)
        {
            Caption = 'Charge % 1 (internal)';
            ToolTip = 'Specifies the Charge % 1 (internal).';
        }
        field(108; "Charge Amount 1 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 1 (internal)';
            ToolTip = 'Specifies the Charge Amount 1 (internal).';
        }
        field(109; "Charge % 2 (internal)"; Decimal)
        {
            Caption = 'Charge % 2 (internal)';
            ToolTip = 'Specifies the Charge % 2 (internal).';
        }
        field(110; "Charge Amount 2 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 2 (internal)';
            ToolTip = 'Specifies the Charge Amount 2 (internal).';
        }
        field(111; "Charge % 3 (internal)"; Decimal)
        {
            Caption = 'Charge % 3 (internal)';
            ToolTip = 'Specifies the Charge % 3 (internal).';
        }
        field(112; "Charge Amount 3 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 3 (internal)';
            ToolTip = 'Specifies the Charge Amount 3 (internal).';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            ToolTip = 'Specifies the Message Name.';
        }
        field(1003; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
            ToolTip = 'Specifies the Receiver ID.';
        }
        field(1004; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
            ToolTip = 'Specifies the Sender ID.';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "INVOIC Document Type"; Text[3])
        {
            Caption = 'INVOIC Document Type';
            ToolTip = 'Specifies the INVOIC Document Type.';
        }
        field(2003; "Invoice No."; Text[35])
        {
            Caption = 'Invoice No.';
            ToolTip = 'Specifies the Invoice No.';
        }
        field(2004; "Invoice Date"; Text[8])
        {
            Caption = 'Invoice Date';
            ToolTip = 'Specifies the Invoice Date.';
        }
        field(2005; "Valuta Date"; Text[8])
        {
            Caption = 'Valuta Date';
            ToolTip = 'Specifies the Valuta Date.';
        }
        field(2006; "Delivery Receipt No."; Text[35])
        {
            Caption = 'Delivery Receipt No.';
            ToolTip = 'Specifies the Delivery Receipt No.';
        }
        field(2007; "Customer Order No."; Text[35])
        {
            Caption = 'Customer Order No.';
            ToolTip = 'Specifies the Customer Order No.';
        }
        field(2008; "Invoice No. Ref. Credit Memo"; Text[35])
        {
            Caption = 'Invoice No. Ref. Credit Memo';
            ToolTip = 'Specifies the "Invoice No. Ref. Credit Memo".';
        }
        field(2009; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
            ToolTip = 'Specifies the GLN of the customer.';
        }
        field(2010; "VAT ID Customer"; Text[14])
        {
            Caption = 'VAT ID Customer';
            ToolTip = 'Specifies the VAT ID of the customer.';
        }
        field(2011; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
            ToolTip = 'Specifies the GLN of the vendor.';
        }
        field(2012; "VAT ID Vendor"; Text[14])
        {
            Caption = 'VAT ID Vendor';
            ToolTip = 'Specifies the VAT ID of the vendor.';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            Caption = 'GLN Consignee';
            ToolTip = 'Specifies the GLN of the consignee.';
        }
        field(2014; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
            ToolTip = 'Specifies the GLN of the invoice recipient.';
        }
        field(2015; "VAT ID Invoice Recipient"; Text[14])
        {
            Caption = 'VAT ID Invoice Recipient';
            ToolTip = 'Specifies the VAT ID of the Invoice Recipient.';
        }
        field(2016; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'GLN Invoicing Party';
            ToolTip = 'Specifies the GLN of the invoicing party.';
        }
        field(2017; "VAT ID Invoicing Party"; Text[14])
        {
            Caption = 'VAT ID Invoicing Party';
            ToolTip = 'Specifies the VAT ID of the invoicing party.';
        }
        field(2018; "VAT %"; Text[7])
        {
            Caption = 'VAT %';
            ToolTip = 'Specifies the VAT %.';
        }
        field(2019; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(2020; "No. of Days for Discount 1"; Text[3])
        {
            Caption = 'No. of Days for Discount 1';
            ToolTip = 'Specifies the number of Days for Discount 1.';
        }
        field(2021; "Discount % 1"; Text[9])
        {
            Caption = 'Discount % 1';
            ToolTip = 'Specifies the Discount % 1.';
        }
        field(2022; "Transport Type Code"; Text[3])
        {
            Caption = 'Transport Type Code';
            ToolTip = 'Specifies the Transport Type Code.';
        }
        field(2023; "Means of Transport Type Code"; Text[8])
        {
            Caption = 'Means of Transport Type Code';
            ToolTip = 'Specifies the Means of Transport Type Code.';
        }
        field(2024; "Carrier Name"; Text[35])
        {
            Caption = 'Carrier Name';
            ToolTip = 'Specifies the Carrier Name.';
        }
        field(2025; "Shipment Methods INCOTERMS"; Text[3])
        {
            Caption = 'Shipment Methods INCOTERMS';
            ToolTip = 'Specifies the Shipment Methods INCOTERMS.';
        }
        field(2026; "Charge Sign 1"; Text[3])
        {
            Caption = 'Charge Sign 1';
            ToolTip = 'Specifies the Charge Sign 1.';
        }
        field(2027; "Calculation Sequence Index 1"; Text[3])
        {
            Caption = 'Calculation Sequence Index 1';
            ToolTip = 'Specifies the Calculation Sequence Index 1.';
        }
        field(2028; "Charge % 1"; Text[9])
        {
            Caption = 'Charge % 1';
            ToolTip = 'Specifies the Charge % 1.';
        }
        field(2029; "Charge Amount 1"; Text[20])
        {
            Caption = 'Charge Amount 1';
            ToolTip = 'Specifies the Charge Amount 1.';
        }
        field(2030; "Charge Sign 2"; Text[3])
        {
            Caption = 'Charge Sign 2';
            ToolTip = 'Specifies the Charge Sign 2.';
        }
        field(2031; "Calculation Sequence Index 2"; Text[3])
        {
            Caption = 'Calculation Sequence Index 2';
            ToolTip = 'Specifies the Calculation Sequence Index 2.';
        }
        field(2032; "Charge % 2"; Text[9])
        {
            Caption = 'Charge % 2';
            ToolTip = 'Specifies the Charge % 2.';
        }
        field(2033; "Charge Amount 2"; Text[20])
        {
            Caption = 'Charge Amount 2';
            ToolTip = 'Specifies the Charge Amount 2.';
        }
        field(2034; "Charge Sign 3"; Text[3])
        {
            Caption = 'Charge Sign 3';
            ToolTip = 'Specifies the Charge Sign 3.';
        }
        field(2035; "Calculation Sequence Index 3"; Text[3])
        {
            Caption = 'Calculation Sequence Index 3';
            ToolTip = 'Specifies the Calculation Sequence Index 3.';
        }
        field(2036; "Charge % 3"; Text[9])
        {
            Caption = 'Charge % 3';
            ToolTip = 'Specifies the Charge % 3.';
        }
        field(2037; "Charge Amount 3"; Text[20])
        {
            Caption = 'Charge Amount 3';
            ToolTip = 'Specifies the Charge Amount 3.';
        }
        field(2038; "Discount Date 1"; Text[8])
        {
            Caption = 'Discount Date 1';
            ToolTip = 'Specifies the Discount Date 1.';
        }
        field(2039; "Discount Amount 1"; Text[20])
        {
            Caption = 'Discount Amount 1';
            ToolTip = 'Specifies the Discount Amount 1.';
        }
        field(2040; "No. of Days for Discount 2"; Text[3])
        {
            Caption = 'No. of Days for Discount 2';
            ToolTip = 'Specifies the number of Days for Discount 2.';
        }
        field(2041; "Discount % 2"; Text[9])
        {
            Caption = 'Discount % 2';
            ToolTip = 'Specifies the Discount % 2.';
        }
        field(2042; "Discount Date 2"; Text[8])
        {
            Caption = 'Discount Date 2';
            ToolTip = 'Specifies the Discount Date 2.';
        }
        field(2043; "Discount Amount 2"; Text[20])
        {
            Caption = 'Discount Amount 2';
            ToolTip = 'Specifies the Discount Amount 2.';
        }
        field(2044; "Payment Target Days"; Text[3])
        {
            Caption = 'Payment Target Days';
            ToolTip = 'Specifies the Payment Target Days.';
        }
        field(2045; "Payment Target Date"; Text[8])
        {
            Caption = 'Payment Target Date';
            ToolTip = 'Specifies the Payment Target Date.';
        }
        field(2046; "Valuta Days"; Text[3])
        {
            Caption = 'Valuta Days';
            ToolTip = 'Specifies the Valuta Days.';
        }
        field(2047; "Statement No."; Text[35])
        {
            Caption = 'Statement No.';
            ToolTip = 'Specifies the Statement No.';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            Caption = 'Record Key 3';
            ToolTip = 'Specifies the Record Key 3.';
        }
        field(3002; "Line Amount Sum"; Text[20])
        {
            Caption = 'Line Amount Sum';
            ToolTip = 'Specifies the Line Amount Sum.';
        }
        field(3003; "Charge Amount Sum"; Text[20])
        {
            Caption = 'Charge Amount Sum';
            ToolTip = 'Specifies the Charge Amount Sum.';
        }
        field(3004; "VAT Base Amount"; Text[20])
        {
            Caption = 'VAT Base Amount';
            ToolTip = 'Specifies the VAT Base Amount.';
        }
        field(3005; "VAT Amount Sum"; Text[20])
        {
            Caption = 'VAT Amount Sum';
            ToolTip = 'Specifies the VAT Amount Sum.';
        }
        field(3006; "Payable Amount"; Text[20])
        {
            Caption = 'Payable Amount';
            ToolTip = 'Specifies the Payable Amount.';
        }
        field(3007; "Discount Base Amount"; Text[20])
        {
            Caption = 'Discount Base Amount';
            ToolTip = 'Specifies the Discount Base Amount.';
        }
        field(3008; "VAT % 1"; Text[7])
        {
            Caption = 'VAT % 1';
            ToolTip = 'Specifies the VAT % 1.';
        }
        field(3009; "Line Amount Sum VAT % 1"; Text[20])
        {
            Caption = 'Line Amount Sum VAT % 1';
            ToolTip = 'Specifies the Line Amount Sum VAT % 1.';
        }
        field(3010; "VAT Amount Sum VAT % 1"; Text[20])
        {
            Caption = 'VAT Amount Sum VAT % 1';
            ToolTip = 'Specifies the VAT Amount Sum VAT % 1.';
        }
        field(3011; "Charge Amount Sum VAT % 1"; Text[20])
        {
            Caption = 'Charge Amount Sum VAT % 1';
            ToolTip = 'Specifies the Charge Amount Sum VAT % 1.';
        }
        field(3012; "VAT % 2"; Text[7])
        {
            Caption = 'VAT % 2';
            ToolTip = 'Specifies the VAT % 2.';
        }
        field(3013; "Line Amount Sum VAT % 2"; Text[20])
        {
            Caption = 'Line Amount Sum VAT % 2';
            ToolTip = 'Specifies the Line Amount Sum VAT % 2.';
        }
        field(3014; "VAT Amount Sum VAT % 2"; Text[20])
        {
            Caption = 'VAT Amount Sum VAT % 2';
            ToolTip = 'Specifies the VAT Amount Sum VAT % 2.';
        }
        field(3015; "Charge Amount Sum VAT % 2"; Text[20])
        {
            Caption = 'Charge Amount Sum VAT % 2';
            ToolTip = 'Specifies the Charge Amount Sum VAT % 2.';
        }
        field(3016; "Electronic Signature"; Text[35])
        {
            Caption = 'Electronic Signature';
            ToolTip = 'Specifies the Electronic Signature.';
        }
        field(3017; "VAT Base Amount VAT % 1"; Text[20])
        {
            Caption = 'VAT Base Amount VAT % 1';
            ToolTip = 'Specifies the VAT Base Amount VAT % 1.';
        }
        field(3018; "VAT Base Amount VAT % 2"; Text[20])
        {
            Caption = 'VAT Base Amount VAT % 2';
            ToolTip = 'Specifies the VAT Base Amount VAT % 2.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
        }
        field(5407701; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(5407702; "EDI Partner Description"; Text[80])
        {

            CalcFormula = lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI Partner Description.';
        }
        field(5407703; "Receiver Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Receiver")));
            Caption = 'Receiver Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "Sender Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Sender")));
            Caption = 'Sender Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407705; "Create Purchase Invoice"; Boolean)
        {
            Caption = 'Create Purchase Invoice';
            ToolTip = 'Specifies if a Purchase Invoice will  be created.';
        }
        field(5407706; "Create Purchase Cr. Memo"; Boolean)
        {
            Caption = 'Create Purchase Cr. Memo';
            ToolTip = 'Specifies if a Purchase Credit Memo will  be created.';
        }
        field(5407707; "Payable Amount (int.)"; Decimal)
        {
            Caption = 'Payable Amount (int.)';
            ToolTip = 'Specifies the Payable Amount (internal).';
        }
        field(5407708; "Referring Document No. (int.)"; Text[35])
        {
            Caption = 'Referring Document No. (int.)';
            ToolTip = 'Specifies the Referring Document No. (internal).';
        }
        field(5407709; "Consignment Invoice (int.)"; Boolean)
        {
            Caption = 'Consignment Invoice (int.)';
            ToolTip = 'Specifies if the invoice is a consignment invoice.';
        }
        field(5407710; "Amount all Doc. (int.)"; Decimal)
        {
            Caption = 'Amount all Doc. (int.)';
            ToolTip = 'Specifies the Amount all Doc. (internal).';
        }
        field(5407711; "Amount Diff. all Doc. (int.)"; Decimal)
        {
            Caption = 'Amount Diff. all Doc. (int.)';
            ToolTip = 'Specifies the Amount Diff. all Doc. (internal).';
        }
        field(5407712; "Amount Diff. % all Doc. (int.)"; Decimal)
        {
            Caption = 'Amount Diff. % all Doc. (int.)';
            MinValue = 0;
            ToolTip = 'Specifies the Amount Diff. % all Doc. (internal).';
        }
        field(5407713; "Consignment Vendor (int.)"; Boolean)
        {
            Caption = 'Consignment Vendor (int.)';
            ToolTip = 'Specifies if the vendor is a consignment vendor (internal).';
        }
        field(5407714; "Buy-From Vendor Name (int.)"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Buy-from Vendor No. (int.)")));
            Caption = 'Buy-From Vendor Name (int.)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Buy-From Vendor Name (internal).';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ININVOICHeaderExtension_LT: Record "BET FN IN INVOIC Header Ext";
        ININVOICLine_LT: Record "BET FN IN INVOIC Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        ININVOICLine_LT.Reset();
        ININVOICLine_LT.SetRange("Document No.", "No.");
        ININVOICLine_LT.DeleteAll(true);

        if ININVOICHeaderExtension_LT.Get("No.") then
            ININVOICHeaderExtension_LT.Delete(true);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."IN INVOIC-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("IN INVOIC-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."IN INVOIC-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."IN INVOIC-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}