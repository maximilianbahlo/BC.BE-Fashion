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
    DrillDownPageId = "BET FN IN REMADV Archive List";
    LookupPageId = "BET FN IN REMADV Archive List";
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
            ToolTip = 'Specifies if the document has an error.';
        }
        field(5; "Error Text"; Text[80])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
            ToolTip = 'Specifies if the Document has been created.';
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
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
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTEREM';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'REMADV';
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
            Description = '#REMKOP';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Payment Advice No."; Text[35])
        {
            Caption = 'Payment Advice No.';
            ToolTip = 'Specifies the Payment Advice Number.';
        }
        field(2003; "Payment Advice Date"; Text[8])
        {
            Caption = 'Payment Advice Date';
            ToolTip = 'Specifies the Payment Advice Date.';
        }
        field(2004; "Payment Period"; Text[17])
        {
            Caption = 'Payment Period';
            ToolTip = 'Specifies the Payment Period.';
        }
        field(2005; "ILN Payee"; Text[13])
        {
            Caption = 'ILN Payee';
            ToolTip = 'Specifies the ILN Payee.';
        }
        field(2006; "ILN Payer"; Text[13])
        {
            Caption = 'ILN Payer';
            ToolTip = 'Specifies the ILN Payer.';
        }
        field(2007; "Vendor No. Association"; Text[35])
        {
            Caption = 'Vendor No. Association';
            ToolTip = 'Specifies the Vendor No. Association.';
        }
        field(2008; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            Caption = 'Record Key 3';
            Description = '#REMSUM';
            ToolTip = 'Specifies the Record Key 3.';
        }
        field(3002; "Amount Remitted"; Text[18])
        {
            Caption = 'Amount Remitted';
            ToolTip = 'Specifies the Amount Remitted.';
        }
        field(3003; "Total Discount Amount"; Text[18])
        {
            Caption = 'Total Discount Amount';
            ToolTip = 'Specifies the Total Discount Amount.';
        }
        field(3004; "Total Commission Amount"; Text[18])
        {
            Caption = 'Total Commission Amount';
            ToolTip = 'Specifies the Total Commission Amount.';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
            ToolTip = 'Specifies the Archive Time.';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
            ToolTip = 'Specifies the Archive Date.';
        }
        field(10003; "Archived By"; Code[20])
        {
            Caption = 'Archived By';
            ToolTip = 'Specifies the user that has archived the document.';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
            ToolTip = 'Specifies the Version No.';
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