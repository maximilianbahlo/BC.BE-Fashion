/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079454 "BET FN OUT PRICAT Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT PRICAT Header';
    DrillDownPageId = "BET FN OUT PRICAT List";
    LookupPageId = "BET FN OUT PRICAT List";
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
        field(6; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(8; "Source Subtype"; Enum "Sales Document Type")
        {
            Caption = 'Source Subtype';
        }
        field(9; "Export Entry No."; Integer)
        {
            Caption = 'Export Entry No.';
            Description = 'BEDAV BL 14.03.2016';
            TableRelation = "BET FN EDI Export Handler"."Entry No.";
            ToolTip = 'Specifies the Export Entry No.';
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
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTEPRI';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'PRICAT';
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
        key(Key3; "Source Type", "Source No.")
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
        OUTPRICATLine_LT: Record "BET FN OUT PRICAT Line";
    begin
        OUTPRICATLine_LT.Reset();
        OUTPRICATLine_LT.SetRange("Document No.", "No.");
        OUTPRICATLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."OUT PRICAT-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("OUT PRICAT-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."OUT PRICAT-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."OUT PRICAT-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}