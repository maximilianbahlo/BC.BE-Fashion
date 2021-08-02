#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079477 "BET FN IN INVOIC Header Arch"
{
    // BEDAV FL 09.02.17 - Delete Trigger
    // beterna BL 16.03.2017 - Delete Trigger (#891)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN INVOIC Header Archive';
    DrillDownPageID = "BET FN IN INVOIC Archive List";
    LookupPageID = "BET FN IN INVOIC Archive List";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(5; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(7; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(9; "Document Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Date';
        }
        field(10; "Import Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Date';
        }
        field(13; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(14; "Document Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Time';
        }
        field(15; "Import Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Time';
        }
        field(16; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(17; "Sum Quantity Difference"; Decimal)
        {

            CalcFormula = Sum("BET FN IN INVOIC Line"."Quantity Difference" WHERE("Document No." = FIELD("No."),
                                                                            "Has Quantity Difference" = CONST(true)));
            Caption = 'Sum Quantity Difference';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Sum Amount Difference"; Decimal)
        {

            CalcFormula = Sum("BET FN IN INVOIC Line"."Amount Difference" WHERE("Document No." = FIELD("No."),
                                                                          "Has Amount Difference" = CONST(true)));
            Caption = 'Sum Amount Difference';
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; "Posted Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document No.';
            TableRelation = if ("Document Type" = CONST(Invoice)) "Purch. Inv. Header"."No."
            else
            if ("Document Type" = CONST("Credit Memo")) "Purch. Cr. Memo Hdr."."No.";
        }
        field(101; "Invoice Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Date (internal)';
        }
        field(102; "Valuta Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date (internal)';
        }
        field(103; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(104; "Pay-to Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pay-to Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(105; "Currency Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
        }
        field(106; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(107; "Charge % 1 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 1 (internal)';
        }
        field(108; "Charge Amount 1 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 1 (internal)';
        }
        field(109; "Charge % 2 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 2 (internal)';
        }
        field(110; "Charge Amount 2 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 2 (internal)';
        }
        field(111; "Charge % 3 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 3 (internal)';
        }
        field(112; "Charge Amount 3 (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 3 (internal)';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#BTEINV';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
            Description = 'INVOIC';
        }
        field(1003; "ID Receiver"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Receiver';
        }
        field(1004; "ID Sender"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 2';
            Description = '#INVKOP';
        }
        field(2002; "INVOIC Document Type"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'INVOIC Document Type';
        }
        field(2003; "Invoice No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice No.';
        }
        field(2004; "Invoice Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Date';
        }
        field(2005; "Valuta Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
        }
        field(2006; "Delivery Receipt No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No.';
        }
        field(2007; "Customer Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No.';
        }
        field(2008; "Invoice No. Ref. Credit Memo"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice No. Ref. Credit Memo';
        }
        field(2009; "GLN Customer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Customer';
        }
        field(2010; "VAT ID Customer"; Text[14])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT ID Customer';
        }
        field(2011; "GLN Vendor"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor';
        }
        field(2012; "VAT ID Vendor"; Text[14])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT ID Vendor';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Consignee';
        }
        field(2014; "GLN Invoice Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Invoice Recipient';
        }
        field(2015; "VAT ID Invoice Recipient"; Text[14])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT ID Invoice Recipient';
        }
        field(2016; "GLN Invoicing Party"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Invoicing Party';
        }
        field(2017; "VAT ID Invoicing Party"; Text[14])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT ID Invoicing Party';
        }
        field(2018; "VAT %"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT %';
        }
        field(2019; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(2020; "No. of Days for Discount 1"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Days for Discount 1';
        }
        field(2021; "Discount % 1"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount % 1';
        }
        field(2022; "Transport Type Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Type Code';
        }
        field(2023; "Means of Transport Type Code"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Means of Transport Type Code';
        }
        field(2024; "Carrier Name"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Carrier Name';
        }
        field(2025; "Shipment Methods INCOTERMS"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Methods INCOTERMS';
        }
        field(2026; "Charge Sign 1"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign 1';
        }
        field(2027; "Calculation Sequence Index 1"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Sequence Index 1';
        }
        field(2028; "Charge % 1"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 1';
        }
        field(2029; "Charge Amount 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 1';
        }
        field(2030; "Charge Sign 2"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign 2';
        }
        field(2031; "Calculation Sequence Index 2"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Sequence Index 2';
        }
        field(2032; "Charge % 2"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 2';
        }
        field(2033; "Charge Amount 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 2';
        }
        field(2034; "Charge Sign 3"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Sign 3';
        }
        field(2035; "Calculation Sequence Index 3"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Sequence Index 3';
        }
        field(2036; "Charge % 3"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge % 3';
        }
        field(2037; "Charge Amount 3"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount 3';
        }
        field(2038; "Discount Date 1"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Date 1';
        }
        field(2039; "Discount Amount 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount 1';
        }
        field(2040; "No. of Days for Discount 2"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Days for Discount 2';
        }
        field(2041; "Discount % 2"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount % 2';
        }
        field(2042; "Discount Date 2"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Date 2';
        }
        field(2043; "Discount Amount 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount 2';
        }
        field(2044; "Payment Target Days"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Target Days';
        }
        field(2045; "Payment Target Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Target Date';
        }
        field(2046; "Valuta Days"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
        }
        field(2047; "Statement No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Statement No.';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 3';
            Description = '#INVSUM';
        }
        field(3002; "Line Amount Sum"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount Sum';
        }
        field(3003; "Charge Amount Sum"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount Sum';
        }
        field(3004; "VAT Base Amount"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Base Amount';
        }
        field(3005; "VAT Amount Sum"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Amount Sum';
        }
        field(3006; "Payable Amount"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Payable Amount';
        }
        field(3007; "Discount Base Amount"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Base Amount';
        }
        field(3008; "VAT % 1"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT % 1';
        }
        field(3009; "Line Amount Sum VAT % 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount Sum VAT % 1';
        }
        field(3010; "VAT Amount Sum VAT % 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Amount Sum VAT % 1';
        }
        field(3011; "Charge Amount Sum VAT % 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount Sum VAT % 1';
        }
        field(3012; "VAT % 2"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT % 2';
        }
        field(3013; "Line Amount Sum VAT % 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount Sum VAT % 2';
        }
        field(3014; "VAT Amount Sum VAT % 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Amount Sum VAT % 2';
        }
        field(3015; "Charge Amount Sum VAT % 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Amount Sum VAT % 2';
        }
        field(3016; "Electronic Signature"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Electronic Signature';
        }
        field(3017; "VAT Base Amount VAT % 1"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Base Amount VAT % 1';
        }
        field(3018; "VAT Base Amount VAT % 2"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Base Amount VAT % 2';
        }
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
        }
        field(5407701; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407702; "EDI Partner Description"; Text[80])
        {

            CalcFormula = Lookup("BET FN EDI Partner".Description WHERE(Code = FIELD("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407703; "Receiver Name"; Text[100])
        {

            CalcFormula = Lookup("BET FN GLN Participants"."Source Name" WHERE(GLN = FIELD("ID Receiver")));
            Caption = 'Receiver Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "Sender Name"; Text[100])
        {

            CalcFormula = Lookup("BET FN GLN Participants"."Source Name" WHERE(GLN = FIELD("ID Sender")));
            Caption = 'Sender Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407705; "Create Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Purchase Invoice';
        }
        field(5407706; "Create Purchase Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Purchase Cr. Memo';
        }
        field(5407707; "Payable Amount (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Payable Amount (int.)';
        }
        field(5407708; "Referring Document No. (int.)"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Referring Document No. (int.)';
        }
        field(5407709; "Consignment Invoice (int.)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Consignment Invoice (int.)';
        }
        field(5407710; "Amount all Doc. (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount all Doc. (int.)';
        }
        field(5407711; "Amount Diff. all Doc. (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Diff. all Doc. (int.)';
        }
        field(5407712; "Amount Diff. % all Doc. (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Diff. % all Doc. (int.)';
            MinValue = 0;
        }
        field(5407713; "Consignment Vendor (int.)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Konsignationswarelieferant';
        }
        field(5407714; "Buy-From Vendor Name (int.)"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Buy-from Vendor No.")));
            Caption = 'Buy-From Vendor Name (int.)';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ININVOICLineArchive_LT: Record "BET FN IN INVOIC Line Archive";
        ININVOICHeaderExtArchive_LT: Record "BET FN IN INVOIC Hdr Ext Arch";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV FL 09.02.17...
        ININVOICLineArchive_LT.Reset();
        ININVOICLineArchive_LT.SetRange("Document No.", "No.");
        ININVOICLineArchive_LT.SetRange("Version No.", "Version No.");
        if not ININVOICLineArchive_LT.IsEmpty() then
            ININVOICLineArchive_LT.DeleteAll(true);
        // ...BEDAV OL FL 09.02.17

        if ININVOICHeaderExtArchive_LT.Get("No.") then
            ININVOICHeaderExtArchive_LT.Delete(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVOIC Header", "No.", 0); //beterna BL 16.03.2017
    end;
}
#endif