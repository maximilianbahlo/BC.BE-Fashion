#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079471 "BET FN IN ORDRSP Hdr Archive"
{
    // BEDAV FL 09.02.17 - Zeilen löschen im Delete Trigger
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete Trigger (#891)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN ORDRSP Header Archive';
    LookupPageID = "BET FN IN ORDRSP Archive List";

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

            CalcFormula = Lookup("BET FN EDI Error Codes  Arch"."Error Description" WHERE("Source Type" = CONST(5079469),
                                                                                           "Source No." = FIELD("No."),
                                                                                           "Source Line No." = CONST(0),
                                                                                           "Version No." = FIELD("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 FlowField, beterna BL 16.03.2017 CalcFormula ang.';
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
        INORDRSPLineArchive_LT: Record "BET FN IN ORDRSP Line Archive";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV FL 09.02.17...
        INORDRSPLineArchive_LT.Reset();
        INORDRSPLineArchive_LT.SetRange("Document No.", "No.");
        INORDRSPLineArchive_LT.SetRange("Version No.", "Version No.");
        if not INORDRSPLineArchive_LT.IsEmpty() then
            INORDRSPLineArchive_LT.DeleteAll(true); //beterna BL 16.03.2017 +TRUE
        // ...BEDAV FL 09.02.17

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDRSP Header", "No.", 0); //beterna BL 16.03.2017
    end;
}
#endif