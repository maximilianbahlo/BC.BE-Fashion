/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079487 "BET FN EDI Event Journal"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series

    Caption = 'EDI Event Journal';
    DrillDownPageId = "BET FN EDI Event Journal";
    LookupPageId = "BET FN EDI Event Journal";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Event Date"; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the Event Date.';
        }
        field(5; "Event Time"; Time)
        {
            Caption = 'Event Time';
            ToolTip = 'Specifies the Event Time.';
        }
        field(6; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(10; "Event Type"; Option)
        {
            Caption = 'Event Type';
            OptionCaption = 'Import,Export';
            OptionMembers = Import,Export;
            ToolTip = 'Specifies the Event Type.';
        }
        field(11; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the Event No.';
        }
        field(16; "Start Time"; Time)
        {
            Caption = 'Start Time';
            ToolTip = 'Specifies the Start Time.';
        }
        field(17; "End Time"; Time)
        {
            Caption = 'End Time';
            ToolTip = 'Specifies the End Time.';
        }
        field(18; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
            Description = '50 --> 250 BEDAV CZ 11.03.16';
            ToolTip = 'Specifies the Error Text.';
        }
        field(5407700; "Document Type"; Enum "BET FN EDI Ev. Jnl. Doc. Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(5407701; Finished; Boolean)
        {
            Caption = 'Finished';
            Description = 'BEDAV CZ 10.02.16';
            ToolTip = 'Specifies if the process is finished.';
        }
        field(5407702; "Finished By"; Text[80])
        {
            Caption = 'Finished By';
            Description = 'BEDAV CZ 10.02.16';
            ToolTip = 'Specifies the user that has finished the process.';
        }
    }

    keys
    {
        key(Key1; "Event No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Has Error", Finished)
        {

        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "Event No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."Event Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Event Nos."));
            if NoSeries.AreRelated(EDISetup_LT."Event Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."Event Nos.";
            "Event No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}