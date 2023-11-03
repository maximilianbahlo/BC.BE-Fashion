/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079458 "BET FN OUT ORDERS Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT ORDERS Header';
    DrillDownPageID = "BET FN OUT ORDERS List";
    LookupPageID = "BET FN OUT ORDERS List";
    DataClassification = CustomerContent;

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
        field(7; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("Source Type" = const(38)) "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(10; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(11; "File created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'File created';
        }
        field(12; "File Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'File Creation Date';
        }
        field(13; "File Name"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(14; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
        }
        field(15; "File Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'File Creation Time';
        }
        field(16; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(100; "Source Subtype"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(101; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(102; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(103; "Export Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Export Entry No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#Infozeile';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
        }
        field(1003; "Message Version"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Version';
        }
        field(1004; "Message Release"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Release';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Receiver';
        }
        field(1006; "ID Sender"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 2';
            Description = '#KOPORD';
        }
        field(2002; "Order Type Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Code';
        }
        field(2003; "Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
        }
        field(2004; "Blanket Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Blanket Order No.';
        }
        field(2005; "Message Function Code"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Function Code';
        }
        field(2006; "Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(2007; "First Delivery Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'First Delivery Date';
        }
        field(2008; "Last Delivery Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Delivery Date';
        }
        field(2009; "GLN Vendor"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor';
        }
        field(2010; "GLN Invoicing Party"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Invoicing Party';
        }
        field(2011; "GLN Customer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Customer';
        }
        field(2012; "GLN Invoice Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Invoice Recipient';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Consignee';
        }
        field(2014; "Sales Campaign Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Campaign Code';
        }
        field(2015; "Price Catalog Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Catalog Code';
        }
        field(2016; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(2017; "GLN Distributive Channel"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Distributive Channel';
        }
        field(2018; "Purchasing Dept. Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Dept. Code';
        }
        field(2019; "Contact Customer"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact Customer';
        }
        field(2020; "Vendor Account No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Account No.';
        }
        field(2021; "Valuta Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
        }
        field(2022; "Type Of Shipping"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Type Of Shipping';
        }
        field(2023; "Carrier Name"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Carrier Name';
        }
        field(2024; "Consignee Name"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Name';
        }
        field(2025; "Consignee Address"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Address';
        }
        field(2026; "Consignee City"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee City';
        }
        field(2027; "Consignee Post Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Post Code';
        }
        field(2028; "Remain Correction Indicator"; Text[1])
        {
            DataClassification = CustomerContent;
            Caption = 'Remain Correction Indicator';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 3';
            Description = '#ENDORD';
        }
        field(3002; "Number of Lines"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Number of Lines';
        }
        field(3003; "Total Order Quantity"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Total Order Quantity';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "ID Receiver")
        {
        }
        key(Key3; "Source No.", "Source Type")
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
        OUTORDERSLine_LT: Record "BET FN OUT ORDERS Line";
    begin
        OUTORDERSLine_LT.Reset();
        OUTORDERSLine_LT.SetRange("Document No.", "No.");
        OUTORDERSLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("OUT ORDERS-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."OUT ORDERS-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}