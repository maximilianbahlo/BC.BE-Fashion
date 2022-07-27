/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079450 "BET FN IN PRICAT Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN PRICAT Header';
    DrillDownPageID = "BET FN IN PRICAT List";
    LookupPageID = "BET FN IN PRICAT List";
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
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = Lookup("BET FN EDI Error Codes Assgd"."Error Description" WHERE("Source Type" = CONST(5079450),
                                                                                       "Source No." = FIELD("No."),
                                                                                       "Source Line No." = CONST(0)));
            Caption = 'Error Text';
            Editable = false;
            FieldClass = FlowField;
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
            Description = '#BTEPRI';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
            Description = 'PRICAT';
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
        field(1005; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
        }
        field(5407701; "GLN Participant Name"; Text[100])
        {

            CalcFormula = Lookup("BET FN GLN Participants"."Source Name" WHERE(GLN = FIELD("ID Sender"),
                                                                         "Source Type" = CONST(Vendor)));
            Caption = 'GLN Participant Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407702; "Receiver Name"; Text[100])
        {

            CalcFormula = Lookup("BET FN GLN Participants"."Source Name" WHERE(GLN = FIELD("ID Receiver")));
            Caption = 'Receiver Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407703; "Vendor No."; Code[20])
        {

            CalcFormula = Lookup("BET FN IN PRICAT Line"."Vendor No." WHERE("Document No." = FIELD("No.")));
            Caption = 'Vendor No.';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        INPRICATLine_LT.Reset();
        INPRICATLine_LT.SetRange("Document No.", "No.");
        INPRICATLine_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Header", "No.", 0);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("IN PRICAT-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."IN PRICAT-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}