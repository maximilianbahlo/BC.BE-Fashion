/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232662 "BET FN OUT RECADV Header"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT RECADV Header';
    DrillDownPageId = "BET FN OUT RECADV List";
    LookupPageId = "BET FN OUT RECADV List";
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
            ToolTip = 'Specifies the No. Series.';
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(5; "Error Text"; Text[80])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Source Type"; Option)
        {
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Purchase Receipt,Posted Warehouse Receipt';
            OptionMembers = "Purchase Receipt","Posted Warehouse Receipt";
            ToolTip = 'Specifies the Source Type.';
        }
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("Source Type" = const("Purchase Receipt")) "Purch. Rcpt. Header"."No."
            else
            if ("Source Type" = const("Posted Warehouse Receipt")) "Posted Whse. Receipt Header"."No.";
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
        field(20; "Difference in Quantity"; Boolean)
        {
            Caption = 'Difference in Quantity';
            Editable = false;
            ToolTip = 'Specifies the Difference in Quantity.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTEDES';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'RECADV';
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
            Description = 'KOPREC';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Receipt Advice No."; Text[35])
        {
            Caption = 'Receipt Advice No.';
            ToolTip = 'Specifies the Receipt Advice No.';
        }
        field(2003; "Receipt Advice Date"; Text[8])
        {
            Caption = 'Receipt Advice Date';
            ToolTip = 'Specifies the Receipt Advice Date.';
        }
        field(2004; "Receipt Date"; Text[8])
        {
            Caption = 'Receipt Date';
            ToolTip = 'Specifies the Receipt Date.';
        }
        field(2005; "Shipment No."; Text[35])
        {
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the Shipment No.';
        }
        field(2006; "Despatch Advice Date"; Text[8])
        {
            Caption = 'Despatch Advice Date';
            ToolTip = 'Specifies the Despatch Advice Date.';
        }
        field(2007; "Order No."; Text[35])
        {
            Caption = 'Order No.';
            ToolTip = 'Specifies the Order No.';
        }
        field(2008; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(2009; "ILN Vendor"; Text[13])
        {
            Caption = 'ILN Vendor';
            ToolTip = 'Specifies the ILN Vendor.';
        }
        field(2010; "ILN Customer"; Text[13])
        {
            Caption = 'ILN Customer';
            ToolTip = 'Specifies the ILN Customer.';
        }
        field(2011; "ILN Invoice Recipient"; Text[13])
        {
            Caption = 'ILN Invoice Recipient';
            ToolTip = 'Specifies the ILN Invoice Recipient.';
        }
        field(2012; "ILN Consignee"; Text[13])
        {
            Caption = 'ILN Consignee';
            ToolTip = 'Specifies the ILN Consignee.';
        }
        field(2013; "Purchasing Dept. Code"; Text[35])
        {
            Caption = 'Purchasing Dept. Code';
            ToolTip = 'Specifies the Purchasing Dept. Code.';
        }
        field(2014; "Contact Customer"; Text[35])
        {
            Caption = 'Contact Customer';
            ToolTip = 'Specifies the Contact Customer.';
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
        key(Key3; "Source Type", "Source No.")
        {
        }
        key(Key4; "File created")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OUTRECADVLine_LT: Record "BET FN OUT RECADV Line";
    begin
        OUTRECADVLine_LT.Reset();
        OUTRECADVLine_LT.SetRange("Document No.", "No.");
        OUTRECADVLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."OUT RECADV-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("OUT RECADV-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."OUT RECADV-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."OUT RECADV-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}