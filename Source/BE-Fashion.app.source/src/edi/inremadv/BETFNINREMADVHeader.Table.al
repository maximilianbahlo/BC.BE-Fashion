/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232532 "BET FN IN REMADV Header"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV TSC 04.04.12 neue Felder 2009,2010,3005..3007
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN REMADV Header';
    DrillDownPageId = "BET FN IN REMADV List";
    LookupPageId = "BET FN IN REMADV List";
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
        field(2009; "Payment Advice Date (internal)"; Date)
        {
            Caption = 'Payment Advice Date (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(2010; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            Description = 'BEDAV TSC 04.04.12';
            TableRelation = Currency;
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
        field(3005; "Amount Remitted (internal)"; Decimal)
        {
            Caption = 'Amount Remitted (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(3006; "Total Disc. Amount (internal)"; Decimal)
        {
            Caption = 'Total Discount Amount (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(3007; "Total Com. Amount (internal)"; Decimal)
        {
            Caption = 'Total Commission Amount (internal)';
            Description = 'BEDAV TSC 04.04.12';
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
        INREMADVLine_LT: Record "BET FN IN REMADV Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        INREMADVLine_LT.Reset();
        INREMADVLine_LT.SetRange("Document No.", "No.");
        INREMADVLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."IN REMADV-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("IN REMADV-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."IN REMADV-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."IN REMADV-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}