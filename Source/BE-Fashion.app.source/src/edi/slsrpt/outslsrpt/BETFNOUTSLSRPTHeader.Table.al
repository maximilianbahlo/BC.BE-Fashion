/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079462 "BET FN OUT SLSRPT Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT SLSRPT Header';
    DrillDownPageID = "BET FN OUT SLSRPT List";
    LookupPageID = "BET FN OUT SLSRPT List";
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
        field(100; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(101; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type OL';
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
        field(104; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(105; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Kreditorennr.';
            TableRelation = Vendor;
        }
        field(106; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Marke';
            TableRelation = "BET FN Brand";
        }
        field(107; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lagerort Code';
            TableRelation = Location;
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
            Description = '#KOPSLS';
        }
        field(2002; "Salesreport No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesreport No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(2004; "Sales Period Beginning"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning';
        }
        field(2005; "Sales Period End"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End';
        }
        field(2006; "GLN Sender/Seller"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Sender/Seller';
        }
        field(2007; "GLN Receiver/Supplier"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Receiver/Supplier';
        }
        field(2008; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(2009; "Purchasing Department"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Department';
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
        key(Key3; "File created")
        {
        }
        key(Key4; "Source No.", "Source Type")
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
        OUTSLSRPTLine_LT: Record "BET FN OUT SLSRPT Line";
    begin
        OUTSLSRPTLine_LT.Reset();
        OUTSLSRPTLine_LT.SetRange("Document No.", "No.");
        OUTSLSRPTLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("OUT SLSRPT-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."OUT SLSRPT-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}