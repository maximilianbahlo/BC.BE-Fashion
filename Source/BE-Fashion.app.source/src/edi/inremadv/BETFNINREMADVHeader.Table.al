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
    DrillDownPageID = "BET FN IN REMADV List";
    LookupPageID = "BET FN IN REMADV List";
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
        field(2009; "Payment Advice Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Advice Date (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(2010; "Currency Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (internal)';
            Description = 'BEDAV TSC 04.04.12';
            TableRelation = Currency;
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
        field(3005; "Amount Remitted (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Remitted (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(3006; "Total Disc. Amount (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Discount Amount (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(3007; "Total Com. Amount (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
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
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("IN REMADV-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."IN REMADV-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}