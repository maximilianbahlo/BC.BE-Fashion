/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079469 "BET FN IN ORDRSP Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN ORDRSP Header';
    DrillDownPageId = "BET FN IN ORDRSP List";
    LookupPageId = "BET FN IN ORDRSP List";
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
            ToolTip = 'Specifies if the document has an error.';
        }
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079469),
                                                                                       "Source No." = field("No."),
                                                                                       "Source Line No." = const(0)));
            Caption = 'Error Text';
            Description = '80 -> 250 FlowField';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
            ToolTip = 'Specifies if the Document has been created.';
        }
        field(7; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(9; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
            ToolTip = 'Specifies the Document Creation Date.';
        }
        field(10; "Import Date"; Date)
        {
            Caption = 'Import Date';
            ToolTip = 'Specifies the Import Date.';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(14; "Document Creation Time"; Time)
        {
            Caption = 'Document Creation Time';
            ToolTip = 'Specifies the Document Creation Time.';
        }
        field(15; "Import Time"; Time)
        {
            Caption = 'Import Time';
            ToolTip = 'Specifies the Import Time.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
            ToolTip = 'Specifies the Event No.';
        }
        field(101; "GLN Vendor (internal)"; Code[13])
        {
            Caption = 'GLN Vendor (internal)';
            ToolTip = 'Specifies the EDI Partner Description.';
        }
        field(102; "Order Response No. (internal)"; Code[35])
        {
            Caption = 'Order Response No. (internal)';
            ToolTip = 'Specifies the Order Response No. (internal).';
        }
        field(103; "Order Response Date (internal)"; Date)
        {
            Caption = 'Order Response Date (internal)';
            ToolTip = 'Specifies the Order Response Date (internal).';
        }
        field(104; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No.';
        }
        field(105; "Pay-to Vendor No."; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Pay-to Vendor No.';
        }
        field(106; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (internal).';
        }
        field(107; "Vendor Order No. (internal)"; Code[35])
        {
            Caption = 'Order No. Vendor (internal)';
            ToolTip = 'Specifies the Vendor Order No. (internal).';
        }
        field(108; "Customer Order No. (internal)"; Code[35])
        {
            Caption = 'Customer Order No. (internal)';
            ToolTip = 'Specifies the Customer Order No. (internal).';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTERSP';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'ORDRSP';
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
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407701; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(5407702; "EDI Partner Description"; Text[80])
        {

            CalcFormula = lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI Partner Description.';
        }
        field(5407703; "Receiver Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Receiver")));
            Caption = 'Receiver Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Receiver Name.';
        }
        field(5407704; "Currency Factor (internal)"; Decimal)
        {
            Caption = 'Currency Factor (internal)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Currency Factor (internal).';
        }
        field(5407705; "Create Purch. Order"; Boolean)
        {
            Caption = 'Create Purch. Order';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies if a purchase order should be created.';
        }
        field(5407706; "GLN Participant Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("GLN Vendor (internal)"),
                                                                         "Source Type" = const(Vendor)));
            Caption = 'GLN Participant Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the GLN Participant Name.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."IN ORDRSP-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("IN ORDRSP-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."IN ORDRSP-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."IN ORDRSP-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}