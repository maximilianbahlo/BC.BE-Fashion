/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079485 "BET FN OUT DESADV Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT DESADV Header';
    DrillDownPageID = "BET FN OUT DESADV List";
    LookupPageID = "BET FN OUT DESADV List";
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
        field(101; "Send Package Data"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Send Package Data';
            OptionCaption = ' ,No Package,Basic,Detail';
            OptionMembers = "No Package",Basic,Detail;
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
        field(104; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Type';
        }
        field(105; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subtype';
        }
        field(106; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#BTEDES';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
            Description = 'DESADV';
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
        key(Key3; "Source No.", "Source Type", "Source Subtype")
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
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
    begin
        OUTDESADVLine_LT.Reset();
        OUTDESADVLine_LT.SetRange("Document No.", "No.");
        OUTDESADVLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("OUT DESADV-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."OUT DESADV-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}