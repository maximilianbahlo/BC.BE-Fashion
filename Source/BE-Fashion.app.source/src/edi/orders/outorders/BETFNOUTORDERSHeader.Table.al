/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079458 "BET FN OUT ORDERS Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT ORDERS Header';
    DrillDownPageId = "BET FN OUT ORDERS List";
    LookupPageId = "BET FN OUT ORDERS List";
    DataClassification = CustomerContent;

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
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("Source Type" = const(38)) "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Source No.';
        }
        field(10; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(11; "File created"; Boolean)
        {
            Caption = 'File created';
            ToolTip = 'Specifies the File created.';
        }
        field(12; "File Creation Date"; Date)
        {
            Caption = 'File Creation Date';
            ToolTip = 'Specifies the File Creation Date.';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(14; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(15; "File Creation Time"; Time)
        {
            Caption = 'File Creation Time';
            ToolTip = 'Specifies the File Creation Time.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
            ToolTip = 'Specifies the Event No.';
        }
        field(100; "Source Subtype"; Enum "Purchase Document Type")
        {
            Caption = 'Source Subtype';
        }
        field(101; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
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
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#Infozeile';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            ToolTip = 'Specifies the Message Name.';
        }
        field(1003; "Message Version"; Text[3])
        {
            Caption = 'Message Version';
            ToolTip = 'Specifies the Message Version.';
        }
        field(1004; "Message Release"; Text[3])
        {
            Caption = 'Message Release';
            ToolTip = 'Specifies the Message Release.';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
            ToolTip = 'Specifies the Receiver ID.';
        }
        field(1006; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
            ToolTip = 'Specifies the Sender ID.';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            Description = '#KOPORD';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Order Type Code"; Text[3])
        {
            Caption = 'Order Type Code';
            ToolTip = 'Specifies the Order Type Code.';
        }
        field(2003; "Order No."; Text[35])
        {
            Caption = 'Order No.';
            ToolTip = 'Specifies the Order No.';
        }
        field(2004; "Blanket Order No."; Text[35])
        {
            Caption = 'Blanket Order No.';
            ToolTip = 'Specifies the Blanket Order No.';
        }
        field(2005; "Message Function Code"; Text[2])
        {
            Caption = 'Message Function Code';
            ToolTip = 'Specifies the Message Function Code.';
        }
        field(2006; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(2007; "First Delivery Date"; Text[8])
        {
            Caption = 'First Delivery Date';
            ToolTip = 'Specifies the First Delivery Date.';
        }
        field(2008; "Last Delivery Date"; Text[8])
        {
            Caption = 'Last Delivery Date';
            ToolTip = 'Specifies the Last Delivery Date.';
        }
        field(2009; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
            ToolTip = 'Specifies the GLN of the vendor.';
        }
        field(2010; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'GLN Invoicing Party';
            ToolTip = 'Specifies the GLN of the invoicing party.';
        }
        field(2011; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
            ToolTip = 'Specifies the GLN of the customer.';
        }
        field(2012; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
            ToolTip = 'Specifies the GLN of the invoice recipient.';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            Caption = 'ILN Consignee';
            ToolTip = 'Specifies the GLN of the consignee.';
        }
        field(2014; "Sales Campaign Code"; Text[35])
        {
            Caption = 'Sales Campaign Code';
            ToolTip = 'Specifies the Sales Campaign Code.';
        }
        field(2015; "Price Catalog Code"; Text[35])
        {
            Caption = 'Price Catalog Code';
            ToolTip = 'Specifies the Price Catalog Code.';
        }
        field(2016; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(2017; "GLN Distributive Channel"; Text[13])
        {
            Caption = 'GLN Distributive Channel';
            ToolTip = 'Specifies the GLN Distributive Channel.';
        }
        field(2018; "Purchasing Dept. Code"; Text[35])
        {
            Caption = 'Purchasing Dept. Code';
            ToolTip = 'Specifies the Purchasing Dept. Code.';
        }
        field(2019; "Contact Customer"; Text[35])
        {
            Caption = 'Contact Customer';
            ToolTip = 'Specifies the Contact Customer.';
        }
        field(2020; "Vendor Account No."; Text[35])
        {
            Caption = 'Vendor Account No.';
            ToolTip = 'Specifies the Vendor Account No.';
        }
        field(2021; "Valuta Date"; Text[8])
        {
            Caption = 'Valuta Date';
            ToolTip = 'Specifies the Valuta Date.';
        }
        field(2022; "Type Of Shipping"; Text[35])
        {
            Caption = 'Type Of Shipping';
            ToolTip = 'Specifies the Type Of Shipping.';
        }
        field(2023; "Carrier Name"; Text[35])
        {
            Caption = 'Carrier Name';
            ToolTip = 'Specifies the Carrier Name.';
        }
        field(2024; "Consignee Name"; Text[35])
        {
            Caption = 'Consignee Name';
            ToolTip = 'Specifies the Consignee Name.';
        }
        field(2025; "Consignee Address"; Text[35])
        {
            Caption = 'Consignee Address';
            ToolTip = 'Specifies the Consignee Address.';
        }
        field(2026; "Consignee City"; Text[35])
        {
            Caption = 'Consignee City';
            ToolTip = 'Specifies the Consignee City.';
        }
        field(2027; "Consignee Post Code"; Text[35])
        {
            Caption = 'Consignee Post Code';
            ToolTip = 'Specifies the Consignee Post Code.';
        }
        field(2028; "Remain Correction Indicator"; Text[1])
        {
            Caption = 'Remain Correction Indicator';
            ToolTip = 'Specifies the Remain Correction Indicator.';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            Caption = 'Record Key 3';
            Description = '#ENDORD';
            ToolTip = 'Specifies the Record Key 3.';
        }
        field(3002; "Number of Lines"; Text[6])
        {
            Caption = 'Number of Lines';
            ToolTip = 'Specifies the Number of Lines.';
        }
        field(3003; "Total Order Quantity"; Text[18])
        {
            Caption = 'Total Order Quantity';
            ToolTip = 'Specifies the Total Order Quantity.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."OUT ORDERS-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("OUT ORDERS-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."OUT ORDERS-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."OUT ORDERS-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}