/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079479 "BET FN OUT INVOIC Header"
{
    // BEDAV BL 25.04.2016 : Source Subtype eingefügt
    // BEDAV BL 04.05.2016 : Div. Felder bearbeitet
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT INVOIC Header';
    DrillDownPageId = "BET FN OUT INVOIC List";
    LookupPageId = "BET FN OUT INVOIC List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(5; "Error Text"; Text[80])
        {
            Caption = 'Error Text';
        }
        field(6; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("Source Type" = const(112)) "Sales Invoice Header"."No."
            else
            if ("Source Type" = const(114)) "Sales Cr.Memo Header"."No.";
        }
        field(8; "Source Subtype"; Integer)
        {
            BlankZero = true;
            Caption = 'Source Subtype';
        }
        field(10; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(11; "File created"; Boolean)
        {
            Caption = 'File created';
        }
        field(12; "File Creation Date"; Date)
        {
            Caption = 'File Creation Date';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
        }
        field(14; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
        }
        field(15; "File Creation Time"; Time)
        {
            Caption = 'File Creation Time';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(102; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(103; "Export Entry No."; Integer)
        {
            Caption = 'Export Entry No.';
        }
        field(108; "Charge Amount 1 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 1 (internal)';
            Description = 'RO FLB 150806';
        }
        field(109; "Charge Amount 2 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 2 (internal)';
            Description = 'BEDAV BL 04.05.2016';
        }
        field(110; "Charge Amount 3 (internal)"; Decimal)
        {
            Caption = 'Charge Amount 3 (internal)';
            Description = 'BEDAV BL 04.05.2016';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTEINV';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'INVOIC';
        }
        field(1003; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
        }
        field(1004; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            Description = '#INVKOP';
        }
        field(2002; "INVOIC Document Type"; Text[3])
        {
            Caption = 'INVOIC Document Type';
        }
        field(2003; "Invoice No."; Text[35])
        {
            Caption = 'Invoice No.';
        }
        field(2004; "Invoice Date"; Text[8])
        {
            Caption = 'Invoice Date';
        }
        field(2005; "Valuta Date"; Text[8])
        {
            Caption = 'Valuta Date';
        }
        field(2006; "Delivery Receipt No."; Text[35])
        {
            Caption = 'Delivery Receipt No.';
        }
        field(2007; "Customer Order No."; Text[35])
        {
            Caption = 'Customer Order No.';
        }
        field(2008; "Invoice No. Ref. Credit Memo"; Text[35])
        {
            Caption = 'Invoice No. Ref. Credit Memo';
        }
        field(2009; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
        }
        field(2010; "VAT ID Customer"; Text[20])
        {
            Caption = 'VAT ID Customer';
            Description = 'BEDAV BL Text14 -> Text20';
        }
        field(2011; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
        }
        field(2012; "VAT ID Vendor"; Text[20])
        {
            Caption = 'VAT ID Vendor';
            Description = 'BEDAV BL Text14 -> Text20';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            Caption = 'GLN Consignee';
        }
        field(2014; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
        }
        field(2015; "VAT ID Invoice Recipient"; Text[20])
        {
            Caption = 'VAT ID Invoice Recipient';
            Description = 'BEDAV BL Text14 -> Text20';
        }
        field(2016; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'GLN Invoicing Party';
        }
        field(2017; "VAT ID Invoicing Party"; Text[20])
        {
            Caption = 'VAT ID Invoicing Party';
            Description = 'BEDAV BL Text14 -> Text20';
        }
        field(2018; "VAT %"; Text[7])
        {
            Caption = 'VAT %';
        }
        field(2019; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
        }
        field(2020; "No. of Days for Discount 1"; Text[3])
        {
            Caption = 'No. of Days for Discount 1';
        }
        field(2021; "Discount % 1"; Text[9])
        {
            Caption = 'Discount % 1';
        }
        field(2022; "Transport Type Code"; Text[3])
        {
            Caption = 'Transport Type Code';
        }
        field(2023; "Means of Transport Type Code"; Text[8])
        {
            Caption = 'Means of Transport Type Code';
        }
        field(2024; "Carrier Name"; Text[35])
        {
            Caption = 'Carrier Name';
        }
        field(2025; "Shipment Methods INCOTERMS"; Text[3])
        {
            Caption = 'Shipment Methods INCOTERMS';
        }
        field(2026; "Charge Sign 1"; Text[3])
        {
            Caption = 'Charge Sign 1';
        }
        field(2027; "Calculation Sequence Index 1"; Text[3])
        {
            Caption = 'Calculation Sequence Index 1';
        }
        field(2028; "Charge % 1"; Text[9])
        {
            Caption = 'Charge % 1';
        }
        field(2029; "Charge Amount 1"; Text[20])
        {
            Caption = 'Charge Amount 1';
        }
        field(2030; "Charge Sign 2"; Text[3])
        {
            Caption = 'Charge Sign 2';
        }
        field(2031; "Calculation Sequence Index 2"; Text[3])
        {
            Caption = 'Calculation Sequence Index 2';
        }
        field(2032; "Charge % 2"; Text[9])
        {
            Caption = 'Charge % 2';
        }
        field(2033; "Charge Amount 2"; Text[20])
        {
            Caption = 'Charge Amount 2';
        }
        field(2034; "Charge Sign 3"; Text[3])
        {
            Caption = 'Charge Sign 3';
        }
        field(2035; "Calculation Sequence Index 3"; Text[3])
        {
            Caption = 'Calculation Sequence Index 3';
        }
        field(2036; "Charge % 3"; Text[9])
        {
            Caption = 'Charge % 3';
        }
        field(2037; "Charge Amount 3"; Text[20])
        {
            Caption = 'Charge Amount 3';
        }
        field(2038; "Discount Date 1"; Text[8])
        {
            Caption = 'Discount Date 1';
        }
        field(2039; "Discount Amount 1"; Text[20])
        {
            Caption = 'Discount Amount 1';
        }
        field(2040; "No. of Days for Discount 2"; Text[3])
        {
            Caption = 'No. of Days for Discount 2';
        }
        field(2041; "Discount % 2"; Text[9])
        {
            Caption = 'Discount % 2';
        }
        field(2042; "Discount Date 2"; Text[8])
        {
            Caption = 'Discount Date 2';
        }
        field(2043; "Discount Amount 2"; Text[20])
        {
            Caption = 'Discount Amount 2';
        }
        field(2044; "Payment Target Days"; Text[3])
        {
            Caption = 'Payment Target Days';
        }
        field(2045; "Payment Target Date"; Text[8])
        {
            Caption = 'Payment Target Date';
        }
        field(2046; "Valuta Days"; Text[3])
        {
            Caption = 'Valuta Days';
        }
        field(2047; "Bank Statement Number"; Text[35])
        {
            Caption = 'Bank Statement Number';
            Description = 'BEDAV BL 06.03.2016';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            Caption = 'Record Key 3';
            Description = '#INVSUM';
        }
        field(3002; "Line Amount Sum"; Text[20])
        {
            Caption = 'Line Amount Sum';
        }
        field(3003; "Charge Amount Sum"; Text[20])
        {
            Caption = 'Charge Amount Sum';
        }
        field(3004; "VAT Base Amount"; Text[20])
        {
            Caption = 'VAT Base Amount';
        }
        field(3005; "VAT Amount Sum"; Text[20])
        {
            Caption = 'VAT Amount Sum';
        }
        field(3006; "Payable Amount"; Text[20])
        {
            Caption = 'Payable Amount';
        }
        field(3007; "Discount Base Amount"; Text[20])
        {
            Caption = 'Discount Base Amount';
        }
        field(3008; "VAT % 1"; Text[7])
        {
            Caption = 'VAT % 1';
        }
        field(3009; "Line Amount Sum VAT % 1"; Text[20])
        {
            Caption = 'Line Amount Sum VAT % 1';
        }
        field(3010; "VAT Amount Sum VAT % 1"; Text[20])
        {
            Caption = 'VAT Amount Sum VAT % 1';
        }
        field(3011; "Charge Amount Sum VAT % 1"; Text[20])
        {
            Caption = 'Charge Amount Sum VAT % 1';
        }
        field(3012; "VAT % 2"; Text[7])
        {
            Caption = 'VAT % 2';
        }
        field(3013; "Line Amount Sum VAT % 2"; Text[20])
        {
            Caption = 'Line Amount Sum VAT % 2';
        }
        field(3014; "VAT Amount Sum VAT % 2"; Text[20])
        {
            Caption = 'VAT Amount Sum VAT % 2';
        }
        field(3015; "Charge Amount Sum VAT % 2"; Text[20])
        {
            Caption = 'Charge Amount Sum VAT % 2';
        }
        field(3016; "Electronic Signature"; Text[35])
        {
            Caption = 'Electronic Signature';
        }
        field(3017; "Taxable Amount VAT % 1"; Text[20])
        {
            Caption = 'Taxable Amount, VAT % 1';
            Description = 'BEDAV BL 06.03.2016';
        }
        field(3018; "Taxable Amount VAT % 2"; Text[20])
        {
            Caption = 'Taxable Amount, VAT % 2';
            Description = 'BEDAV BL 06.03.2016';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "ID Receiver")
        {
        }
        key(Key3; "Source Type", "Source No.")
        {
        }
        key(Key4; "File created")
        {
        }
        key(Key5; "Export Entry No.", "File created")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OUTINVOICHeaderExtension_LT: Record "BET FN OUT INVOIC Hdr Ext";
        OUTINVOICLine_LT: Record "BET FN OUT INVOIC Line";
    begin
        OUTINVOICLine_LT.Reset();
        OUTINVOICLine_LT.SetRange("Document No.", "No.");
        OUTINVOICLine_LT.DeleteAll();

        if OUTINVOICHeaderExtension_LT.Get("No.") then
            OUTINVOICHeaderExtension_LT.Delete(true);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."OUT INVOIC-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("OUT INVOIC-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."OUT INVOIC-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."OUT INVOIC-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}