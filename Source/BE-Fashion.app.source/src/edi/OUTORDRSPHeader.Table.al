table 5079473 "OUT ORDRSP Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT ORDRSP Header';
    DrillDownPageID = "OUT ORDRSP List";
    LookupPageID = "OUT ORDRSP List";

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
        field(13; "File Name"; Text[250])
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
            TableRelation = "EDI Event Journal"."Event No.";
        }
        field(102; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "EDI Partner";
        }
        field(103; "Export Entry No."; Integer)
        {
            Caption = 'Export Entry No.';
        }
        field(104; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(105; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9";
        }
        field(106; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTERSP';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'ORDRSP';
        }
        field(1003; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
        }
        field(1004; "ID Sender"; Text[35])
        {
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
        key(Key3; "File created")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OUTORDRSPLine_LT: Record "OUT ORDRSP Line";
    begin
        OUTORDRSPLine_LT.Reset();
        OUTORDRSPLine_LT.SetRange("Document No.", "No.");
        OUTORDRSPLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("OUT ORDRSP-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."OUT ORDRSP-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}

