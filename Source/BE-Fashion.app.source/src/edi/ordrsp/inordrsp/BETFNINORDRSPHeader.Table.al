#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079469 "BET FN IN ORDRSP Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN ORDRSP Header';
    DrillDownPageID = "BET FN IN ORDRSP List";
    LookupPageID = "BET FN IN ORDRSP List";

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

            CalcFormula = Lookup("BET FN EDI Error Codes Assgd"."Error Description" WHERE("Source Type" = CONST(5079469),
                                                                                       "Source No." = FIELD("No."),
                                                                                       "Source Line No." = CONST(0)));
            Caption = 'Error Text';
            Description = '80 -> 250 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(7; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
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
        field(13; "File Name"; Text[250])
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
        field(101; "GLN Vendor (internal)"; Code[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor (internal)';
        }
        field(102; "Order Response No. (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response No. (internal)';
        }
        field(103; "Order Response Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response Date (internal)';
        }
        field(104; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(105; "Pay-to Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pay-to Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(106; "Currency Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
        }
        field(107; "Vendor Order No. (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No. Vendor (internal)';
        }
        field(108; "Customer Order No. (internal)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No. (internal)';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#BTERSP';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
            Description = 'ORDRSP';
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

            CalcFormula = Lookup("BET FN EDI Partner".Description WHERE(Code = FIELD("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407703; "Receiver Name"; Text[100])
        {

            CalcFormula = Lookup("BET FN GLN Participants"."Source Name" WHERE(GLN = FIELD("ID Receiver")));
            Caption = 'Receiver Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "Currency Factor (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor (internal)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407705; "Create Purch. Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Purch. Order';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407706; "GLN Participant Name"; Text[100])
        {

            CalcFormula = Lookup("BET FN GLN Participants"."Source Name" WHERE(GLN = FIELD("GLN Vendor (internal)"),
                                                                         "Source Type" = CONST(Vendor)));
            Caption = 'GLN Participant Name';
            Description = 'BEDAV CZ 12.02.16';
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
        key(Key2; "GLN Vendor (internal)", "Order Response No. (internal)", "Vendor Order No. (internal)")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        INORDRSPLine_LT.Reset();
        INORDRSPLine_LT.SetRange("Document No.", "No.");
        INORDRSPLine_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDRSP Header", "No.", 0);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("IN ORDRSP-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."IN ORDRSP-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}
#endif