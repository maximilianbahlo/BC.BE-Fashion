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
        field(6; "Source Type"; Option)
        {
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Purchase Receipt,Posted Warehouse Receipt';
            OptionMembers = "Purchase Receipt","Posted Warehouse Receipt";
        }
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("Source Type" = const("Purchase Receipt")) "Purch. Rcpt. Header"."No."
            else
            if ("Source Type" = const("Posted Warehouse Receipt")) "Posted Whse. Receipt Header"."No.";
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
        field(20; "Difference in Quantity"; Boolean)
        {
            Caption = 'Difference in Quantity';
            Editable = false;
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTEDES';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'RECADV';
        }
        field(1003; "Message Version"; Text[3])
        {
            Caption = 'Message Version';
        }
        field(1004; "Message Release"; Text[3])
        {
            Caption = 'Message Release';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
        }
        field(1006; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            Description = 'KOPREC';
        }
        field(2002; "Receipt Advice No."; Text[35])
        {
            Caption = 'Receipt Advice No.';
        }
        field(2003; "Receipt Advice Date"; Text[8])
        {
            Caption = 'Receipt Advice Date';
        }
        field(2004; "Receipt Date"; Text[8])
        {
            Caption = 'Receipt Date';
        }
        field(2005; "Shipment No."; Text[35])
        {
            Caption = 'Shipment No.';
        }
        field(2006; "Despatch Advice Date"; Text[8])
        {
            Caption = 'Despatch Advice Date';
        }
        field(2007; "Order No."; Text[35])
        {
            Caption = 'Order No.';
        }
        field(2008; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
        }
        field(2009; "ILN Vendor"; Text[13])
        {
            Caption = 'ILN Vendor';
        }
        field(2010; "ILN Customer"; Text[13])
        {
            Caption = 'ILN Customer';
        }
        field(2011; "ILN Invoice Recipient"; Text[13])
        {
            Caption = 'ILN Invoice Recipient';
        }
        field(2012; "ILN Consignee"; Text[13])
        {
            Caption = 'ILN Consignee';
        }
        field(2013; "Purchasing Dept. Code"; Text[35])
        {
            Caption = 'Purchasing Dept. Code';
        }
        field(2014; "Contact Customer"; Text[35])
        {
            Caption = 'Contact Customer';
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