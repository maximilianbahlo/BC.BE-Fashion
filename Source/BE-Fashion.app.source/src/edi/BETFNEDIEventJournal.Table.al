/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079487 "BET FN EDI Event Journal"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series

    Caption = 'EDI Event Journal';
    DrillDownPageID = "BET FN EDI Event Journal";
    LookupPageID = "BET FN EDI Event Journal";

    fields
    {
        field(1; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Event Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Date';
        }
        field(5; "Event Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Time';
        }
        field(6; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(10; "Event Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Type';
            OptionCaption = 'Import,Export';
            OptionMembers = Import,Export;
        }
        field(11; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
        }
        field(12; "File Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'File Date';
        }
        field(13; "File Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'File Time';
        }
        field(16; "Start Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Time';
        }
        field(17; "End Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'End Time';
        }
        field(18; "Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
            Description = '50 --> 250 BEDAV CZ 11.03.16';
        }
        field(5407700; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            Description = 'BEDAV CZ 10.02.16';
            OptionCaption = ' ,IN PRICAT,IN ORDERS,IN ORDRSP,IN DESADV,IN SLSRPT,IN INVRPT,OUT PRICAT,OUT ORDERS,OUT ORDRSP,OUT DESADV,OUT SLSRPT,OUT INVRPT,IN INVOIC,OUT INVOIC,IN REM ADV,OUT REC ADV';
            OptionMembers = " ","IN PRICAT","IN ORDERS","IN ORDRSP","IN DESADV","IN SLSRPT","IN INVRPT","OUT PRICAT","OUT ORDERS","OUT ORDRSP","OUT DESADV","OUT SLSRPT","OUT INVRPT","IN INVOIC","OUT INVOIC","IN REM ADV","OUT REC ADV";
        }
        field(5407701; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(5407702; "Finished By"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Finished By';
            Description = 'BEDAV CZ 10.02.16';
        }
    }

    keys
    {
        key(Key1; "Event No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "Event No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("Event Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."Event Nos.", xRec."No. Series", WorkDate(), "Event No.", "No. Series");
        end;
    end;
}

