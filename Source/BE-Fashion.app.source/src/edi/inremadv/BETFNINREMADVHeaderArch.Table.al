/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232534 "BET FN IN REMADV Header Arch"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut
    // BEDAV FL 09.02.17 - Delete Trigger
    // beterna BL 16.03.2017 : OnDelete (#891)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN REMADV Header Archive';
    DrillDownPageID = "BET FN IN REMADV Archive List";
    LookupPageID = "BET FN IN REMADV Archive List";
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
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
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
        field(13; "File Name"; Text[2048])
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
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#BTEREM';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
            Description = 'REMADV';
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
            Description = '#REMKOP';
        }
        field(2002; "Payment Advice No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Advice No.';
        }
        field(2003; "Payment Advice Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Advice Date';
        }
        field(2004; "Payment Period"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Period';
        }
        field(2005; "ILN Payee"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Payee';
        }
        field(2006; "ILN Payer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Payer';
        }
        field(2007; "Vendor No. Association"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No. Association';
        }
        field(2008; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 3';
            Description = '#REMSUM';
        }
        field(3002; "Amount Remitted"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Remitted';
        }
        field(3003; "Total Discount Amount"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Total Discount Amount';
        }
        field(3004; "Total Commission Amount"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Total Commission Amount';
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
        field(10003; "Archived By"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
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
        INREMADVLineArchive_LT: Record "BET FN IN REMADV Line Archive";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV FL 09.02.17...
        INREMADVLineArchive_LT.Reset();
        INREMADVLineArchive_LT.SetRange("Document No.", "No.");
        INREMADVLineArchive_LT.SetRange("Version No.", "Version No.");
        if not INREMADVLineArchive_LT.IsEmpty() then
            INREMADVLineArchive_LT.DeleteAll(true);
        // ...BEDAV OL FL 09.02.17

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN REMADV Header", "No.", 0); //beterna BL 16.03.2017
    end;
}