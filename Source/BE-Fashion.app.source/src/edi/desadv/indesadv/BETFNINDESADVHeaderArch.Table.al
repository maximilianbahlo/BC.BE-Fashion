/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079483 "BET FN IN DESADV Header Arch"
{
    // BEDAV FL 09.02.17 - Delete Trigger
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete (#891)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN DESADV Header Archive';
    DrillDownPageID = "BET FN IN DESADV Archive List";
    LookupPageID = "BET FN IN DESADV Archive List";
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

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079481),
                                                                                           "Source No." = field("No."),
                                                                                           "Source Line No." = const(0),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV OL CZ 08.09.14 FlowField, beterna BL 16.03.2017';
            Editable = false;
            FieldClass = FlowField;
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
            TableRelation = "Warehouse Receipt Header"."No.";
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
        field(17; "Posted Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document No.';
            TableRelation = "Posted Whse. Receipt Header"."No.";
        }
        field(101; "GLN Vendor (internal)"; Code[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor (internal)';
        }
        field(102; "Delivery Receipt No. (int.)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No. (int.)';
        }
        field(103; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(104; "Delivery Receipt Date (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt Date (int.)';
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
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407701; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407702; "EDI Partner Description"; Text[80])
        {

            CalcFormula = lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407703; "Receiver Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Receiver")));
            Caption = 'Receiver Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "GLN Participant Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Sender"),
                                                                         "Source Type" = CONST(Vendor)));
            Caption = 'GLN Participant Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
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
        INDESADVLineArchive_LT: Record "BET FN IN DESADV Line Arch";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV FL 09.02.17...
        INDESADVLineArchive_LT.Reset();
        INDESADVLineArchive_LT.SetRange("Document No.", "No.");
        INDESADVLineArchive_LT.SetRange("Version No.", "Version No.");
        if not INDESADVLineArchive_LT.IsEmpty() then
            INDESADVLineArchive_LT.DeleteAll(true); //beterna BL 16.03.2017 +TRUE
        // ...BEDAV OL FL 09.02.17

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN DESADV Header", "No.", 0); //beterna BL 16.03.2017
    end;
}